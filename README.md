# Proyecto FCN: aplicación web con base de datos privada en OCI

Despliegue con Terraform, en Oracle Cloud Infrastructure (OCI), de una máquina virtual pública que ejecuta una aplicación Flask y guarda en una base MySQL privada los nombres enviados desde un formulario.

## Arquitectura

```text
Usuario en Internet
        |
        v   HTTP, puerto 80
IP pública de la VM          (subred pública 10.0.1.0/24)
        |
        v   MySQL, puerto 3306, red privada
Base de datos MySQL          (subred privada 10.0.2.0/24, sin IP pública)
```

## Recursos creados (10)

| Recurso | Configuración |
|---|---|
| VCN | 10.0.0.0/16 |
| Subred pública | 10.0.1.0/24, con Internet Gateway |
| Subred privada | 10.0.2.0/24, sin IP pública |
| Tablas de rutas | Una por subred |
| Listas de seguridad | Una por subred |
| VM | VM.Standard.E2.1.Micro (Always Free), Ubuntu 22.04, disco de 50 GB, IP pública |
| MySQL | MySQL.Free, 50 GB, solo IP privada, puerto 3306 |

## Red y seguridad

| Puerto | Regla |
|---|---|
| 22 (SSH) | Solo desde las IP de la variable `ssh_allowed_cidrs` |
| 80 (HTTP) | Desde cualquier origen, hacia la VM |
| 3306 (MySQL) | Solo desde la subred pública 10.0.1.0/24 |

No se usa NAT Gateway: la base es un servicio administrado y no necesita salir a Internet, y la VM sale por el Internet Gateway.

## Estructura del proyecto

```text
.
├── provider.tf
├── variables.tf
├── terraform.tfvars.example
├── network.tf
├── compute.tf
├── database.tf
├── userdata.tpl
├── outputs.tf
└── app/
    ├── app.py
    ├── requirements.txt
    └── templates/
        └── index.html
```

`userdata.tpl` es la plantilla cloud-init que, en el primer arranque de la VM, instala las dependencias, copia la aplicación, crea el servicio systemd y abre el puerto 80.

## Requisitos

- Cuenta de OCI y API key configurada en `~/.oci/config` (perfil DEFAULT).
- Terraform y Git instalados.
- Un par de llaves SSH.

## Variables

Copiar `terraform.tfvars.example` a `terraform.tfvars` y completarlo con valores propios.

| Variable | Descripción |
|---|---|
| `compartment_ocid` | Compartimento donde se crean los recursos |
| `region` | Región de OCI (us-phoenix-1) |
| `config_profile` | Perfil de `~/.oci/config` |
| `vcn_cidr`, `public_subnet_cidr`, `private_subnet_cidr` | Rangos de red |
| `ssh_public_key` | Llave pública para entrar a la VM |
| `ssh_allowed_cidrs` | IP con acceso SSH, formato `x.x.x.x/32` |
| `mysql_admin_password` | Contraseña de `adminmysql`: 8 a 32 caracteres con mayúscula, minúscula, número y un carácter especial |
| `vm_ad_index`, `db_ad_index` | Dominio de disponibilidad (0, 1 o 2). Si OCI responde `Out of host capacity` o `LimitExceeded`, probar otro valor |

## Despliegue

```powershell
terraform init
terraform validate
terraform plan -out=tfplan
terraform apply tfplan
terraform output vm_public_ip
```

El plan debe mostrar 10 recursos por crear. MySQL tarda entre 10 y 20 minutos. Después de cambiar `terraform.tfvars`, hay que generar un plan nuevo.

## Verificación

1. Abrir `http://IP_PUBLICA` (con `http`, no `https`), escribir un nombre y guardarlo.
2. Entrar a la VM y consultar la base:

```bash
ssh -i ~/.ssh/oci_vm ubuntu@IP_PUBLICA
mysql -h IP_PRIVADA_MYSQL -u adminmysql -p -e "SELECT * FROM nombresdb.nombres;"
```

La IP privada de MySQL sale de `terraform output mysql_private_ip`.

## Limpieza

```powershell
terraform destroy
```

## Seguridad

No se suben al repositorio `terraform.tfvars`, `terraform.tfstate`, planes guardados, llaves privadas ni archivos `.pem`. La contraseña de MySQL llega a la VM por los metadatos de `user_data`; como mejora, se puede guardar en OCI Vault.

## Integrantes

Geovanny Vargas Salas y José Vado.
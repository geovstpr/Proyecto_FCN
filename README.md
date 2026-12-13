@'
# Proyecto FCN - Infraestructura en Oracle Cloud con Terraform

## 1. Descripción del proyecto

Este proyecto tiene como objetivo definir y preparar una infraestructura en Oracle Cloud Infrastructure (OCI) utilizando Terraform.

La arquitectura contempla una máquina virtual pública para alojar una aplicación web desarrollada con Flask y un servicio MySQL ubicado en una subred privada.

La aplicación permitirá ingresar nombres mediante un formulario y almacenarlos en una base de datos MySQL.

## 2. Arquitectura planificada

La infraestructura contempla:

- Una Virtual Cloud Network (VCN).
- Una subred pública para la aplicación Flask.
- Una subred privada para MySQL.
- Un Internet Gateway.
- Una tabla de rutas pública.
- Una tabla de rutas privada.
- Listas de seguridad para controlar el tráfico.
- Una máquina virtual pública.
- Un servicio MySQL DB System en la subred privada.

**Nota:** Actualmente no se incluye un NAT Gateway en la configuración.

## 3. Configuración de los recursos

| Recurso | Función | Configuración |
|---|---|---|
| VM Flask | Alojar la aplicación web | VM.Standard.A1.Flex |
| OCPU de Flask | Capacidad de procesamiento | 1 |
| RAM de Flask | Memoria | 6 GB |
| Disco de arranque | Almacenamiento de Flask | 50 GB |
| MySQL DB System | Servicio de base de datos | MySQL.Free |
| Almacenamiento MySQL | Almacenamiento de base de datos | 50 GB |

La máquina virtual Flask tendrá una dirección IP pública. El servicio MySQL estará ubicado en la subred privada y no tendrá acceso público directo.

## 4. Configuración de red y seguridad

| Elemento | Configuración |
|---|---|
| Región OCI | us-phoenix-1 |
| VCN | 10.0.0.0/16 |
| Subred pública | 10.0.1.0/24 |
| Subred privada | 10.0.2.0/24 |
| Puerto 22 | SSH restringido a una IP autorizada |
| Puerto 80 | Acceso HTTP a la aplicación |
| Puerto 3306 | Acceso MySQL desde la subred pública |
| Internet Gateway | Conectividad de la subred pública |

## 5. Archivos del proyecto

| Archivo | Descripción |
|---|---|
| `provider.tf` | Configuración del proveedor OCI. |
| `variables.tf` | Declaración de variables de Terraform. |
| `network.tf` | Configuración de la VCN, subredes, gateway, rutas y seguridad. |
| `compute.tf` | Configuración de la máquina virtual Flask. |
| `database.tf` | Configuración del servicio MySQL DB System. |
| `outputs.tf` | Valores de salida de los recursos. |
| `terraform.tfvars.example` | Ejemplo de las variables necesarias. |
| `.gitignore` | Archivos y carpetas excluidos de Git. |
| `.terraform.lock.hcl` | Versiones bloqueadas de los proveedores. |

## 6. Requisitos

- Cuenta de Oracle Cloud Infrastructure.
- Terraform instalado.
- Git instalado.
- Credenciales OCI configuradas localmente.
- Clave API de OCI configurada en el equipo.

Cada integrante debe configurar sus propias credenciales y completar sus propias variables locales.

**Importante:** No se deben compartir ni subir al repositorio claves privadas, archivos `.pem`, credenciales, archivos `terraform.tfvars` ni estados de Terraform.

## 7. Preparación del proyecto

Después de clonar el repositorio, ejecutar los siguientes comandos desde la carpeta del proyecto:

```powershell
terraform init
terraform fmt
terraform validate
terraform plan

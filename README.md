# Proyecto Final - OCI con Terraform

## Descripción
Implementación de una infraestructura en Oracle Cloud Infrastructure (OCI) utilizando Terraform, con una máquina virtual pública que alojará una aplicación web Flask y una base de datos MySQL en una subred privada.

## Componentes desarrollados
- Configuración del proveedor OCI.
- Definición de variables de Terraform.
- Creación de VCN.
- Configuración de subred pública y privada.
- Internet Gateway y NAT Gateway.
- Tablas de rutas.
- Listas de seguridad para controlar el tráfico.

## Archivos pendientes
- `compute.tf`: creación de la máquina virtual.
- `database.tf`: configuración de MySQL.
- `userdata.tpl`: configuración automática de la VM.
- `outputs.tf`: salidas de Terraform.
- `app/app.py`: aplicación Flask.
- `app/requirements.txt`: dependencias.
- `app/templates/index.html`: interfaz web.

## Próximas actividades
1. Completar la infraestructura de cómputo y base de datos.
2. Configurar la aplicación Flask.
3. Desplegar la infraestructura en OCI.
4. Comprobar la comunicación entre la VM y MySQL.
5. Verificar el almacenamiento de nombres.
6. Obtener las capturas de evidencia solicitadas.

## Importante
No compartir `terraform.tfvars`, claves privadas SSH ni archivos de estado de Terraform.

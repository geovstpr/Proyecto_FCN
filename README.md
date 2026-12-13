# Proyecto FCN – Infraestructura en Oracle Cloud con Terraform

## 1. Descripción del proyecto

Este proyecto tiene como objetivo desplegar una infraestructura en Oracle Cloud Infrastructure (OCI) utilizando Terraform.

La arquitectura contempla dos máquinas virtuales:

- **VM pública:** alojará una aplicación desarrollada con Flask.
- **VM privada:** alojará una base de datos MySQL.

La aplicación Flask permitirá ingresar nombres mediante un formulario y almacenarlos en la base de datos MySQL.

## 2. Arquitectura planificada

La infraestructura contempla:

- Una Virtual Cloud Network (VCN).
- Una subred pública para Flask.
- Una subred privada para MySQL.
- Un Internet Gateway.
- Un NAT Gateway.
- Tablas de rutas públicas y privadas.
- Listas de seguridad para controlar el tráfico.
- Una máquina virtual pública.
- Una máquina virtual privada.

## 3. Configuración de las máquinas virtuales

| Máquina virtual | Función | Shape | OCPU | RAM |
|---|---|---|---:|---:|
| VM Flask | Aplicación web | VM.Standard.A1.Flex | 1 | 6 GB |
| VM MySQL | Base de datos | VM.Standard.A1.Flex | 1 | 6 GB |

La máquina virtual de MySQL se configurará sin dirección IP pública.

## 4. Configuración de red y seguridad

- VCN: `10.0.0.0/16`
- Subred pública: `10.0.1.0/24`
- Subred privada: `10.0.2.0/24`
- Puerto 22: SSH restringido a la IP pública autorizada.
- Puerto 80: acceso HTTP a la aplicación.
- Puerto 3306: acceso a MySQL desde la subred pública.
- NAT Gateway: salida a Internet para los recursos de la subred privada.
- Internet Gateway: conexión a Internet para la subred pública.

## 5. Archivos del proyecto

| Archivo | Descripción |
|---|---|
| `provider.tf` | Configuración del proveedor OCI. |
| `variables.tf` | Variables utilizadas por Terraform. |
| `network.tf` | Configuración de la VCN, subredes, gateways y seguridad. |
| `compute.tf` | Configuración de las máquinas virtuales. |
| `terraform.tfvars.example` | Ejemplo de variables necesarias. |
| `.gitignore` | Archivos que no deben subirse al repositorio. |
| `.terraform.lock.hcl` | Versiones bloqueadas de los proveedores. |

## 6. Estado actual del proyecto

### Completado

- Configuración del proveedor OCI.
- Configuración de autenticación mediante API Key.
- Definición de variables.
- Configuración de la red virtual.
- Configuración de subredes públicas y privadas.
- Configuración de Internet Gateway y NAT Gateway.
- Configuración de las reglas de seguridad.
- Definición de las dos máquinas virtuales.
- Validación de la configuración mediante `terraform validate`.
- Generación del plan mediante `terraform plan`.

Resultado de la última planificación:

`Plan: 11 to add, 0 to change, 0 to destroy.`

**Importante:** este resultado indica que Terraform ha preparado un plan para crear 11 recursos. La infraestructura todavía no ha sido desplegada.

## 7. Tareas pendientes

1. Revisar la elegibilidad y los posibles costos de los recursos en OCI.
2. Desplegar la infraestructura.
3. Verificar el funcionamiento de ambas máquinas virtuales.
4. Instalar y configurar MySQL.
5. Desarrollar y configurar la aplicación Flask.
6. Conectar Flask con MySQL.
7. Realizar las pruebas de funcionamiento.
8. Tomar las capturas de evidencia del proyecto.

## 8. Herramientas utilizadas

- Oracle Cloud Infrastructure (OCI).
- Terraform.
- Windows PowerShell.
- Oracle Linux 9.
- Python.
- Flask.
- MySQL.
- Git y GitHub.

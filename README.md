# 🔐 Generador y Auditor de Contraseñas.

Herramienta ligera desarrollada en Bash para sistemas Linux orientada a la seguridad. Permite generar claves robustas de forma aleatoria y auditar la complejidad de contraseñas existentes basándose en criterios estrictos de seguridad.


## 🚀 Características principales
- **Generador seguro:** Utiliza fuentes entrópicas del sistema (`/dev/urandom`) para crear contraseñas a medida combinando letras mayúsculas, minúsculas, números y símbolos.
- **Auditor inteligente:** Analiza una clave introducida evaluando su longitud y la presencia de diferentes tipos de caracteres mediante expresiones regulares.
- **Interfaz de menú interactivo:** Despliega un panel de control por consola intuitivo para alternar entre las diferentes funciones de manera ágil.

## 🛠️ Herramientas utilizadas
- **Bash Scripting** (Funciones, bucles `while`, sentencias `case`, lectura segura de variables con `-sp`)
- **Herramientas de Linux** (`tr`, `head`, expresiones regulares POSIX)

## 📥 Clonar y ejecutar
Si quieres clonar este repositorio en tu máquina Linux para probarlo, ejecuta los siguientes comandos:


### 1. Descarga el repositorio y cambia de carpeta.
```bash
git clone https://github.com/Fernandez-Nico/pass-tool.git
cd pass-tool
```
### 2. Dale permisos de ejecucion.
```bash
chmod +x pass_tool.sh
```

### 3. Ejecuta el script.
```bash
./pass_tool.sh
```

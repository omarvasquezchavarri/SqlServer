FROM mcr.microsoft.com/mssql/server:2022-latest

# Cambiar temporalmente a root para configurar permisos de archivos
USER root

# Crear directorio de trabajo e instalar utilidades si fueran necesarias
WORKDIR /usr/src/app

# Copiar el script SQL y el cargador Bash
COPY init.sql .
COPY entrypoint.sh .

# Dar permisos de ejecución al script de entrada
RUN chmod +x entrypoint.sh

# Volver al usuario por defecto de SQL Server por seguridad
USER mssql

# Definir nuestro script modificado como el punto de entrada inicial
ENTRYPOINT ["./entrypoint.sh"]
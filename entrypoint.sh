#!/bin/bash

# Función que espera a que SQL Server esté activo para ejecutar el script
esperar_y_ejecutar() {
    echo "⏳ Esperando a que SQL Server termine de iniciar..."
    # Intenta conectarse durante 60 segundos hasta que responda el motor
    for i in {1..60}; do
        /opt/mssql-tools18/bin/sqlcmd -S localhost -U sa -P "$MSSQL_SA_PASSWORD" -C -Q "SELECT 1" &> /dev/null
        if [ $? -eq 0 ]; then
            echo "✅ SQL Server está listo. Ejecutando init.sql..."
            # Ejecuta el script SQL. La bandera -C se usa para saltar la validación estricta de certificados SSL locales
            /opt/mssql-tools18/bin/sqlcmd -S localhost -U sa -P "$MSSQL_SA_PASSWORD" -d master -i init.sql -C
            break
        else
            echo "..."
            sleep 2
        fi
    done
}

# Lanzar la función en segundo plano
esperar_y_ejecutar &

# Ejecutar el comando original de la imagen para iniciar SQL Server en primer plano
exec /opt/mssql/bin/sqlservr
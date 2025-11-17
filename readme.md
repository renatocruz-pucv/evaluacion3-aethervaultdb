# AetherVault - Videogames Database 2025

# Integrantes
- Renato Cruz M.

# Descripción
Esta es una base de datos de videojuegos mas populares de los ultimos años, con un filtro funcional basado den plataformas y una barra de busqueda en tiempo real.

# Instrucciones de la Instalación

# 1. Base de Datos
- Abrir MySQL Workbench
- Ejecutar el archivo JuegosPlataformasDB.sql o copiar manualmente su contenido, pegarlo en mysql y ejecutarlo.
- Se creará la base de datos JuegosPlataformasDB, permitiendo el correcto funcionamiento de la pagina web.

# 2. Configuracion del Backend
- Abir la terminal de vscode con cmd.
- **PASO ALTERNATIVO**: En caso de que no existiese el archivo `package.json`, se debe ejecutar `npm init -y` y mover el archivo a la carpeta backend.
- Ejecutar el comando cd backend para entrar en dicha carpeta.
- Ejecutar el siguiente comando para las dependencias (Express, MySQL2, CORS): `npm install express mysql2 cors`
- Finalmente, si todo lo anterior salio bien, se debe ejecutar el comando: `node server.js`
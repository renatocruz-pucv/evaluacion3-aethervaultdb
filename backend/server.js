const express = require('express');
const mysql = require('mysql2');

const app = express();
const PORT = 3000;

// Configuracion de la base de datos MYSQL
const connection = mysql.createConnection({
    host: 'localhost',
    user: 'root',
    password: 'root',
    database: 'JuegosPlataformasDB'
});

// Conectar a MySQL
connection.connect((err) => {
    if (err) {
        console.error('Error conectando a MySQL:', err);
        return;
    }
    console.log('Conectado a MySQL - Base de datos JuegosPlataformasDB');
});

// Obtener todos los juegos con plataformas - Ruta principal
app.get('/api/juegos', (req, res) => {
    const sql = `
        SELECT 
            j.juego_id,
            j.nombre,
            j.genero,
            j.desarrollador,
            j.fecha_lanzamiento,
            j.precio,
            j.url_imagen,
            GROUP_CONCAT(DISTINCT p.nombre_plataforma) as plataformas
        FROM Juegos j
        LEFT JOIN Juegos_por_Plataforma jp ON j.juego_id = jp.juego_id
        LEFT JOIN Plataformas p ON jp.plataforma_id = p.plataforma_id
        GROUP BY j.juego_id
        ORDER BY j.nombre
    `;
    
    connection.query(sql, (error, results) => {
        if (error) {
            console.error('Error en consulta:', error);
            res.status(500).json({ error: 'Error del servidor' });
        } else {
            // Habilitar cors manualmente para esta ruta
            res.header('Access-Control-Allow-Origin', '*');
            res.header('Access-Control-Allow-Methods', 'GET');
            res.json(results);
        }
    });
});

// Ruta de prueba
app.get('/', (req, res) => {
    res.json({ 
        mensaje: 'API de AetherVault funcionando',
        endpoint_principal: '/api/juegos'
    });
});

// Iniciar servidor
app.listen(PORT, () => {
    console.log(`Servidor backend ejecutándose en http://localhost:${PORT}`);
});

const { Client } = require('pg');

const client = new Client({
    user: 'postgres',
    host: 'localhost',
    database: 'postgres',
    password: '1234',
    port: 5432,
});

async function conectar() {
    await client.connect();

    const res = await client.query('SELECT * FROM usuarios');

    console.log(res.rows);

    await client.end();
}

conectar();
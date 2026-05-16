const express = require('express');

const routes = express.Router();

routes.get('/usuarios', (req, res) => {
    res.send('usuarios');
});

module.exports = routes;
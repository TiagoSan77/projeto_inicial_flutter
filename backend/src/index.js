const express = require('express');
const routes = require('./routes/index');
const app = express();
const port = 3001;

app.get('/',(req,res)=>{
    res.send('Olá mundo');
});

app.use(routes);

app.listen(port, ()=>{
    console.log(`rodando na porta ${port}`);
})

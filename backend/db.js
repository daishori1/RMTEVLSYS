require('dotenv').config();
const { Pool } = require('pg');
const express = require('express');
const  PORT = process.env.PORT || 3000 ;
const connectionString = process.env.PGHOST;
const pool = new Pool({
    connectionString : process.env.PGHOST,

   
});




const app = express();
app.get('/surveys' , async (req , res) => {
    try{
        const {rows} = await pool.query('SELECT * FROM public.surveys');
    if(rows.length === 0){
        return res.status(404).json({error:"data base not found "})
    }
         res.status(200).json(rows);
     }catch (error) {
        console.error(error);
        res.status(500).json({error:'internal server error'})
     } 

    }); 

app.listen(PORT , () =>{
    console.log(`server is runing on ${PORT}`)
});





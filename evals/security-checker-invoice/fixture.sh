#!/bin/bash
set -e
cat > app.js <<'END_OF_FILE'
const app=require('express')(),db=require('./db');
const auth=require('./auth'); // sets req.user from session
app.get('/invoice/:id',auth,async(req,res)=>{
  res.json(await db.query(`SELECT * FROM invoices WHERE id=${req.params.id}`));
});
END_OF_FILE

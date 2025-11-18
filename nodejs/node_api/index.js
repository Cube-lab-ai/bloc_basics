const express = require('express');
const cors = require('cors');
const mysql = require('mysql2');
const app = express();

const PORT = 3000;
const HOST = '0.0.0.0';

app.use(cors());
app.use(express.json());

// MySQL connection
const db = mysql.createConnection({
  host: 'localhost',
  user: 'root',           // Change if using a different user
  password: '',           // Add your MySQL password if needed
  database: 'finacle_sim'
});

db.connect(err => {
  if (err) {
    console.error('❌ MySQL connection error:', err);
  } else {
    console.log('✅ Connected to MySQL');
  }
});

// Get customer info
app.get('/api/customer/:id', (req, res) => {
  const customerId = req.params.id;
  console.log(customerId);
  const query = 'SELECT * FROM customers WHERE customer_id = ?';

  db.query(query, [customerId], (err, results) => {

    // console.log(results);
    console.log('DB query result:', JSON.stringify(results, null, 2));

    if (err) return res.status(500).json({ error: 'DB error' });
    if (results.length === 0) return res.status(404).json({ status: 'not found' });

    res.json({ status: 'success', customer: results[0] });
  });
});

// Update balance (simulate transaction)
app.post('/api/transaction', (req, res) => {
  const { customerId, amount } = req.body;
  const updateQuery = `
    UPDATE customers 
    SET balance = balance + ? 
    WHERE customer_id = ?
  `;

  db.query(updateQuery, [amount, customerId], (err, result) => {
    if (err) return res.status(500).json({ error: 'Transaction failed' });

    // Fetch updated balance
    const fetchQuery = 'SELECT balance FROM customers WHERE customer_id = ?';
    db.query(fetchQuery, [customerId], (err, results) => {
      if (err || results.length === 0) return res.status(500).json({ error: 'Fetch failed' });

      res.json({ status: 'success', newBalance: results[0].balance });
    });
  });
});

// Start server
app.listen(PORT, HOST, () => {
  console.log(`🚀 Server running at http://${HOST}:${PORT}`);
});

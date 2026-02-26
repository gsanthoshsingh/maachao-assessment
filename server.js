const express = require('express');
const app = express();
const PORT = 3000;

app.get('/api/status', (req, res) => {
    res.json({
        status: "secure",
        message: "Maachao Gateway Active"
    });
});

app.listen(PORT, '127.0.0.1', () => {
    console.log(`Server running on localhost:${PORT}`);
});

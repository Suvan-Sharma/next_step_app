const express = require('express');
const axios = require('axios');
const app = express();
app.use(express.json());

const OPENAI_KEY = process.env.OPENAI_API_KEY;
if (!OPENAI_KEY) {
  console.error('ERROR: Set OPENAI_API_KEY in environment before starting the proxy');
  process.exit(1);
}

app.post('/chat', async (req, res) => {
  try {
    const r = await axios.post('https://api.openai.com/v1/chat/completions', req.body, {
      headers: {
        'Authorization': `Bearer ${OPENAI_KEY}`,
        'Content-Type': 'application/json'
      }
    });
    res.status(r.status).json(r.data);
  } catch (err) {
    if (err.response) {
      res.status(err.response.status).json(err.response.data);
    } else {
      res.status(500).json({ error: String(err) });
    }
  }
});

const port = process.env.PORT || 8787;
app.listen(port, () => console.log(`OpenAI proxy listening on http://localhost:${port}`));

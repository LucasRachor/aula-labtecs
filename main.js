const express = require("express");
const app = express();
const port = 3000;

app.use(express.json());
app.use(express.urlencoded({ extended: true }));

app.get("/", (req, res) => {
  res.json("Hello World!");
});

app.post("/", (req, res) => {
  const newUser = req.body;

  res
    .status(201)
    .json({ message: "Usuario criado com sucesso!", user: newUser });
});

app.listen(port, () => {
  console.log(`Example app listening on port ${port}`);
});

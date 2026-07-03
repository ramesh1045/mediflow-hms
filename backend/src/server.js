require("dotenv").config();

const app = require("./app");
const testConnection = require("./config/testConnection");

const PORT = process.env.PORT || 5000;

async function startServer() {
  await testConnection();

  app.listen(PORT, () => {
    console.log("=================================");
    console.log(" MediFlow HMS Backend Started");
    console.log(` Server : http://localhost:${PORT}`);
    console.log(` Environment : ${process.env.NODE_ENV}`);
    console.log("=================================");
  });
}

startServer();
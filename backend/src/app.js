const express = require("express");
const cors = require("cors");

const routes = require("./routes");

const app = express();

// Middlewares
app.use(cors());
app.use(express.json());
app.use(express.urlencoded({ extended: true }));

// Health Check
app.get("/", (req, res) => {
    res.json({
        success: true,
        application: "MediFlow HMS Backend",
        version: "1.0.0"
    });
});

// API Routes
app.use("/api/v1", routes);

module.exports = app;
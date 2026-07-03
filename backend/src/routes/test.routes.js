const express = require("express");

const router = express.Router();

const authenticate = require("../middleware/auth.middleware");
const authorize = require("../middleware/authorize.middleware");

const testController = require("../controllers/test.controller");

router.get(
    "/admin",
    authenticate,
    authorize(["SUPER_ADMIN"]),
    testController.profile
);

module.exports = router;
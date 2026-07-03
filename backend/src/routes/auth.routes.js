const express = require("express");
const { validationResult } = require("express-validator");

const router = express.Router();

const authController = require("../controllers/auth.controller");
const { loginValidator } = require("../validators/auth.validator");

router.post(
    "/login",
    loginValidator,
    (req, res, next) => {

        const errors = validationResult(req);

        if (!errors.isEmpty()) {
            return res.status(400).json({
                success: false,
                errors: errors.array()
            });
        }

        next();

    },
    authController.login
);

module.exports = router;
const { body } = require("express-validator");

const loginValidator = [

    body("username")
        .trim()
        .notEmpty()
        .withMessage("Username is required")
        .isLength({ min: 3, max: 100 })
        .withMessage("Username must be between 3 and 100 characters"),

    body("password")
        .notEmpty()
        .withMessage("Password is required")
        .isLength({ min: 8 })
        .withMessage("Password must be at least 8 characters")

];

module.exports = {
    loginValidator
};
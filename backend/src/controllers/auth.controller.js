const authService = require("../services/auth.service");

async function login(req, res) {

    try {

        const { username, password } = req.body;

        const result = await authService.login(
            username,
            password
        );

        return res.status(200).json({
            success: true,
            message: "Login Successful",
            data: result
        });

    } catch (error) {

        return res.status(401).json({
            success: false,
            message: error.message
        });

    }

}

module.exports = {
    login
};
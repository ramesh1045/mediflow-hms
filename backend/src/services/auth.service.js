const authRepository = require("../repositories/auth.repository");
const { comparePassword } = require("../utils/password");
const {
    generateAccessToken,
    generateRefreshToken
} = require("../utils/jwt");

async function login(username, password) {

    // Find User
    const user = await authRepository.findUserByUsername(username);

    if (!user) {
        throw new Error("Invalid Username or Password");
    }

    // Compare Password
    const isMatch = await comparePassword(
        password,
        user.password_hash
    );

    if (!isMatch) {
        throw new Error("Invalid Username or Password");
    }

    // Generate Tokens
    const accessToken = generateAccessToken(user);
    const refreshToken = generateRefreshToken(user);

    return {
        user: {
            id: user.id,
            firstName: user.first_name,
            lastName: user.last_name,
            username: user.username,
            email: user.email,
            role: user.role_name,
            roleCode: user.role_code
        },
        accessToken,
        refreshToken
    };
}

module.exports = {
    login
};
exports.profile = async (req, res) => {

    return res.json({
        success: true,
        message: "Authorized User",
        user: req.user
    });

};
// This middleware checks if a user is authenticated
// It verifies the JWT token sent from the client

const supabase = require('../config/supabase');

/**
 * Middleware to verify if user is authenticated
 * Checks the Authorization header for a valid JWT token
 */
const authenticateUser = async (req, res, next) => {
  try {
    // Get the token from the Authorization header
    // Format: "Bearer <token>"
    const authHeader = req.headers.authorization;

    if (!authHeader || !authHeader.startsWith('Bearer ')) {
      return res.status(401).json({
        success: false,
        error: 'No authorization token provided'
      });
    }

    // Extract the token (remove "Bearer " prefix)
    const token = authHeader.substring(7);

    // Verify the token with Supabase
    const { data: { user }, error } = await supabase.auth.getUser(token);

    if (error || !user) {
      return res.status(401).json({
        success: false,
        error: 'Invalid or expired token'
      });
    }

    // Attach user info to the request object
    // This makes user info available in route handlers
    req.user = user;

    // Continue to the next middleware or route handler
    next();
  } catch (error) {
    console.error('Authentication error:', error);
    res.status(500).json({
      success: false,
      error: 'Authentication failed'
    });
  }
};

module.exports = { authenticateUser };

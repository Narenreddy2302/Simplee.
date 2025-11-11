// This file defines all authentication-related routes
// It maps URLs to controller functions

const express = require('express');
const router = express.Router();
const { authenticateUser } = require('../middleware/auth');
const {
  signup,
  login,
  logout,
  getProfile,
  forgotPassword
} = require('../controllers/authController');

// Public routes (no authentication required)
router.post('/signup', signup);
router.post('/login', login);
router.post('/forgot-password', forgotPassword);

// Protected routes (authentication required)
router.post('/logout', authenticateUser, logout);
router.get('/me', authenticateUser, getProfile);

module.exports = router;

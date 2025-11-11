// This is the main entry point of our backend application
// It sets up the Express server and connects all routes and middleware

// Load environment variables from .env file
require('dotenv').config();

const express = require('express');
const cors = require('cors');

// Import routes
const authRoutes = require('./routes/authRoutes');
const itemsRoutes = require('./routes/itemsRoutes');

// Import middleware
const { errorHandler, notFound } = require('./middleware/errorHandler');

// Create Express app
const app = express();

// Get port from environment or use default
const PORT = process.env.PORT || 3000;

// ============ MIDDLEWARE ============

// Enable CORS (Cross-Origin Resource Sharing)
// This allows your frontend to make requests to this backend
app.use(cors());

// Parse JSON request bodies
app.use(express.json());

// Parse URL-encoded request bodies
app.use(express.urlencoded({ extended: true }));

// Log all requests (helpful for debugging)
app.use((req, res, next) => {
  console.log(`${new Date().toISOString()} - ${req.method} ${req.path}`);
  next();
});

// ============ ROUTES ============

// Health check route
app.get('/', (req, res) => {
  res.json({
    success: true,
    message: 'Simplee Backend API is running!',
    timestamp: new Date().toISOString(),
    endpoints: {
      auth: '/api/auth',
      items: '/api/items'
    }
  });
});

// Health check endpoint
app.get('/health', (req, res) => {
  res.json({
    success: true,
    status: 'healthy',
    uptime: process.uptime(),
    timestamp: new Date().toISOString()
  });
});

// API routes
app.use('/api/auth', authRoutes);
app.use('/api/items', itemsRoutes);

// ============ ERROR HANDLING ============

// Handle 404 - Route not found
app.use(notFound);

// Global error handler (must be last)
app.use(errorHandler);

// ============ START SERVER ============

app.listen(PORT, () => {
  console.log('\n' + '='.repeat(50));
  console.log('🚀 Simplee Backend Server Started!');
  console.log('='.repeat(50));
  console.log(`📡 Server running on: http://localhost:${PORT}`);
  console.log(`🌍 Environment: ${process.env.NODE_ENV || 'development'}`);
  console.log(`⏰ Started at: ${new Date().toISOString()}`);
  console.log('='.repeat(50) + '\n');
  console.log('Available endpoints:');
  console.log('  GET  /                    - API info');
  console.log('  GET  /health              - Health check');
  console.log('  POST /api/auth/signup     - Create account');
  console.log('  POST /api/auth/login      - Login');
  console.log('  POST /api/auth/logout     - Logout');
  console.log('  GET  /api/auth/me         - Get profile');
  console.log('  POST /api/auth/forgot-password - Reset password');
  console.log('  GET  /api/items           - Get all items');
  console.log('  POST /api/items           - Create item');
  console.log('  GET  /api/items/:id       - Get item by ID');
  console.log('  PUT  /api/items/:id       - Update item');
  console.log('  DELETE /api/items/:id     - Delete item');
  console.log('\n' + '='.repeat(50) + '\n');
});

// Handle unhandled promise rejections
process.on('unhandledRejection', (err) => {
  console.error('❌ UNHANDLED REJECTION! Shutting down...');
  console.error(err);
  process.exit(1);
});

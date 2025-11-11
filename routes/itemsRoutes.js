// This file defines all item-related routes
// All routes here require authentication

const express = require('express');
const router = express.Router();
const { authenticateUser } = require('../middleware/auth');
const {
  getAllItems,
  getItemById,
  createItem,
  updateItem,
  deleteItem
} = require('../controllers/itemsController');

// All item routes require authentication
router.use(authenticateUser);

// CRUD routes
router.get('/', getAllItems);           // Get all items
router.get('/:id', getItemById);        // Get one item
router.post('/', createItem);           // Create new item
router.put('/:id', updateItem);         // Update item
router.delete('/:id', deleteItem);      // Delete item

module.exports = router;

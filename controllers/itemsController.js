// This file contains CRUD operations for items
// This is an example - you can create similar controllers for your own data
// CRUD = Create, Read, Update, Delete

const supabase = require('../config/supabase');

// The table name in Supabase
// You'll need to create this table in your Supabase dashboard
const TABLE_NAME = 'items';

/**
 * Get all items for the logged-in user
 * GET /api/items
 */
const getAllItems = async (req, res) => {
  try {
    // Get all items where user_id matches the logged-in user
    const { data, error } = await supabase
      .from(TABLE_NAME)
      .select('*')
      .eq('user_id', req.user.id)
      .order('created_at', { ascending: false });

    if (error) {
      return res.status(400).json({
        success: false,
        error: error.message
      });
    }

    res.status(200).json({
      success: true,
      count: data.length,
      data: data
    });
  } catch (error) {
    console.error('Get all items error:', error);
    res.status(500).json({
      success: false,
      error: 'Failed to fetch items'
    });
  }
};

/**
 * Get a single item by ID
 * GET /api/items/:id
 */
const getItemById = async (req, res) => {
  try {
    const { id } = req.params;

    const { data, error } = await supabase
      .from(TABLE_NAME)
      .select('*')
      .eq('id', id)
      .eq('user_id', req.user.id)
      .single();

    if (error) {
      return res.status(404).json({
        success: false,
        error: 'Item not found'
      });
    }

    res.status(200).json({
      success: true,
      data: data
    });
  } catch (error) {
    console.error('Get item error:', error);
    res.status(500).json({
      success: false,
      error: 'Failed to fetch item'
    });
  }
};

/**
 * Create a new item
 * POST /api/items
 * Body: { name, description, ... } (your custom fields)
 */
const createItem = async (req, res) => {
  try {
    const { name, description } = req.body;

    // Validate required fields
    if (!name) {
      return res.status(400).json({
        success: false,
        error: 'Name is required'
      });
    }

    // Create the item with user_id
    const { data, error } = await supabase
      .from(TABLE_NAME)
      .insert([
        {
          name,
          description,
          user_id: req.user.id
        }
      ])
      .select()
      .single();

    if (error) {
      return res.status(400).json({
        success: false,
        error: error.message
      });
    }

    res.status(201).json({
      success: true,
      message: 'Item created successfully',
      data: data
    });
  } catch (error) {
    console.error('Create item error:', error);
    res.status(500).json({
      success: false,
      error: 'Failed to create item'
    });
  }
};

/**
 * Update an item
 * PUT /api/items/:id
 * Body: { name, description, ... } (fields to update)
 */
const updateItem = async (req, res) => {
  try {
    const { id } = req.params;
    const { name, description } = req.body;

    // Build update object with only provided fields
    const updates = {};
    if (name !== undefined) updates.name = name;
    if (description !== undefined) updates.description = description;

    if (Object.keys(updates).length === 0) {
      return res.status(400).json({
        success: false,
        error: 'No fields to update'
      });
    }

    // Update the item
    const { data, error } = await supabase
      .from(TABLE_NAME)
      .update(updates)
      .eq('id', id)
      .eq('user_id', req.user.id)
      .select()
      .single();

    if (error) {
      return res.status(404).json({
        success: false,
        error: 'Item not found or update failed'
      });
    }

    res.status(200).json({
      success: true,
      message: 'Item updated successfully',
      data: data
    });
  } catch (error) {
    console.error('Update item error:', error);
    res.status(500).json({
      success: false,
      error: 'Failed to update item'
    });
  }
};

/**
 * Delete an item
 * DELETE /api/items/:id
 */
const deleteItem = async (req, res) => {
  try {
    const { id } = req.params;

    const { error } = await supabase
      .from(TABLE_NAME)
      .delete()
      .eq('id', id)
      .eq('user_id', req.user.id);

    if (error) {
      return res.status(404).json({
        success: false,
        error: 'Item not found or delete failed'
      });
    }

    res.status(200).json({
      success: true,
      message: 'Item deleted successfully'
    });
  } catch (error) {
    console.error('Delete item error:', error);
    res.status(500).json({
      success: false,
      error: 'Failed to delete item'
    });
  }
};

module.exports = {
  getAllItems,
  getItemById,
  createItem,
  updateItem,
  deleteItem
};

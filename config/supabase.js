// This file sets up the connection to Supabase
// Supabase is our backend service that provides database, auth, and storage

const { createClient } = require('@supabase/supabase-js');

// Get Supabase credentials from environment variables
const supabaseUrl = process.env.SUPABASE_URL;
const supabaseKey = process.env.SUPABASE_ANON_KEY;

// Check if credentials are provided
if (!supabaseUrl || !supabaseKey) {
  console.error('❌ ERROR: Supabase credentials are missing!');
  console.error('Please create a .env file with SUPABASE_URL and SUPABASE_ANON_KEY');
  process.exit(1);
}

// Create and export the Supabase client
// This client will be used throughout the app to interact with Supabase
const supabase = createClient(supabaseUrl, supabaseKey);

console.log('✅ Supabase client initialized successfully');

module.exports = supabase;

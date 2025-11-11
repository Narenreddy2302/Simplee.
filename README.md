# Simplee Backend

A simple, beginner-friendly backend API built with Node.js, Express, and Supabase.

## Features

- ✅ User Authentication (signup, login, logout)
- ✅ JWT-based authorization
- ✅ CRUD operations for items
- ✅ Supabase database integration
- ✅ Error handling
- ✅ Well-commented code for beginners
- ✅ RESTful API design

## Tech Stack

- **Node.js** - JavaScript runtime
- **Express** - Web framework
- **Supabase** - Backend as a Service (Database + Auth)
- **dotenv** - Environment variable management
- **cors** - Cross-origin resource sharing

## Project Structure

```
Simplee/
├── config/
│   └── supabase.js          # Supabase connection setup
├── controllers/
│   ├── authController.js    # Authentication logic
│   └── itemsController.js   # CRUD operations logic
├── middleware/
│   ├── auth.js              # Authentication middleware
│   └── errorHandler.js      # Error handling middleware
├── routes/
│   ├── authRoutes.js        # Authentication routes
│   └── itemsRoutes.js       # Items routes
├── .env.example             # Example environment variables
├── .gitignore               # Git ignore file
├── package.json             # Project dependencies
├── server.js                # Main application entry point
└── README.md                # This file
```

## Getting Started

### Prerequisites

- Node.js (v14 or higher) - [Download here](https://nodejs.org/)
- A Supabase account - [Sign up here](https://supabase.com/)

### Step 1: Clone the Repository

```bash
git clone <your-repo-url>
cd Simplee
```

### Step 2: Install Dependencies

```bash
npm install
```

### Step 3: Set Up Supabase

1. Go to [Supabase](https://app.supabase.com/)
2. Create a new project
3. Wait for the project to be set up
4. Go to **Settings** → **API**
5. Copy your **Project URL** and **anon/public key**

### Step 4: Create Database Table

1. In your Supabase dashboard, go to **SQL Editor**
2. Run this SQL command to create the `items` table:

```sql
-- Create items table
CREATE TABLE items (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  name TEXT NOT NULL,
  description TEXT,
  user_id UUID REFERENCES auth.users(id) ON DELETE CASCADE,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Enable Row Level Security
ALTER TABLE items ENABLE ROW LEVEL SECURITY;

-- Create policy: Users can only see their own items
CREATE POLICY "Users can view their own items"
  ON items FOR SELECT
  USING (auth.uid() = user_id);

-- Create policy: Users can insert their own items
CREATE POLICY "Users can insert their own items"
  ON items FOR INSERT
  WITH CHECK (auth.uid() = user_id);

-- Create policy: Users can update their own items
CREATE POLICY "Users can update their own items"
  ON items FOR UPDATE
  USING (auth.uid() = user_id);

-- Create policy: Users can delete their own items
CREATE POLICY "Users can delete their own items"
  ON items FOR DELETE
  USING (auth.uid() = user_id);
```

### Step 5: Configure Environment Variables

1. Copy `.env.example` to `.env`:
   ```bash
   cp .env.example .env
   ```

2. Edit `.env` and add your Supabase credentials:
   ```env
   PORT=3000
   SUPABASE_URL=https://your-project.supabase.co
   SUPABASE_ANON_KEY=your-anon-key-here
   ```

### Step 6: Start the Server

For development (with auto-restart):
```bash
npm run dev
```

For production:
```bash
npm start
```

You should see:
```
🚀 Simplee Backend Server Started!
📡 Server running on: http://localhost:3000
```

## API Endpoints

### Authentication

#### 1. Sign Up
```http
POST /api/auth/signup
Content-Type: application/json

{
  "email": "user@example.com",
  "password": "yourpassword"
}
```

#### 2. Login
```http
POST /api/auth/login
Content-Type: application/json

{
  "email": "user@example.com",
  "password": "yourpassword"
}
```

Response:
```json
{
  "success": true,
  "message": "Login successful",
  "data": {
    "user": {...},
    "session": {
      "access_token": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...",
      ...
    }
  }
}
```

**Important:** Save the `access_token` - you'll need it for authenticated requests!

#### 3. Get Profile (Protected)
```http
GET /api/auth/me
Authorization: Bearer your_access_token_here
```

#### 4. Logout (Protected)
```http
POST /api/auth/logout
Authorization: Bearer your_access_token_here
```

#### 5. Forgot Password
```http
POST /api/auth/forgot-password
Content-Type: application/json

{
  "email": "user@example.com"
}
```

### Items (All Protected - Require Authentication)

#### 1. Get All Items
```http
GET /api/items
Authorization: Bearer your_access_token_here
```

#### 2. Get Item by ID
```http
GET /api/items/:id
Authorization: Bearer your_access_token_here
```

#### 3. Create Item
```http
POST /api/items
Authorization: Bearer your_access_token_here
Content-Type: application/json

{
  "name": "My Item",
  "description": "Item description"
}
```

#### 4. Update Item
```http
PUT /api/items/:id
Authorization: Bearer your_access_token_here
Content-Type: application/json

{
  "name": "Updated Name",
  "description": "Updated description"
}
```

#### 5. Delete Item
```http
DELETE /api/items/:id
Authorization: Bearer your_access_token_here
```

## Testing the API

You can test the API using:
- **Postman** - [Download here](https://www.postman.com/)
- **Thunder Client** - VS Code extension
- **curl** - Command line tool
- **Your frontend application**

### Example with curl:

```bash
# Sign up
curl -X POST http://localhost:3000/api/auth/signup \
  -H "Content-Type: application/json" \
  -d '{"email":"test@example.com","password":"test123"}'

# Login
curl -X POST http://localhost:3000/api/auth/login \
  -H "Content-Type: application/json" \
  -d '{"email":"test@example.com","password":"test123"}'

# Create item (replace YOUR_TOKEN with the access_token from login)
curl -X POST http://localhost:3000/api/items \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer YOUR_TOKEN" \
  -d '{"name":"Test Item","description":"This is a test"}'

# Get all items
curl -X GET http://localhost:3000/api/items \
  -H "Authorization: Bearer YOUR_TOKEN"
```

## Understanding the Code

### How Authentication Works

1. User signs up → Supabase creates account
2. User logs in → Supabase returns JWT token
3. User sends requests with token in `Authorization` header
4. Middleware verifies token and attaches user info to request
5. Route handlers can access user info via `req.user`

### How Database Queries Work

We use Supabase client to interact with the database:

```javascript
// Get all items
const { data, error } = await supabase
  .from('items')
  .select('*')
  .eq('user_id', req.user.id);

// Create item
const { data, error } = await supabase
  .from('items')
  .insert([{ name: 'Test', user_id: req.user.id }])
  .select();
```

### Adding New Features

To add a new feature (e.g., "todos"):

1. Create table in Supabase
2. Create `controllers/todosController.js`
3. Create `routes/todosRoutes.js`
4. Add route to `server.js`: `app.use('/api/todos', todosRoutes)`

## Troubleshooting

### Error: "Supabase credentials are missing"
- Make sure you created `.env` file
- Check that `SUPABASE_URL` and `SUPABASE_ANON_KEY` are set correctly

### Error: "Invalid or expired token"
- Your JWT token may have expired
- Login again to get a new token

### Error: "Route not found"
- Check that you're using the correct URL
- Make sure the server is running

### Database errors
- Verify the table exists in Supabase
- Check Row Level Security policies are set up correctly

## Next Steps

- Add more features (todos, notes, etc.)
- Add file upload using Supabase Storage
- Add real-time subscriptions
- Add email verification
- Deploy to production (Heroku, Railway, etc.)

## Resources

- [Supabase Documentation](https://supabase.com/docs)
- [Express Documentation](https://expressjs.com/)
- [Node.js Documentation](https://nodejs.org/docs/)

## License

MIT License - see LICENSE file for details

## Support

If you have questions or need help:
1. Check this README thoroughly
2. Review the code comments
3. Check Supabase documentation
4. Open an issue on GitHub

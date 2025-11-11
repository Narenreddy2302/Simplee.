# Quick Start Guide - For Complete Beginners

This guide will help you get the backend running in just a few minutes!

## Step-by-Step Setup

### 1. Install Node.js

If you don't have Node.js installed:
- Go to https://nodejs.org/
- Download the LTS (Long Term Support) version
- Install it (just click "Next" through the installer)
- Open a terminal/command prompt and type: `node --version`
- You should see a version number like `v18.x.x`

### 2. Set Up Supabase (Your Database)

1. Go to https://supabase.com/
2. Click "Start your project"
3. Sign up with GitHub or email
4. Click "New Project"
5. Fill in:
   - **Name**: Simplee
   - **Database Password**: (create a strong password and save it!)
   - **Region**: Choose closest to you
6. Click "Create new project"
7. Wait 2-3 minutes for setup to complete

### 3. Get Your Supabase Keys

1. In your Supabase project, click on the **Settings** icon (⚙️) in the sidebar
2. Click on **API**
3. You'll see two important values:
   - **Project URL** - looks like: `https://abcdefgh.supabase.co`
   - **anon public** key - a long string starting with `eyJ...`
4. Keep this page open - you'll need these values soon!

### 4. Set Up the Database Table

1. In Supabase, click on the **SQL Editor** icon (💾) in the sidebar
2. Click "New query"
3. Open the `database-setup.sql` file from this project
4. Copy ALL the SQL code
5. Paste it into the Supabase SQL Editor
6. Click "Run" (or press Ctrl/Cmd + Enter)
7. You should see "Success. No rows returned" - that's good!

### 5. Install Project Dependencies

1. Open terminal/command prompt
2. Navigate to the project folder:
   ```bash
   cd path/to/Simplee
   ```
3. Install dependencies:
   ```bash
   npm install
   ```
4. Wait for it to finish (might take 1-2 minutes)

### 6. Configure Environment Variables

1. In the project folder, find the file `.env.example`
2. Create a copy and rename it to `.env` (no .example)
3. Open `.env` in any text editor
4. Replace the placeholder values with your Supabase keys:
   ```
   PORT=3000
   SUPABASE_URL=https://your-project.supabase.co
   SUPABASE_ANON_KEY=eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...
   ```
5. Save the file

### 7. Start the Server

In the terminal, run:
```bash
npm run dev
```

You should see:
```
🚀 Simplee Backend Server Started!
📡 Server running on: http://localhost:3000
```

**Congratulations! Your backend is running!** 🎉

## Testing Your Backend

### Option 1: Using Your Browser (Easiest)

1. Open your web browser
2. Go to: http://localhost:3000
3. You should see a JSON response with API info

### Option 2: Using Postman (Recommended)

1. Download Postman from https://www.postman.com/downloads/
2. Install and open it
3. Click "New" → "HTTP Request"
4. Follow the examples in README.md to test endpoints

### Option 3: Using Thunder Client (VS Code)

1. Install VS Code extension: Thunder Client
2. Click the Thunder Client icon in the sidebar
3. Click "New Request"
4. Follow the examples in README.md

## Your First API Call

Let's create a user account!

1. Open Postman/Thunder Client
2. Set request type to **POST**
3. Enter URL: `http://localhost:3000/api/auth/signup`
4. Click on **Body** tab
5. Select **raw** and **JSON**
6. Enter:
   ```json
   {
     "email": "test@example.com",
     "password": "test123456"
   }
   ```
7. Click **Send**

You should get a success response! 🎉

Check your email - Supabase sent a verification email!

## Common Issues

### "npm: command not found"
- Node.js is not installed. Go back to Step 1.

### "Supabase credentials are missing"
- Your `.env` file is not set up correctly
- Make sure the file is named exactly `.env` (not `.env.txt`)
- Check that you copied the correct values from Supabase

### "EADDRINUSE: Port 3000 is already in use"
- Another program is using port 3000
- Change PORT in `.env` to 3001 or any other number

### "Cannot find module 'express'"
- Dependencies not installed
- Run `npm install` again

## What's Next?

1. Read the full README.md for detailed API documentation
2. Test all the endpoints with Postman
3. Start building your frontend!
4. Add more features to the backend

## Need Help?

- Read the code comments - they explain everything!
- Check README.md for more details
- Look at the file structure in README.md to understand organization
- Search for your error message online

Happy coding! 🚀

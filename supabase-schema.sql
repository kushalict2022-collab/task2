-- Create the todos table in Supabase
-- Run this in your Supabase SQL Editor (Dashboard > SQL Editor)

CREATE TABLE todos (
  id BIGSERIAL PRIMARY KEY,
  title TEXT NOT NULL,
  completed BOOLEAN DEFAULT FALSE,
  created_at TIMESTAMPTZ DEFAULT NOW()
);

-- Enable Row Level Security (optional but recommended)
ALTER TABLE todos ENABLE ROW LEVEL SECURITY;

-- Create a policy that allows all operations for anonymous users
-- Note: For production, you'd want to add user authentication
CREATE POLICY "Allow all operations for anonymous users" ON todos
  FOR ALL
  USING (true)
  WITH CHECK (true);

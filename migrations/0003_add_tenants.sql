-- Create tenants table
CREATE TABLE tenants (
  id TEXT PRIMARY KEY,
  name TEXT NOT NULL,
  slug TEXT UNIQUE NOT NULL,
  status TEXT DEFAULT 'active',
  created_at TIMESTAMP DEFAULT NOW()
);

-- Add tenant_id to core tables
ALTER TABLE students ADD COLUMN tenant_id TEXT;
ALTER TABLE branches ADD COLUMN tenant_id TEXT;

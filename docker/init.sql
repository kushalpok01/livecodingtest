-- Mock schema & seed data for the live coding interview exercise.

CREATE TABLE IF NOT EXISTS users (
  id SERIAL PRIMARY KEY,
  name TEXT NOT NULL,
  email TEXT UNIQUE NOT NULL,
  plan TEXT NOT NULL DEFAULT 'free' CHECK (plan IN ('free', 'pro', 'enterprise')),
  status TEXT NOT NULL DEFAULT 'active' CHECK (status IN ('active', 'inactive')),
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS orders (
  id SERIAL PRIMARY KEY,
  user_id INTEGER NOT NULL REFERENCES users(id) ON DELETE CASCADE,
  amount_cents INTEGER NOT NULL CHECK (amount_cents >= 0),
  status TEXT NOT NULL DEFAULT 'completed' CHECK (status IN ('pending', 'completed', 'refunded')),
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

INSERT INTO users (name, email, plan, status, created_at) VALUES
  ('Alice Johnson', 'alice@example.com', 'pro', 'active', NOW() - INTERVAL '58 days'),
  ('Bob Smith', 'bob@example.com', 'enterprise', 'active', NOW() - INTERVAL '54 days'),
  ('Carol Williams', 'carol@example.com', 'free', 'active', NOW() - INTERVAL '50 days'),
  ('David Brown', 'david@example.com', 'pro', 'inactive', NOW() - INTERVAL '46 days'),
  ('Eva Martinez', 'eva@example.com', 'enterprise', 'active', NOW() - INTERVAL '42 days'),
  ('Frank Lee', 'frank@example.com', 'free', 'active', NOW() - INTERVAL '38 days'),
  ('Grace Kim', 'grace@example.com', 'pro', 'active', NOW() - INTERVAL '35 days'),
  ('Henry Patel', 'henry@example.com', 'free', 'inactive', NOW() - INTERVAL '31 days'),
  ('Isabella Rossi', 'isabella@example.com', 'pro', 'active', NOW() - INTERVAL '28 days'),
  ('Jack Wilson', 'jack@example.com', 'enterprise', 'active', NOW() - INTERVAL '24 days'),
  ('Kira Novak', 'kira@example.com', 'pro', 'active', NOW() - INTERVAL '21 days'),
  ('Liam O''Connor', 'liam@example.com', 'free', 'inactive', NOW() - INTERVAL '18 days'),
  ('Maya Lin', 'maya@example.com', 'enterprise', 'active', NOW() - INTERVAL '15 days'),
  ('Noah Davis', 'noah@example.com', 'pro', 'active', NOW() - INTERVAL '12 days'),
  ('Olivia Chen', 'olivia@example.com', 'free', 'active', NOW() - INTERVAL '10 days'),
  ('Paul Garcia', 'paul@example.com', 'pro', 'active', NOW() - INTERVAL '7 days'),
  ('Quinn Brooks', 'quinn@example.com', 'free', 'active', NOW() - INTERVAL '5 days'),
  ('Rachel Adams', 'rachel@example.com', 'enterprise', 'active', NOW() - INTERVAL '3 days'),
  ('Samira Khan', 'samira@example.com', 'pro', 'inactive', NOW() - INTERVAL '2 days'),
  ('Tyler Moore', 'tyler@example.com', 'free', 'active', NOW() - INTERVAL '1 day')
ON CONFLICT (email) DO NOTHING;

INSERT INTO orders (user_id, amount_cents, status, created_at) VALUES
  (1, 4900, 'completed', NOW() - INTERVAL '57 days'),
  (2, 19900, 'completed', NOW() - INTERVAL '53 days'),
  (4, 4900, 'completed', NOW() - INTERVAL '45 days'),
  (5, 19900, 'completed', NOW() - INTERVAL '41 days'),
  (7, 4900, 'completed', NOW() - INTERVAL '34 days'),
  (1, 4900, 'completed', NOW() - INTERVAL '27 days'),
  (2, 19900, 'completed', NOW() - INTERVAL '23 days'),
  (9, 4900, 'completed', NOW() - INTERVAL '22 days'),
  (10, 29900, 'completed', NOW() - INTERVAL '20 days'),
  (4, 4900, 'refunded', NOW() - INTERVAL '19 days'),
  (11, 4900, 'completed', NOW() - INTERVAL '17 days'),
  (5, 19900, 'completed', NOW() - INTERVAL '14 days'),
  (13, 29900, 'completed', NOW() - INTERVAL '13 days'),
  (14, 9900, 'completed', NOW() - INTERVAL '11 days'),
  (7, 4900, 'completed', NOW() - INTERVAL '9 days'),
  (9, 9900, 'refunded', NOW() - INTERVAL '8 days'),
  (16, 4900, 'completed', NOW() - INTERVAL '6 days'),
  (10, 19900, 'completed', NOW() - INTERVAL '5 days'),
  (18, 29900, 'completed', NOW() - INTERVAL '3 days'),
  (11, 4900, 'pending', NOW() - INTERVAL '2 days'),
  (13, 19900, 'completed', NOW() - INTERVAL '2 days'),
  (14, 4900, 'pending', NOW() - INTERVAL '1 day'),
  (16, 9900, 'completed', NOW() - INTERVAL '12 hours'),
  (18, 19900, 'pending', NOW() - INTERVAL '4 hours');

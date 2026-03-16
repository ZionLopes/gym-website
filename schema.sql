-- =============================================
--  GYM MANAGEMENT SYSTEM — Supabase / PostgreSQL
--  Paste this into Supabase SQL Editor and RUN
-- =============================================

-- Trainers
CREATE TABLE IF NOT EXISTS trainers (
  trainer_id    SERIAL PRIMARY KEY,
  name          VARCHAR(100)  NOT NULL,
  specialization VARCHAR(100),
  email         VARCHAR(100)  UNIQUE NOT NULL,
  phone         VARCHAR(20),
  salary        DECIMAL(10,2),
  created_at    TIMESTAMP DEFAULT NOW()
);

-- Members
CREATE TABLE IF NOT EXISTS members (
  member_id   SERIAL PRIMARY KEY,
  name        VARCHAR(100) NOT NULL,
  email       VARCHAR(100) UNIQUE NOT NULL,
  phone       VARCHAR(20),
  dob         DATE,
  join_date   DATE DEFAULT CURRENT_DATE,
  trainer_id  INT REFERENCES trainers(trainer_id) ON DELETE SET NULL,
  created_at  TIMESTAMP DEFAULT NOW()
);

-- Memberships
CREATE TABLE IF NOT EXISTS memberships (
  membership_id SERIAL PRIMARY KEY,
  member_id     INT NOT NULL REFERENCES members(member_id) ON DELETE CASCADE,
  plan_type     VARCHAR(20) CHECK (plan_type IN ('monthly','quarterly','annual')) NOT NULL,
  start_date    DATE NOT NULL,
  end_date      DATE NOT NULL,
  price         DECIMAL(10,2) NOT NULL,
  created_at    TIMESTAMP DEFAULT NOW()
);

-- Payments
CREATE TABLE IF NOT EXISTS payments (
  payment_id   SERIAL PRIMARY KEY,
  member_id    INT NOT NULL REFERENCES members(member_id) ON DELETE CASCADE,
  amount       DECIMAL(10,2) NOT NULL,
  payment_date DATE DEFAULT CURRENT_DATE,
  method       VARCHAR(20) CHECK (method IN ('cash','card','upi','online')) NOT NULL,
  status       VARCHAR(20) DEFAULT 'paid' CHECK (status IN ('paid','pending','failed')),
  created_at   TIMESTAMP DEFAULT NOW()
);

-- Equipment
CREATE TABLE IF NOT EXISTS equipment (
  equipment_id  SERIAL PRIMARY KEY,
  name          VARCHAR(100) NOT NULL,
  category      VARCHAR(50),
  purchase_date DATE,
  condition     VARCHAR(20) DEFAULT 'good' CHECK (condition IN ('good','fair','needs_repair')),
  created_at    TIMESTAMP DEFAULT NOW()
);

-- Maintenance
CREATE TABLE IF NOT EXISTS maintenance (
  maintenance_id SERIAL PRIMARY KEY,
  equipment_id   INT NOT NULL REFERENCES equipment(equipment_id) ON DELETE CASCADE,
  service_date   DATE NOT NULL,
  notes          TEXT,
  cost           DECIMAL(10,2),
  created_at     TIMESTAMP DEFAULT NOW()
);

-- Attendance
CREATE TABLE IF NOT EXISTS attendance (
  attendance_id SERIAL PRIMARY KEY,
  member_id     INT NOT NULL REFERENCES members(member_id) ON DELETE CASCADE,
  check_in      TIMESTAMP DEFAULT NOW(),
  check_out     TIMESTAMP
);

-- =============================================
--  ROW LEVEL SECURITY — allow public access
--  (For a real app, set up proper auth instead)
-- =============================================
ALTER TABLE trainers    ENABLE ROW LEVEL SECURITY;
ALTER TABLE members     ENABLE ROW LEVEL SECURITY;
ALTER TABLE memberships ENABLE ROW LEVEL SECURITY;
ALTER TABLE payments    ENABLE ROW LEVEL SECURITY;
ALTER TABLE equipment   ENABLE ROW LEVEL SECURITY;
ALTER TABLE maintenance ENABLE ROW LEVEL SECURITY;
ALTER TABLE attendance  ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Allow all" ON trainers    FOR ALL USING (true) WITH CHECK (true);
CREATE POLICY "Allow all" ON members     FOR ALL USING (true) WITH CHECK (true);
CREATE POLICY "Allow all" ON memberships FOR ALL USING (true) WITH CHECK (true);
CREATE POLICY "Allow all" ON payments    FOR ALL USING (true) WITH CHECK (true);
CREATE POLICY "Allow all" ON equipment   FOR ALL USING (true) WITH CHECK (true);
CREATE POLICY "Allow all" ON maintenance FOR ALL USING (true) WITH CHECK (true);
CREATE POLICY "Allow all" ON attendance  FOR ALL USING (true) WITH CHECK (true);

-- =============================================
--  SAMPLE DATA
-- =============================================
INSERT INTO trainers (name, specialization, email, phone, salary) VALUES
  ('Rohit Sharma',   'Strength & Conditioning', 'rohit@gymapp.com', '9876543210', 35000),
  ('Priya Nair',     'Yoga & Flexibility',      'priya@gymapp.com', '9123456789', 30000),
  ('Arjun Mehta',    'Cardio & HIIT',           'arjun@gymapp.com', '9988776655', 32000);

INSERT INTO members (name, email, phone, dob, trainer_id) VALUES
  ('Aditya Kumar',   'aditya@email.com',  '9000011111', '1995-04-12', 1),
  ('Sneha Patel',    'sneha@email.com',   '9000022222', '1998-07-25', 2),
  ('Vikram Singh',   'vikram@email.com',  '9000033333', '1990-01-30', 1),
  ('Meera Joshi',    'meera@email.com',   '9000044444', '2000-11-05', 3);

INSERT INTO memberships (member_id, plan_type, start_date, end_date, price) VALUES
  (1, 'monthly',   '2026-03-01', '2026-03-31', 1500),
  (2, 'annual',    '2026-01-01', '2026-12-31', 12000),
  (3, 'quarterly', '2026-02-01', '2026-04-30', 4000),
  (4, 'monthly',   '2026-03-01', '2026-03-31', 1500);

INSERT INTO payments (member_id, amount, payment_date, method, status) VALUES
  (1, 1500, '2026-03-01', 'upi',  'paid'),
  (2, 12000,'2026-01-01', 'card', 'paid'),
  (3, 4000, '2026-02-01', 'cash', 'paid'),
  (4, 1500, '2026-03-01', 'online','paid');

INSERT INTO equipment (name, category, purchase_date, condition) VALUES
  ('Treadmill Pro X3',    'Cardio',    '2024-01-15', 'good'),
  ('Olympic Barbell Set', 'Strength',  '2023-06-10', 'good'),
  ('Rowing Machine',      'Cardio',    '2022-09-20', 'fair'),
  ('Dumbbell Rack 5-50kg','Strength',  '2023-03-05', 'good'),
  ('Leg Press Machine',   'Strength',  '2021-11-12', 'needs_repair');

CREATE TABLE users (
  id SERIAL PRIMARY KEY,
  email VARCHAR(255) UNIQUE NOT NULL,
  password_hash VARCHAR(255) NOT NULL,
  role VARCHAR(50) CHECK (role IN ('paciente', 'medico', 'admin')),
  full_name VARCHAR(255),
  created_at TIMESTAMP DEFAULT NOW()
);

CREATE TABLE doctors (
  id SERIAL PRIMARY KEY,
  user_id INT REFERENCES users(id),
  specialty VARCHAR(100),
  availability JSONB, -- { "monday": ["09:00","10:00"] }
  is_approved BOOLEAN DEFAULT FALSE
);

CREATE TABLE appointments (
  id SERIAL PRIMARY KEY,
  patient_id INT REFERENCES users(id),
  doctor_id INT REFERENCES doctors(id),
  scheduled_at TIMESTAMP,
  status VARCHAR(50) CHECK (status IN ('agendada', 'cancelada', 'completada')),
  payment_status VARCHAR(50),
  video_room_url TEXT
);

CREATE TABLE medical_records (
  id SERIAL PRIMARY KEY,
  appointment_id INT REFERENCES appointments(id),
  diagnosis TEXT,
  treatment TEXT,
  clinical_notes TEXT,
  created_at TIMESTAMP DEFAULT NOW()
);

CREATE TABLE documents (
  id SERIAL PRIMARY KEY,
  patient_id INT REFERENCES users(id),
  file_url TEXT,
  uploaded_at TIMESTAMP DEFAULT NOW()
);
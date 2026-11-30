-- EGN 475 Week 4 Assignment 4.1
-- Bella Vista Salon
-- Student: Swastika Poudel

DROP TABLE IF EXISTS appointments;
DROP TABLE IF EXISTS services;
DROP TABLE IF EXISTS users;

-- Salon staff accounts. Appointments may optionally be assigned to a user.
CREATE TABLE users (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    username TEXT NOT NULL UNIQUE,
    password_hash TEXT NOT NULL,
    role TEXT NOT NULL DEFAULT 'staff'
);

-- Services offered by the salon, with prices stored as whole cents.

CREATE TABLE services (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    name TEXT NOT NULL,
    category TEXT NOT NULL DEFAULT 'Beauty',
    description TEXT NOT NULL DEFAULT '',
    duration_minutes INTEGER NOT NULL DEFAULT 30,
    price_cents INTEGER NOT NULL,
    active INTEGER NOT NULL DEFAULT 1
);


-- A booking belongs to one service and may be associated with a staff user.
-- date is stored as TEXT in YYYY-MM-DD format; time is stored as TEXT.
CREATE TABLE appointments (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    user_id INTEGER,
    service_id INTEGER NOT NULL,
    client_name TEXT NOT NULL,
    date TEXT NOT NULL,
    time TEXT NOT NULL,
    status TEXT NOT NULL DEFAULT 'Pending',
    notes TEXT,
    created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (user_id) REFERENCES users(id),
    FOREIGN KEY (service_id) REFERENCES services(id)
);


INSERT INTO services
    (name, category, description, duration_minutes, price_cents, active)
VALUES
    ('Classic Haircut', 'Hair',
     'Professional haircut and styling tailored to your look.',
     45, 4500, 1),

    ('Hair Coloring', 'Hair',
     'Custom hair color services for a fresh new look.',
     120, 12500, 1),

    ('Blowout', 'Hair',
     'Professional blowout for a smooth and polished finish.',
     45, 5500, 1),

    ('Manicure', 'Nails',
     'Professional nail care and manicure treatment.',
     45, 3500, 1),

    ('Pedicure', 'Nails',
     'Relaxing pedicure with nail care and polish.',
     60, 5000, 1),

    ('Signature Facial', 'Skin',
     'A refreshing facial treatment for healthy-looking skin.',
     60, 7500, 1);


INSERT INTO appointments
    (user_id, service_id, client_name, date, time, notes)
VALUES
    (NULL, 1, 'Avery Johnson', '2026-12-02', '10:00', 'Prefers a short layered cut.'),
    (NULL, 4, 'Morgan Lee', '2026-12-03', '13:30', 'Regular polish.'),
    (NULL, 6, 'Riley Chen', '2026-12-04', '11:15', 'First visit.');
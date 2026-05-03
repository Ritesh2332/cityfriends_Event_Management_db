-- Cities
INSERT INTO cities (name, state, latitude, longitude) VALUES
('New Delhi', 'Delhi', 28.6139, 77.2090),
('Mumbai', 'Maharashtra', 19.0760, 72.8777),
('Bangalore', 'Karnataka', 12.9716, 77.5946);

-- ------------------------------
-- Users
-- Note: IDs will autoincrement. We create enough users so user with id=2 exists.
-- ------------------------------
INSERT INTO users (name, email, city_id) VALUES
('Ritesh Kumar', 'ritesh@example.com', 1),
('Amit Singh', 'amit@example.com', 1),
('Priya Sharma', 'priya@example.com', 2),
('Rahul Verma', 'rahul@example.com', 2),
('Sneha Das', 'sneha@example.com', 3),
('Karan Kapoor', 'karan@example.com', 3);

-- ------------------------------
-- Events
-- We create 6 events so event_id = 5 exists.
-- Use future dates (relative to Nov 2025) so upcoming_events view shows them.
-- ------------------------------
INSERT INTO events (title, city_id, host_user_id, starts_at, ends_at, created_at) VALUES
('Morning Walk', 1, 1, '2026-07-10 06:00:00', '2026-07-10 07:00:00', CURRENT_TIMESTAMP),
('Tech Meetup', 1, 2, '2026-07-12 18:00:00', '2026-07-12 20:00:00', CURRENT_TIMESTAMP),
('Live Concert', 2, 3, '2026-07-15 19:30:00', '2026-07-15 22:00:00', CURRENT_TIMESTAMP),
('Food Crawl', 2, 4, '2026-07-16 17:00:00', '2026-07-16 20:00:00', CURRENT_TIMESTAMP),
('Startup Pitch Night', 3, 6, '2026-07-20 17:00:00', '2026-07-20 19:00:00', CURRENT_TIMESTAMP),
('Yoga Morning', 1, 1, '2026-07-09 07:00:00', '2026-07-09 08:00:00', CURRENT_TIMESTAMP);

-- ------------------------------
-- Attendances (RSVPs)
-- ------------------------------
INSERT INTO attendances (user_id, event_id, rsvp_status) VALUES
(1, 1, 'yes'),
(2, 1, 'maybe'),
(1, 2, 'yes'),
(2, 2, 'yes'),
(3, 3, 'yes'),
(4, 3, 'maybe'),
(3, 4, 'yes'),
(4, 4, 'yes'),
(5, 5, 'maybe'),
(6, 5, 'yes'),
(2, 5, 'yes'); 

-----------------------------------------------------------------

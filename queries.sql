-- This file contains example queries that demonstrate
-- how the CityFriends database can be used.

-- 1) Find upcoming events in a given city
SELECT e.id, e.title, e.starts_at, u.name AS host
FROM events e
JOIN users u ON e.host_user_id = u.id
JOIN cities c ON e.city_id = c.id
WHERE c.name = 'New Delhi'
  AND e.starts_at > CURRENT_TIMESTAMP
ORDER BY e.starts_at;

-- 2) Count how many users have RSVP'd to each event
SELECT e.id, e.title, COUNT(a.user_id) AS attendees
FROM events e
LEFT JOIN attendances a ON e.id = a.event_id
GROUP BY e.id
ORDER BY attendees DESC;

-- -- 3) Add a new user to the platform
-- INSERT INTO users (name, email, city_id)
-- VALUES ('Ritesh', 'r@example.com', 1);

-- 4) RSVP to an event or update an existing RSVP
INSERT INTO attendances (user_id, event_id, rsvp_status)
VALUES (2, 5, 'yes')
ON CONFLICT(user_id, event_id)
DO UPDATE SET rsvp_status = excluded.rsvp_status;

-- 5) most active city by events
SELECT c.name, COUNT(e.id) AS total_events
FROM cities c
JOIN events e ON c.id = e.city_id
GROUP BY c.id
ORDER BY total_events DESC;

-- 6) Most active users
SELECT u.name, COUNT(a.event_id) AS events_joined
FROM users u
JOIN attendances a ON u.id = a.user_id
GROUP BY u.id
ORDER BY events_joined DESC;

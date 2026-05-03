-- This file defines the schema for the CityFriends database.
-- It includes tables for cities, users, events, and RSVPs.

-- Enable foreign key constraints
PRAGMA foreign_keys = ON;

-- Cities represent locations where users live and events occur
CREATE TABLE cities (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    name TEXT NOT NULL,
    state TEXT,
    latitude REAL,
    longitude REAL
);

-- Users of the application
CREATE TABLE users (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    city_id INTEGER NOT NULL,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (city_id) REFERENCES cities(id)
);

-- Events created by users in a specific city
CREATE TABLE events (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    title TEXT NOT NULL,
    city_id INTEGER NOT NULL,
    host_user_id INTEGER NOT NULL,
    starts_at DATETIME NOT NULL,
    ends_at DATETIME,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (city_id) REFERENCES cities(id),
    FOREIGN KEY (host_user_id) REFERENCES users(id)
);

-- RSVPs indicate whether a user plans to attend an event
CREATE TABLE attendances (
    user_id INTEGER NOT NULL,
    event_id INTEGER NOT NULL,
    rsvp_status TEXT CHECK (rsvp_status IN ('yes', 'no', 'maybe')),
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (user_id, event_id),
    FOREIGN KEY (user_id) REFERENCES users(id),
    FOREIGN KEY (event_id) REFERENCES events(id)
);

-- Indexes to improve performance of common queries
CREATE INDEX idx_users_city ON users(city_id);
CREATE INDEX idx_events_city ON events(city_id);
CREATE INDEX idx_events_starts_at ON events(starts_at);

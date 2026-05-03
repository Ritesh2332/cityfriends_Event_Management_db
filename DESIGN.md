# Design Document

By Ritesh Kumar Paswan

Video overview: <https://youtu.be/4feVZK4ZREw?si=xjd0VWdZFNjcNsdl>

## Scope
### Purpose of the Database

CityFriends is a relational database designed to help people discover local social events and participate in them based on their city. The database focuses on organizing users, cities, events, and RSVPs in a structured way so that people moving to a new city or exploring their current one can easily find activities and engage with others.

The goal of this project is to model the core data behind a social discovery platform similar in spirit to Meetup or Bumble BFF, but simplified to focus on clean relational design using SQL.

### In-Scope Entities

The database includes the following:

1. Users — individuals who attend or host events
2. Cities — locations where users live and events take place
3. Events — activities such as meetups, walks, workshops, or social gatherings
4. Attendances (RSVPs) — records indicating whether a user plans to attend an event

These entities cover the essential data needed for event discovery and participation.

## Out-of-Scope

The following features are intentionally excluded:

1. Messaging or chat between users

2. Payments, ticketing, or subscriptions

3. User authentication (passwords, login systems)

4. Media storage (photos, videos)

5. Advanced recommendations or machine learning

6. Social posts, comments, or likes

The project focuses strictly on the database layer and relational modeling.

## Functional Requirements
### What Users Can Do

Using this database, users or applications can:

1. View upcoming events in a specific city
2. See who is hosting an event
3. RSVP to events as yes, no, or maybe
4. Update their RSVP status
5. Count how many users are attending an event
6. Add new users and events

These operations represent typical real-world interactions in a social event platform.

## Beyond the Scope
### Users cannot:

1. Chat with other users
2. Create private or invitation-only events
3. Upload content
4. Manage event payments
5. Follow or block other users

These features would require additional tables and logic not necessary for this project.

## Representation
### Entities
#### Cities

- id (Primary Key)
- name
- state
- latitude
- longitude

 Cities group users and events by location.

#### Users

- id (Primary Key)
- name
- email (Unique)
- city_id (Foreign Key → cities.id)
- created_at

The email field is unique to avoid duplicate users. Each user must belong to a valid city.

#### Events

- id (Primary Key)
- title
- city_id (Foreign Key → cities.id)
- host_user_id (Foreign Key → users.id)
- starts_at
- ends_at
- created_at

Each event is hosted by a user and linked to a city.

#### Attendances (RSVPs)

- user_id (Foreign Key)
- event_id (Foreign Key)
- rsvp_status (yes, no, maybe)
- created_at

A composite primary key (user_id, event_id) prevents duplicate RSVPs.

### Relationships

- A city can have many users
- A city can have many events
- A user can host many events
- A user can RSVP to many events
- An event can have many RSVPs

The many-to-many relationship between users and events is handled using the attendances table.

### Optimizations

#### To improve performance, the following indexes were created:

- Index on users.city_id to quickly find users by city
- Index on events.city_id to filter events by location
- Index on events.starts_at to efficiently retrieve upcoming events

These optimizations improve performance for the most common queries.

### Limitations

- Events can only have one host
- No support for friendships or social connections
- No tagging or categorization of events
- RSVP history beyond current status is not stored
- Not optimized for very large datasets

These limitations were accepted to keep the schema simple and focused.



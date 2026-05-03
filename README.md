## CityFriends – Event Management Database (SQLite)

CityFriends is a relational database system built using SQLite to manage users, cities, events, and RSVPs. It simulates a social platform where users can discover events, RSVP, and analyze participation trends.

---

### Features

- Manage users and their associated cities  
- Create and track events hosted by users  
- RSVP system with status (yes, no, maybe)  
- Analytical queries for:
  - Event popularity
  - User participation
  - City-wise activity  

---

### Database Schema

The database consists of four main tables:

- **cities** → stores location data  
- **users** → stores user information  
- **events** → stores event details  
- **attendances** → manages RSVP relationships (many-to-many)  

---

### ER Diagram

![ER Diagram](CityFriends_ER_Diagram.png)

---

### How to Run

1. Open terminal  
2. Run SQLite:

```bash
sqlite3 cityfriends.db

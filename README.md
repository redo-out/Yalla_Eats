# Yalla Eats – SQL Project

## About the Project

Yalla Eats is a database project designed to manage restaurants and their dishes using PostgreSQL.

The project focuses on learning SQL basics and practicing database operations.

## Technologies Used

- PostgreSQL
- Docker

## Project Structure

```text
yalla-eats/
│
├── schema.sql
├── seed.sql
├── crud.sql
├── queries.sql
├── bonus_jointures.sql
└── README.md
```

## Project Steps

### Database Creation
- Design the database using an ERD.
- Create the `yalla_eats` database.
- Create the `restaurants` and `plats` tables.
- Add primary keys, foreign keys and constraints.

### Insert Data
- Add at least 5 restaurants.
- Add at least 20 dishes.
- Use different categories, prices and dates.

### CRUD Operations

- `INSERT` – Add a new dish.
- `UPDATE` – Modify a dish.
- `DELETE` – Remove a dish.

### SQL Queries

- **Read:** SELECT
- **Filter:** WHERE, LIKE, IN
- **Sort:** ORDER BY, LIMIT
- **Calculate:** COUNT, AVG, MIN, MAX, SUM
- **Group:** GROUP BY, HAVING

### Bonus – Joins
Practice SQL joins to:
- Display dishes with their restaurant information.
- Calculate average prices per restaurant.
- Find restaurants without dishes.
- Count dishes by cuisine type.

## How to Run

1. Start Docker:

```bash
docker compose up -d
```

2. Connect to PostgreSQL:

```bash
docker exec -it postgres psql -U postgres
```

3. Create the database:

```sql
CREATE DATABASE yalla_eats;
```

4. Connect to the database:

```sql
\c yalla_eats
```

## Objective

The goal of this project is to understand relational databases, practice PostgreSQL and improve SQL query skills.
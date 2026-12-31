
# Campus Clinic Appointment Chatbot
## Database Design

### 1. Introduction

The database is responsible for storing and managing the information required by the Campus Clinic Appointment Chatbot.

It stores student details, appointment types, available appointment slots, appointment bookings and administrator information.

The system uses a relational database approach, where information is organised into related tables. SQLite will be used as the database management system.

The database is designed to support the following operations:

- Register and store student information.
- Store the different types of clinic appointments.
- Manage available appointment dates and time slots.
- Record student appointment bookings.
- Retrieve, cancel and reschedule appointments.
- Allow administrators to manage appointment availability.

### 2. Database Entities

The database will consist of the following main entities:

#### 2.1 Student

Stores basic information about students who use the chatbot to book appointments.

#### 2.2 Appointment Type

Stores the different categories of appointments offered by the campus clinic.

#### 2.3 Appointment Slot

Stores the dates and times that students can select when booking appointments.

#### 2.4 Appointment

Stores the details of appointments booked by students, including the booking reference and appointment status.

#### 2.5 Administrator

Stores information about clinic administrators who are responsible for managing appointment schedules and availability.



### 3. Database Table Structures

The database consists of five main tables. Each table stores specific information required by the appointment booking system.

#### 3.1 Student Table

Stores information about students using the chatbot.

| Column | Data Type | Constraint | Description |
|---|---|---|---|
| student_id | INTEGER | Primary Key, Auto Increment | Unique student identifier |
| student_number | TEXT | UNIQUE, NOT NULL | Student registration number |
| full_name | TEXT | NOT NULL | Student's full name |
| email | TEXT | UNIQUE, NOT NULL | Student's email address |
| created_at | DATETIME | DEFAULT CURRENT_TIMESTAMP | Date the record was created |

#### 3.2 Appointment Type Table

Stores the different types of appointments offered by the clinic.

| Column | Data Type | Constraint | Description |
|---|---|---|---|
| type_id | INTEGER | Primary Key, Auto Increment | Unique appointment type identifier |
| type_name | TEXT | UNIQUE, NOT NULL | Name of appointment type |
| description | TEXT | NULL | Description of appointment type |

#### 3.3 Appointment Slot Table

Stores the dates and times available for appointments.

| Column | Data Type | Constraint | Description |
|---|---|---|---|
| slot_id | INTEGER | Primary Key, Auto Increment | Unique slot identifier |
| appointment_date | DATE | NOT NULL | Date of appointment |
| start_time | TIME | NOT NULL | Appointment starting time |
| end_time | TIME | NOT NULL | Appointment ending time |
| admin_id | INTEGER | Foreign Key | Administrator who created the slot |

#### 3.4 Appointment Table

Stores appointment bookings made by students.

| Column | Data Type | Constraint | Description |
|---|---|---|---|
| appointment_id | INTEGER | Primary Key, Auto Increment | Unique appointment identifier |
| student_id | INTEGER | Foreign Key, NOT NULL | Student who booked |
| type_id | INTEGER | Foreign Key, NOT NULL | Selected appointment type |
| slot_id | INTEGER | Foreign Key, NOT NULL | Selected appointment slot |
| reference_code | TEXT | UNIQUE, NOT NULL | Unique booking reference |
| status | TEXT | NOT NULL | Booking status |
| created_at | DATETIME | DEFAULT CURRENT_TIMESTAMP | Date booking was made |

#### 3.5 Administrator Table

Stores information about clinic administrators.

| Column | Data Type | Constraint | Description |
|---|---|---|---|
| admin_id | INTEGER | Primary Key, Auto Increment | Unique administrator identifier |
| full_name | TEXT | NOT NULL | Administrator's full name |
| email | TEXT | UNIQUE, NOT NULL | Administrator's email |
| password_hash | TEXT | NOT NULL | Securely hashed login password |

### 4. Database Relationships

The tables are connected using primary keys and foreign keys.

1. One student can have multiple appointments.
2. Each appointment belongs to one student.
3. One appointment type can be associated with multiple appointments.
4. Each appointment uses one appointment type.
5. One appointment slot can have multiple historical booking records, but only one active booking at a time.
6. One administrator can create multiple appointment slots.
7. Each appointment slot is created by one administrator.

### 5. Database Integrity

The database will apply constraints to maintain accurate and consistent information.

- Primary keys uniquely identify records.
- Foreign keys maintain relationships between tables.
- Unique constraints prevent duplicate student numbers, email addresses and booking references.
- Required fields cannot contain NULL values.
- Appointment statuses will be restricted to approved values such as booked, cancelled and completed.
- A slot cannot have more than one active booking.
- Cancelled appointments should release their slots for future bookings.

### 6. Data Integrity Rules

The following rules will be applied to maintain data accuracy, consistency and reliability:

1. Each student must have a unique student number and email address.
2. Every appointment must be linked to an existing student.
3. Every appointment must be linked to a valid appointment type and appointment slot.
4. An appointment slot can only have one active booking at a time.
5. Appointment status must be either Booked, Cancelled or Completed.
6. When an appointment is cancelled, its time slot becomes available for another student.
7. Cancelled appointments must remain in the database to preserve booking history.
8. Administrator passwords must be securely stored using password hashing.
9. Primary keys and foreign keys must be used to maintain database relationships.
10. Required fields must not contain empty or NULL values.


### 7. Entity Relationship Diagram (ERD)

The Entity Relationship Diagram illustrates the structure of the database and shows how the different entities are connected through primary keys and foreign keys.

```mermaid
erDiagram
STUDENT ||--o{ APPOINTMENT : makes
    APPOINTMENT_TYPE ||--o{ APPOINTMENT : categorises
    APPOINTMENT_SLOT ||--o{ APPOINTMENT : assigned_to
    ADMINISTRATOR ||--o{ APPOINTMENT_SLOT : creates

    STUDENT {
        INTEGER student_id PK
        TEXT student_number UK
        TEXT full_name
        TEXT email UK
        DATETIME created_at
    }

    APPOINTMENT_TYPE {
        INTEGER type_id PK
        TEXT type_name UK
        TEXT description
    }

    APPOINTMENT_SLOT {
        INTEGER slot_id PK
        DATE appointment_date
        TIME start_time
        TIME end_time
        INTEGER admin_id FK
    }

    APPOINTMENT {
        INTEGER appointment_id PK
        INTEGER student_id FK
        INTEGER type_id FK
        INTEGER slot_id FK
        TEXT reference_code UK
        TEXT status
        DATETIME created_at
    }

    ADMINISTRATOR {
        INTEGER admin_id PK
        TEXT full_name
        TEXT email UK
        TEXT password_hash
    }
```

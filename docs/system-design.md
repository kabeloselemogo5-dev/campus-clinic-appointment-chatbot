# Campus Clinic Appointment Chatbot
## System Design

### 1. Use Case Diagram

The diagram illustrates how students and clinic
administrators interact with the system.

```mermaid
flowchart LR
    Student([Student])
    Admin([Clinic Administrator])

    subgraph System["Campus Clinic Appointment Chatbot"]
        A[Start chatbot]
        B[Enter student details]
        C[Select appointment type]
        D[Check availability]
        E[Book appointment]
        F[View appointment]
        G[Cancel appointment]
        H[Reschedule appointment]

        I[Manage schedules]
        J[Manage time slots]
        K[View booking records]
    end

    Student --- A
    Student --- B
    Student --- C
    Student --- D
    Student --- E
    Student --- F
    Student --- G
    Student --- H

    Admin --- I
    Admin --- J
    Admin --- K 
```


### 2. System Architecture Diagram

The system follows a layered architecture consisting of a presentation layer, application layer, business logic layer and database layer.

```mermaid
flowchart TD
    A[Student] --> B[Web Interface]

    B --> C[Flask Application]

    C --> D[Chatbot Module]
    C --> E[Appointment Booking Module]

    D --> F[Conversation Management]
    E --> G[Appointment Validation]

    F --> H[(SQLite Database)]
    G --> H

    H --> I[Retrieve or Store Data]

    I --> C
    C --> B
    B --> J[Display Response to Student]
```

**Architecture Components**

1. Presentation Layer: Provides the user interface using HTML, CSS and JavaScript.
2. Application Layer: Uses Flask to receive and process requests.
3. Business Logic Layer: Handles chatbot conversations, appointment booking and validation.
4. Database Layer: Uses SQLite to store and retrieve student and appointment information.

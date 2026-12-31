
# Campus Clinic Appointment Chatbot
## Chatbot Conversation Flow

### 1. Introduction

The chatbot conversation flow describes how students interact with the Campus Clinic Appointment Chatbot when accessing clinic appointment services.

The chatbot guides students through different steps, including providing their details, selecting an appointment type, checking availability and booking an appointment.

It also allows students to view, cancel and reschedule existing appointments.

### 2. Main Conversation Flow

The following steps describe the main appointment booking process:

| Step | Process | Description |
|---|---|---|
| 1 | Welcome Message | The chatbot greets the student and introduces its services. |
| 2 | Collect Student Details | The chatbot requests the student's full name, student number and email address. |
| 3 | Validate Details | The system checks that the information provided is valid. |
| 4 | Select Appointment Type | The student selects the type of clinic appointment required. |
| 5 | Check Availability | The chatbot retrieves available appointment dates and time slots. |
| 6 | Select Appointment Slot | The student chooses an available appointment slot. |
| 7 | Confirm Booking | The chatbot displays the booking details and asks the student to confirm. |
| 8 | Save Appointment | The system saves the booking in the database. |
| 9 | Generate Reference | The system generates a unique appointment reference number. |
| 10 | Display Confirmation | The chatbot displays the booking confirmation to the student. |

### 3. Alternative Conversation Scenarios

The chatbot must also handle situations where the student cannot complete the normal booking process.

| Scenario | Chatbot Response or Action |
|---|---|
| Invalid Student Details | The chatbot informs the student that the information is invalid and requests the correct details. |
| No Available Slots | The chatbot informs the student that no appointment slots are currently available and allows them to check another date. |
| Student Does Not Confirm | The chatbot allows the student to cancel the booking process before the appointment is saved. |
| View Appointment | The chatbot allows the student to retrieve an existing appointment using their details or booking reference. |
| Cancel Appointment | The chatbot asks the student to confirm cancellation and updates the appointment status. |
| Reschedule Appointment | The chatbot displays available slots and allows the student to select a new appointment time. |
| Invalid Selection | The chatbot informs the student that the selected option is invalid and asks them to try again. |

### 4. Chatbot Flowchart

The flowchart illustrates the sequence of interactions between the student and the chatbot during the appointment booking process.

```mermaid
flowchart TD

    A([Start]) --> B[Display Welcome Message]

    B --> C[Collect Student Details]

    C --> D{Are Details Valid?}

    D -->|No| E[Request Correct Details]
    E --> C

    D -->|Yes| F[Select Appointment Type]

    F --> G[Check Available Slots]

    G --> H{Are Slots Available?}

    H -->|No| I[Display No Availability Message]
    I --> J{Check Another Date?}

    J -->|Yes| G
    J -->|No| Z([End])

    H -->|Yes| K[Display Available Slots]

    K --> L[Student Selects Slot]

    L --> M[Display Booking Details]

    M --> N{Confirm Booking?}

    N -->|No| O[Return to Slot Selection]
    O --> K

    N -->|Yes| P[Save Appointment]

    P --> Q[Generate Booking Reference]

    Q --> R[Display Confirmation]

    R --> Z([End])
```

### 5. Sample Chatbot Conversation

The following example demonstrates how a student may interact with the chatbot.

| Participant | Conversation |
|---|---|
| Chatbot | Welcome to the Campus Clinic Appointment Chatbot. How can I assist you today? |
| Student | I want to book an appointment. |
| Chatbot | Sure! Please provide your full name. |
| Student | John Smith. |
| Chatbot | Please enter your student number. |
| Student | 12345678. |
| Chatbot | Please provide your student email address. |
| Student | john@example.com. |
| Chatbot | Which type of appointment would you like to book? |
| Student | General consultation. |
| Chatbot | Let me check the available appointment slots for you. |
| Chatbot | The following slots are available: Monday at 09:00 and Tuesday at 10:00. |
| Student | I would like Monday at 09:00. |
| Chatbot | You selected Monday at 09:00 for a general consultation. Would you like to confirm this booking? |
| Student | Yes. |
| Chatbot | Your appointment has been successfully booked. Your reference number is CLINIC001. Thank you for using the Campus Clinic Appointment Chatbot. |

### 6. Important Chatbot Rules

The chatbot must follow these rules when interacting with students:

1. Student information must be validated before an appointment can be booked.
2. Only available appointment slots can be selected.
3. The chatbot must prevent multiple active bookings for the same appointment slot.
4. A booking must only be saved after the student confirms the appointment.
5. Every successful booking must receive a unique reference number.
6. Cancelled appointments must release their time slots for future bookings.
7. The chatbot must provide clear messages when errors occur or no appointment slots are available.
8. The chatbot must not provide medical diagnoses or treatment recommendations.

### 7. Conclusion

The conversation flow provides a structured approach to how students will interact with the Campus Clinic Appointment Chatbot.

It ensures that the chatbot guides students through the appointment booking process while handling alternative situations such as invalid information, unavailable slots, cancellations and rescheduling.

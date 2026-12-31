
# Campus Clinic Appointment Chatbot
## Testing Documentation

### 1. Introduction

Testing is an important part of the software development process. It helps identify errors, verify system functionality and ensure that the application meets its requirements.

The Campus Clinic Appointment Chatbot will undergo different types of testing to ensure that students can interact with the chatbot and successfully manage their clinic appointments.

### 2. Testing Objectives

The main objectives of testing are:

1. To verify that all chatbot features work as expected.
2. To ensure that student information is validated correctly.
3. To confirm that appointment availability is displayed accurately.
4. To prevent students from booking occupied appointment slots.
5. To ensure that appointment bookings are saved correctly.
6. To verify that students can view, cancel and reschedule appointments.
7. To identify and correct errors within the application.
8. To ensure that the system is easy to use and reliable.

### 3. Types of Testing

| No. | Testing Type | Description |
|---|---|---|
| 1 | Unit Testing | Tests individual components and functions to ensure that they work correctly. |
| 2 | Integration Testing | Tests whether different system components work together correctly, such as the chatbot and database. |
| 3 | Functional Testing | Checks whether the application performs the functions described in the system requirements. |
| 4 | Validation Testing | Ensures that information entered by students is correct and follows the required format. |
| 5 | Usability Testing | Evaluates whether students can easily understand and use the chatbot. |
| 6 | Security Testing | Checks whether student information is protected and administrator access is restricted. |

### 4. Test Cases

The following test cases will be used to verify the functionality of the Campus Clinic Appointment Chatbot.

| Test ID | Feature | Test Scenario | Expected Result |
|---|---|---|---|
| TC01 | Welcome Message | Student opens the chatbot. | Chatbot displays a welcome message. |
| TC02 | Student Details | Student enters valid information. | System accepts and validates the information. |
| TC03 | Student Details | Student enters incomplete or invalid information. | System displays an error message and requests correct information. |
| TC04 | Appointment Type | Student selects an available appointment type. | System accepts the selected appointment type. |
| TC05 | Slot Availability | Student requests available appointment slots. | System displays available dates and times. |
| TC06 | Slot Availability | No appointment slots are available. | System informs the student that no slots are available. |
| TC07 | Appointment Booking | Student confirms a booking for an available slot. | System saves the appointment successfully. |
| TC08 | Duplicate Booking Prevention | Student attempts to book an already occupied slot. | System prevents the duplicate booking. |
| TC09 | Booking Reference | Student successfully books an appointment. | System generates a unique booking reference. |
| TC10 | View Appointment | Student requests an existing appointment. | System displays the correct appointment details. |
| TC11 | Cancel Appointment | Student confirms cancellation. | System updates the appointment status to cancelled and releases the slot. |
| TC12 | Reschedule Appointment | Student selects a new available slot. | System updates the appointment to the new slot. |
| TC13 | Administrator | Administrator creates an appointment slot. | System saves the new slot successfully. |
| TC14 | Administrator Login | User enters incorrect administrator login details. | System denies access and displays an error message. |

### 5. Test Environment

The following tools and technologies will be used during testing:

| Component | Technology | Purpose |
|---|---|---|
| Programming Language | Python | Testing application logic and functionality. |
| Web Framework | Flask | Running and testing the web application. |
| Database | SQLite | Testing database operations and data storage. |
| Testing Framework | Python unittest | Creating and executing automated tests. |
| Code Editor | Visual Studio Code | Writing, debugging and testing application code. |
| Browser | Google Chrome or Microsoft Edge | Testing the chatbot interface. |

### 6. Testing Approach

Testing will be conducted throughout the development process.

Individual functions will first be tested to ensure that they work correctly. After that, different components will be integrated and tested together.

The complete application will then undergo functional and usability testing to confirm that students can successfully interact with the chatbot and manage their appointments.

Any errors identified during testing will be corrected and the affected features will be tested again.

### 7. Conclusion

Testing will help ensure that the Campus Clinic Appointment Chatbot meets its functional and non-functional requirements.

Through different testing methods, the system will be evaluated to ensure that it is reliable, secure, user-friendly and capable of managing student appointment bookings correctly.

# ⚖️ Declarative vs Programmatic Decisions

| Business Requirement | Technology | Why |
|----------------------|------------|-----|
| Default status when Student is created | Flow | Simple field automation without code |
| Complex validation during job application | Apex | Multiple business rules and validations |
| Interactive student dashboard | LWC | Dynamic UI with Apex integration |
| Process 50,000 application records | Batch Apex | Handles large data volumes efficiently |
| Send candidate data to recruitment system | Queueable Apex | Background REST API callout |
| Prevent duplicate applications | Apex Trigger | Server-side validation before insert |
| Update a field when another field changes | Record-Triggered Flow | Simple declarative automation |

## Design Principle

- Use **Flow** for simple automation.
- Use **Apex** for complex business logic.
- Use **LWC** for rich user interfaces.
- Use **Batch/Queueable** for asynchronous processing.
# Event Booking Data Warehouse
## Overview
This project implements a dimensional data warehouse schema for an event booking system.
It is designed to support analytical queries and business intelligence reporting related to
bookings, revenue, activities, facilities, accommodations, and supervisors.

The schema follows data warehousing best practices using fact and dimension tables
(star / snowflake schema).

---

## Business Use Case
Organizations that manage events often need insights such as:
- Total revenue by event type
- Booking trends over time
- Facility and accommodation utilization
- Supervisor workload and assignment tracking
This data warehouse enables such analysis by structuring transactional data
into analytics-friendly tables.
---

## Schema Design
### Dimension Tables
- **dim_client** – Client information
- **dim_client_rep** – Client representative details
- **dim_event** – Event types and descriptions
- **dim_activity** – Activities associated with bookings
- **dim_facility** – Facilities used during events
- **dim_accommodation** – Accommodation types
- **dim_supervisor** – Supervisors and contract details
- **dim_date** – Calendar date dimension

### Fact Tables
- **fact_booking** – Core booking transactions and charges
- **fact_booking_activity** – Activities linked to bookings
- **fact_booking_facility** – Facilities linked to bookings
- **fact_booking_accommodation** – Accommodation linked to bookings
---

## Technologies Used
- ORACLE
- Dimensional Modeling (Fact & Dimension Tables)
- Designed for BI tools such as Power BI


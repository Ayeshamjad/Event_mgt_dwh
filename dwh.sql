-- Creating dimension tables
CREATE TABLE dim_client (
    client_id NUMBER PRIMARY KEY,
    client_type VARCHAR2(50),
    name VARCHAR2(100)
);

CREATE TABLE dim_client_rep (
    rep_id NUMBER PRIMARY KEY,
    name VARCHAR2(100),
    mobile VARCHAR2(20),
    emergency_number VARCHAR2(20),
    email VARCHAR2(100)
);

CREATE TABLE dim_event (
    event_id NUMBER PRIMARY KEY,
    event_type VARCHAR2(50),
    description VARCHAR2(200)
);

CREATE TABLE dim_facility (
    facility_id NUMBER PRIMARY KEY,
    city VARCHAR2(100),
    type VARCHAR2(50),
    description VARCHAR2(200)
);

CREATE TABLE dim_activity (
    activity_id NUMBER PRIMARY KEY,
    type VARCHAR2(50),
    description VARCHAR2(200)
);

CREATE TABLE dim_supervisor (
    supervisor_id NUMBER PRIMARY KEY,
    type VARCHAR2(50),
    contract_start_date DATE,
    contract_end_date DATE,
    name VARCHAR2(100),
    salary NUMBER
);

CREATE TABLE dim_accommodation (
    accommodation_id NUMBER PRIMARY KEY,
    type VARCHAR2(50),
    description VARCHAR2(200)
);

CREATE TABLE dim_date (
    date_id NUMBER PRIMARY KEY,
    calendar_date DATE
);

-- Creating fact tables
CREATE TABLE fact_booking (
    booking_id NUMBER PRIMARY KEY,
    client_id NUMBER,
    client_rep_id NUMBER,
    event_id NUMBER,
    date_id NUMBER,
    charges NUMBER,
    FOREIGN KEY (client_id) REFERENCES dim_client(client_id),
    FOREIGN KEY (client_rep_id) REFERENCES dim_client_rep(rep_id),
    FOREIGN KEY (event_id) REFERENCES dim_event(event_id),
    FOREIGN KEY (date_id) REFERENCES dim_date(date_id)
);

CREATE TABLE fact_booking_activity (
    booking_id NUMBER,
    factivity_id NUMBER,
    supervisor_id NUMBER,
    date_id NUMBER,
    PRIMARY KEY (booking_id, factivity_id),
    FOREIGN KEY (booking_id) REFERENCES fact_booking(booking_id),
    FOREIGN KEY (factivity_id) REFERENCES dim_activity(activity_id),
    FOREIGN KEY (supervisor_id) REFERENCES dim_supervisor(supervisor_id),
    FOREIGN KEY (date_id) REFERENCES dim_date(date_id)
);

CREATE TABLE fact_booking_facility (
    ffacility_id NUMBER,
    booking_id NUMBER,
    supervisor_id NUMBER,
    date_id NUMBER,
    PRIMARY KEY (ffacility_id, booking_id),
    FOREIGN KEY (ffacility_id) REFERENCES dim_facility(facility_id),
    FOREIGN KEY (booking_id) REFERENCES fact_booking(booking_id),
    FOREIGN KEY (supervisor_id) REFERENCES dim_supervisor(supervisor_id),
    FOREIGN KEY (date_id) REFERENCES dim_date(date_id)
);

CREATE TABLE fact_booking_accommodation (
    faccommodation_id NUMBER,
    supervisor_id NUMBER,
    booking_id NUMBER,
    date_id NUMBER,
    PRIMARY KEY (faccommodation_id, booking_id),
    FOREIGN KEY (faccommodation_id) REFERENCES dim_accommodation(accommodation_id),
    FOREIGN KEY (supervisor_id) REFERENCES dim_supervisor(supervisor_id),
    FOREIGN KEY (booking_id) REFERENCES fact_booking(booking_id),
    FOREIGN KEY (date_id) REFERENCES dim_date(date_id)
);

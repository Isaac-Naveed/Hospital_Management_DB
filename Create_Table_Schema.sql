
-- DROP DATABASE IF EXISTS HospitalManagementDB;
CREATE DATABASE HospitalManagementDB;
GO

USE HospitalManagementDB;
GO


-- ---------- Base tables ----------

CREATE TABLE DEPARTMENT (
    Dept_ID    INT IDENTITY(1,1) PRIMARY KEY,
    Dept_Name  VARCHAR(100) NOT NULL UNIQUE,
    [Floor]    INT NOT NULL
);

CREATE TABLE PATIENT (
    Patient_ID INT IDENTITY(1,1) PRIMARY KEY,
    Name       VARCHAR(100) NOT NULL,
    DOB        DATE NOT NULL,
    Gender     VARCHAR(10) NOT NULL CHECK (Gender IN ('Male', 'Female', 'Other')),
    Phone      VARCHAR(25) NOT NULL
);

CREATE TABLE MEDICINE (
    Medicine_ID    INT IDENTITY(1,1) PRIMARY KEY,
    Med_Name       VARCHAR(100) NOT NULL,
    Price          DECIMAL(10,2) NOT NULL CHECK (Price >= 0),
    Stock_Quantity INT NOT NULL CHECK (Stock_Quantity >= 0),
    Expiry_Date    DATE NOT NULL
);

-- ---------- Department / billing ----------

CREATE TABLE WARD (
    Ward_ID   INT IDENTITY(1,1) PRIMARY KEY,
    Dept_ID   INT NOT NULL REFERENCES DEPARTMENT(Dept_ID),
    Ward_Name VARCHAR(100) NOT NULL,
    [Floor]   INT NOT NULL
);

CREATE TABLE DOCTOR (
    Doctor_ID        INT IDENTITY(1,1) PRIMARY KEY,
    Dept_ID          INT NOT NULL REFERENCES DEPARTMENT(Dept_ID),
    Name             VARCHAR(100) NOT NULL,
    Specialization   VARCHAR(100) NOT NULL,
    Consultation_Fee DECIMAL(10,2) NOT NULL CHECK (Consultation_Fee >= 0)
);

CREATE TABLE BILL (
    Bill_ID      INT IDENTITY(1,1) PRIMARY KEY,
    Patient_ID   INT NOT NULL REFERENCES PATIENT(Patient_ID),
    Bill_Date    DATE NOT NULL,
    Is_Paid      BIT NOT NULL DEFAULT 0,
    Total_Amount DECIMAL(12,2) NOT NULL CHECK (Total_Amount >= 0),
    Discount     DECIMAL(10,2) NOT NULL DEFAULT 0 CHECK (Discount >= 0)
);

-- ---------- Ward resources / schedules ----------

CREATE TABLE ROOM (
    Room_ID    INT IDENTITY(1,1) PRIMARY KEY,
    Ward_ID    INT NOT NULL REFERENCES WARD(Ward_ID),
    Room_No    VARCHAR(20) NOT NULL UNIQUE,
    Room_Type  VARCHAR(30) NOT NULL,
    Daily_Rate DECIMAL(10,2) NOT NULL CHECK (Daily_Rate >= 0),
    Capacity   INT NOT NULL CHECK (Capacity >= 1),
    Status     VARCHAR(20) NOT NULL
);

CREATE TABLE NURSE (
    Nurse_ID INT IDENTITY(1,1) PRIMARY KEY,
    Ward_ID  INT NOT NULL REFERENCES WARD(Ward_ID),
    Name     VARCHAR(100) NOT NULL,
    Shift    VARCHAR(20) NOT NULL
);

CREATE TABLE DOCTOR_SCHEDULE (
    Schedule_ID INT IDENTITY(1,1) PRIMARY KEY,
    Doctor_ID   INT NOT NULL REFERENCES DOCTOR(Doctor_ID),
    Day_Of_Week VARCHAR(15) NOT NULL,
    Start_Time  TIME NOT NULL,
    End_Time    TIME NOT NULL,
    CHECK (End_Time > Start_Time)
);

-- ---------- Clinical events ----------

CREATE TABLE ADMISSION (
    Admission_ID       INT IDENTITY(1,1) PRIMARY KEY,
    Patient_ID         INT NOT NULL REFERENCES PATIENT(Patient_ID),
    Doctor_ID          INT NOT NULL REFERENCES DOCTOR(Doctor_ID),
    Room_ID            INT NOT NULL REFERENCES ROOM(Room_ID),
    Bill_ID            INT NULL REFERENCES BILL(Bill_ID),      -- optional
    Admit_Date         DATE NOT NULL,
    Discharge_Date     DATE NULL,
    Daily_Rate_Charged DECIMAL(10,2) NOT NULL CHECK (Daily_Rate_Charged >= 0),
    CHECK (Discharge_Date IS NULL OR Discharge_Date >= Admit_Date)
);

CREATE TABLE SURGERY (
    Surgery_ID   INT IDENTITY(1,1) PRIMARY KEY,
    Patient_ID   INT NOT NULL REFERENCES PATIENT(Patient_ID),
    Doctor_ID    INT NOT NULL REFERENCES DOCTOR(Doctor_ID),
    Room_ID      INT NOT NULL REFERENCES ROOM(Room_ID),
    Bill_ID      INT NOT NULL REFERENCES BILL(Bill_ID),        -- mandatory
    Surgery_Name VARCHAR(100) NOT NULL,
    Surgery_Date DATE NOT NULL,
    Status       VARCHAR(20) NOT NULL,
    Cost         DECIMAL(12,2) NOT NULL CHECK (Cost >= 0)
);

CREATE TABLE APPOINTMENT (
    Appointment_ID INT IDENTITY(1,1) PRIMARY KEY,
    Patient_ID     INT NOT NULL REFERENCES PATIENT(Patient_ID),
    Doctor_ID      INT NOT NULL REFERENCES DOCTOR(Doctor_ID),
    Bill_ID        INT NULL REFERENCES BILL(Bill_ID),          -- optional
    Appt_Date      DATE NOT NULL,
    Appt_Time      TIME NOT NULL,
    Status         VARCHAR(20) NOT NULL,
    Fee_Charged    DECIMAL(10,2) NOT NULL CHECK (Fee_Charged >= 0),
    Diagnosis      VARCHAR(150) NULL
);

-- ---------- Prescriptions / lab tests ----------

CREATE TABLE PRESCRIPTION (
    Prescription_ID INT IDENTITY(1,1) PRIMARY KEY,
    Appointment_ID  INT NOT NULL UNIQUE REFERENCES APPOINTMENT(Appointment_ID),  -- 1 prescription per appointment
    Issue_Date      DATE NOT NULL,
    Notes           VARCHAR(200) NULL
);

CREATE TABLE PRESCRIPTION_MEDICINE (
    Presc_Med_ID    INT IDENTITY(1,1) PRIMARY KEY,
    Prescription_ID INT NOT NULL REFERENCES PRESCRIPTION(Prescription_ID),
    Medicine_ID     INT NOT NULL REFERENCES MEDICINE(Medicine_ID),
    Quantity        INT NOT NULL CHECK (Quantity > 0),
    Dosage          VARCHAR(50) NOT NULL,
    Duration        VARCHAR(30) NOT NULL
);

CREATE TABLE LAB_TEST (
    Test_ID        INT IDENTITY(1,1) PRIMARY KEY,
    Appointment_ID INT NOT NULL REFERENCES APPOINTMENT(Appointment_ID),
    Test_Name      VARCHAR(100) NOT NULL,
    Test_Date      DATE NOT NULL,
    Cost           DECIMAL(10,2) NOT NULL CHECK (Cost >= 0),
    Result         VARCHAR(100) NULL
);
GO

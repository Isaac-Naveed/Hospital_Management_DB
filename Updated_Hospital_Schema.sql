-- ============================================================
--  HOSPITAL MANAGEMENT SYSTEM - 20 TABLE SCHEMA (SQL Server)
--  Tables are created in dependency order (parents first).
--  WARNING: drops and recreates hospital_db.
--  Foreign keys use the default NO ACTION (same effect as RESTRICT).
--  ON UPDATE CASCADE is omitted: IDENTITY keys cannot be updated,
--  and SQL Server rejects multiple cascade paths.
-- ============================================================
CREATE DATABASE hospital_db;
GO
USE hospital_db;
GO

-- ------------------------------------------------------------
-- 1. ADMIN
-- ------------------------------------------------------------
CREATE TABLE ADMIN (
    Admin_ID       INT IDENTITY(1,1) PRIMARY KEY,
    Name           VARCHAR(100) NOT NULL,
    Username       VARCHAR(50)  NOT NULL UNIQUE,
    Password_Hash  VARCHAR(255) NOT NULL,
    Email          VARCHAR(100) NOT NULL UNIQUE
);
GO

-- ------------------------------------------------------------
-- 2. SUPPLIER
-- ------------------------------------------------------------
CREATE TABLE SUPPLIER (
    Supplier_ID    INT IDENTITY(1,1) PRIMARY KEY,
    Name           VARCHAR(100) NOT NULL,
    Phone          VARCHAR(20),
    Email          VARCHAR(100),
    Address        VARCHAR(255)
);
GO

-- ------------------------------------------------------------
-- 3. RECEPTION
-- ------------------------------------------------------------
CREATE TABLE RECEPTION (
    Reception_ID   INT IDENTITY(1,1) PRIMARY KEY,
    Admin_ID       INT NOT NULL,
    Name           VARCHAR(100) NOT NULL,
    Phone          VARCHAR(20),
    Shift          VARCHAR(20),
    CONSTRAINT fk_reception_admin
        FOREIGN KEY (Admin_ID) REFERENCES ADMIN(Admin_ID)
);
GO

-- ------------------------------------------------------------
-- 4. ACCOUNTS
-- ------------------------------------------------------------
CREATE TABLE ACCOUNTS (
    Accounts_ID    INT IDENTITY(1,1) PRIMARY KEY,
    Admin_ID       INT NOT NULL,
    Name           VARCHAR(100) NOT NULL,
    Phone          VARCHAR(20),
    Email          VARCHAR(100),
    CONSTRAINT fk_accounts_admin
        FOREIGN KEY (Admin_ID) REFERENCES ADMIN(Admin_ID)
);
GO

-- ------------------------------------------------------------
-- 5. DEPARTMENT
-- ------------------------------------------------------------
CREATE TABLE DEPARTMENT (
    Dept_ID        INT IDENTITY(1,1) PRIMARY KEY,
    Admin_ID       INT NOT NULL,
    Dept_Name      VARCHAR(100) NOT NULL UNIQUE,
    Location       VARCHAR(100),
    Phone          VARCHAR(20),
    CONSTRAINT fk_department_admin
        FOREIGN KEY (Admin_ID) REFERENCES ADMIN(Admin_ID)
);
GO

-- ------------------------------------------------------------
-- 6. DOCTOR
-- ------------------------------------------------------------
CREATE TABLE DOCTOR (
    Doctor_ID      INT IDENTITY(1,1) PRIMARY KEY,
    Dept_ID        INT NOT NULL,
    Name           VARCHAR(100) NOT NULL,
    Specialization VARCHAR(100),
    Phone          VARCHAR(20),
    Email          VARCHAR(100),
    CONSTRAINT fk_doctor_dept
        FOREIGN KEY (Dept_ID) REFERENCES DEPARTMENT(Dept_ID)
);
GO

-- ------------------------------------------------------------
-- 7. DOCTOR_SCHEDULE
-- ------------------------------------------------------------
CREATE TABLE DOCTOR_SCHEDULE (
    Schedule_ID    INT IDENTITY(1,1) PRIMARY KEY,
    Doctor_ID      INT NOT NULL,
    Day_Of_Week    VARCHAR(10) NOT NULL,
    Start_Time     TIME NOT NULL,
    End_Time       TIME NOT NULL,
    CONSTRAINT chk_schedule_day
        CHECK (Day_Of_Week IN ('Monday','Tuesday','Wednesday','Thursday','Friday','Saturday','Sunday')),
    CONSTRAINT chk_schedule_time CHECK (End_Time > Start_Time),
    CONSTRAINT fk_schedule_doctor
        FOREIGN KEY (Doctor_ID) REFERENCES DOCTOR(Doctor_ID)
        ON DELETE CASCADE
);
GO

-- ------------------------------------------------------------
-- 8. WARD
-- ------------------------------------------------------------
CREATE TABLE WARD (
    Ward_ID        INT IDENTITY(1,1) PRIMARY KEY,
    Dept_ID        INT NOT NULL,
    Ward_Name      VARCHAR(100) NOT NULL,
    Ward_Type      VARCHAR(50),
    CONSTRAINT fk_ward_dept
        FOREIGN KEY (Dept_ID) REFERENCES DEPARTMENT(Dept_ID)
);
GO

-- ------------------------------------------------------------
-- 9. ROOM
-- ------------------------------------------------------------
CREATE TABLE ROOM (
    Room_ID        INT IDENTITY(1,1) PRIMARY KEY,
    Ward_ID        INT NOT NULL,
    Room_No        VARCHAR(20) NOT NULL,
    Room_Type      VARCHAR(50),
    Status         VARCHAR(20) NOT NULL DEFAULT 'Available',
    CONSTRAINT chk_room_status
        CHECK (Status IN ('Available','Occupied','Maintenance')),
    CONSTRAINT uq_room_ward UNIQUE (Ward_ID, Room_No),
    CONSTRAINT fk_room_ward
        FOREIGN KEY (Ward_ID) REFERENCES WARD(Ward_ID)
);
GO

-- ------------------------------------------------------------
-- 10. NURSE
-- ------------------------------------------------------------
CREATE TABLE NURSE (
    Nurse_ID       INT IDENTITY(1,1) PRIMARY KEY,
    Ward_ID        INT NOT NULL,
    Name           VARCHAR(100) NOT NULL,
    Phone          VARCHAR(20),
    Shift          VARCHAR(20),
    CONSTRAINT fk_nurse_ward
        FOREIGN KEY (Ward_ID) REFERENCES WARD(Ward_ID)
);
GO

-- ------------------------------------------------------------
-- 11. EQUIPMENT
-- ------------------------------------------------------------
CREATE TABLE EQUIPMENT (
    Equipment_ID   INT IDENTITY(1,1) PRIMARY KEY,
    Dept_ID        INT NOT NULL,
    Equip_Name     VARCHAR(100) NOT NULL,
    Equip_Type     VARCHAR(50),
    Purchase_Date  DATE,
    Status         VARCHAR(20) NOT NULL DEFAULT 'Working',
    CONSTRAINT chk_equipment_status
        CHECK (Status IN ('Working','Under Repair','Retired')),
    CONSTRAINT fk_equipment_dept
        FOREIGN KEY (Dept_ID) REFERENCES DEPARTMENT(Dept_ID)
);
GO

-- ------------------------------------------------------------
-- 12. PHARMACY
-- ------------------------------------------------------------
CREATE TABLE PHARMACY (
    Pharmacy_ID    INT IDENTITY(1,1) PRIMARY KEY,
    Dept_ID        INT NOT NULL,
    Pharmacy_Name  VARCHAR(100) NOT NULL,
    Location       VARCHAR(100),
    Phone          VARCHAR(20),
    CONSTRAINT fk_pharmacy_dept
        FOREIGN KEY (Dept_ID) REFERENCES DEPARTMENT(Dept_ID)
);
GO

-- ------------------------------------------------------------
-- 13. MEDICINE
-- ------------------------------------------------------------
CREATE TABLE MEDICINE (
    Medicine_ID    INT IDENTITY(1,1) PRIMARY KEY,
    Pharmacy_ID    INT NOT NULL,
    Supplier_ID    INT NOT NULL,
    Med_Name       VARCHAR(100) NOT NULL,
    Price          DECIMAL(10,2) NOT NULL,
    Stock_Qty      INT NOT NULL DEFAULT 0,
    Expiry_Date    DATE,
    CONSTRAINT chk_medicine_price CHECK (Price >= 0),
    CONSTRAINT chk_medicine_stock CHECK (Stock_Qty >= 0),
    CONSTRAINT fk_medicine_pharmacy
        FOREIGN KEY (Pharmacy_ID) REFERENCES PHARMACY(Pharmacy_ID),
    CONSTRAINT fk_medicine_supplier
        FOREIGN KEY (Supplier_ID) REFERENCES SUPPLIER(Supplier_ID)
);
GO

-- ------------------------------------------------------------
-- 14. PATIENT
-- ------------------------------------------------------------
CREATE TABLE PATIENT (
    Patient_ID     INT IDENTITY(1,1) PRIMARY KEY,
    Reception_ID   INT NOT NULL,
    Name           VARCHAR(100) NOT NULL,
    DOB            DATE NOT NULL,
    Gender         VARCHAR(10),
    Phone          VARCHAR(20),
    Address        VARCHAR(255),
    CONSTRAINT chk_patient_gender
        CHECK (Gender IN ('Male','Female','Other')),
    CONSTRAINT fk_patient_reception
        FOREIGN KEY (Reception_ID) REFERENCES RECEPTION(Reception_ID)
);
GO

-- ------------------------------------------------------------
-- 15. APPOINTMENT
-- ------------------------------------------------------------
CREATE TABLE APPOINTMENT (
    Appointment_ID INT IDENTITY(1,1) PRIMARY KEY,
    Patient_ID     INT NOT NULL,
    Doctor_ID      INT NOT NULL,
    Appt_Date      DATE NOT NULL,
    Appt_Time      TIME NOT NULL,
    Status         VARCHAR(20) NOT NULL DEFAULT 'Scheduled',
    Diagnosis      VARCHAR(MAX),
    CONSTRAINT chk_appointment_status
        CHECK (Status IN ('Scheduled','Completed','Cancelled')),
    CONSTRAINT uq_doctor_slot UNIQUE (Doctor_ID, Appt_Date, Appt_Time),
    CONSTRAINT fk_appointment_patient
        FOREIGN KEY (Patient_ID) REFERENCES PATIENT(Patient_ID),
    CONSTRAINT fk_appointment_doctor
        FOREIGN KEY (Doctor_ID) REFERENCES DOCTOR(Doctor_ID)
);
GO

-- ------------------------------------------------------------
-- 16. PRESCRIPTION
-- ------------------------------------------------------------
CREATE TABLE PRESCRIPTION (
    Prescription_ID INT IDENTITY(1,1) PRIMARY KEY,
    Appointment_ID  INT NOT NULL,
    Medicine_ID     INT NOT NULL,
    Dosage          VARCHAR(100) NOT NULL,
    Duration        VARCHAR(50),
    CONSTRAINT fk_prescription_appointment
        FOREIGN KEY (Appointment_ID) REFERENCES APPOINTMENT(Appointment_ID)
        ON DELETE CASCADE,
    CONSTRAINT fk_prescription_medicine
        FOREIGN KEY (Medicine_ID) REFERENCES MEDICINE(Medicine_ID)
);
GO

-- ------------------------------------------------------------
-- 17. LAB_TEST
-- ------------------------------------------------------------
CREATE TABLE LAB_TEST (
    Test_ID        INT IDENTITY(1,1) PRIMARY KEY,
    Appointment_ID INT NOT NULL,
    Test_Name      VARCHAR(100) NOT NULL,
    Test_Date      DATE NOT NULL,
    Cost           DECIMAL(10,2) NOT NULL,
    Result         VARCHAR(MAX),
    CONSTRAINT chk_labtest_cost CHECK (Cost >= 0),
    CONSTRAINT fk_labtest_appointment
        FOREIGN KEY (Appointment_ID) REFERENCES APPOINTMENT(Appointment_ID)
        ON DELETE CASCADE
);
GO

-- ------------------------------------------------------------
-- 18. SURGERY
-- ------------------------------------------------------------
CREATE TABLE SURGERY (
    Surgery_ID     INT IDENTITY(1,1) PRIMARY KEY,
    Patient_ID     INT NOT NULL,
    Doctor_ID      INT NOT NULL,
    Room_ID        INT NOT NULL,
    Surgery_Name   VARCHAR(100) NOT NULL,
    Surgery_Date   DATE NOT NULL,
    Status         VARCHAR(20) NOT NULL DEFAULT 'Scheduled',
    Cost           DECIMAL(10,2) NOT NULL,
    CONSTRAINT chk_surgery_status
        CHECK (Status IN ('Scheduled','Completed','Cancelled')),
    CONSTRAINT chk_surgery_cost CHECK (Cost >= 0),
    CONSTRAINT fk_surgery_patient
        FOREIGN KEY (Patient_ID) REFERENCES PATIENT(Patient_ID),
    CONSTRAINT fk_surgery_doctor
        FOREIGN KEY (Doctor_ID) REFERENCES DOCTOR(Doctor_ID),
    CONSTRAINT fk_surgery_room
        FOREIGN KEY (Room_ID) REFERENCES ROOM(Room_ID)
);
GO

-- ------------------------------------------------------------
-- 19. ADMISSION
-- ------------------------------------------------------------
CREATE TABLE ADMISSION (
    Admission_ID   INT IDENTITY(1,1) PRIMARY KEY,
    Patient_ID     INT NOT NULL,
    Room_ID        INT NOT NULL,
    Admit_Date     DATE NOT NULL,
    Discharge_Date DATE NULL,
    CONSTRAINT chk_admission_dates
        CHECK (Discharge_Date IS NULL OR Discharge_Date >= Admit_Date),
    CONSTRAINT fk_admission_patient
        FOREIGN KEY (Patient_ID) REFERENCES PATIENT(Patient_ID),
    CONSTRAINT fk_admission_room
        FOREIGN KEY (Room_ID) REFERENCES ROOM(Room_ID)
);
GO

-- ------------------------------------------------------------
-- 20. BILL
-- ------------------------------------------------------------
CREATE TABLE BILL (
    Bill_ID        INT IDENTITY(1,1) PRIMARY KEY,
    Patient_ID     INT NOT NULL,
    Accounts_ID    INT NOT NULL,
    Bill_Date      DATE NOT NULL,
    Total_Amount   DECIMAL(10,2) NOT NULL,
    Payment_Status VARCHAR(20) NOT NULL DEFAULT 'Unpaid',
    CONSTRAINT chk_bill_amount CHECK (Total_Amount >= 0),
    CONSTRAINT chk_bill_status
        CHECK (Payment_Status IN ('Unpaid','Paid','Partial')),
    CONSTRAINT fk_bill_patient
        FOREIGN KEY (Patient_ID) REFERENCES PATIENT(Patient_ID),
    CONSTRAINT fk_bill_accounts
        FOREIGN KEY (Accounts_ID) REFERENCES ACCOUNTS(Accounts_ID)
);
GO

-- ============================================================
--  END OF SCHEMA (20 tables)
-- ============================================================

create database hospital
use hospital
//Department
CREATE TABLE Departments (
    dept_id INT PRIMARY KEY AUTO_INCREMENT,
    dept_name VARCHAR(100) NOT NULL
);

INSERT INTO Departments (dept_name) VALUES
('Cardiology'),
('Neurology'),
('Pediatrics'),
('Orthopedics'),
('General Medicine');

//Doctor
CREATE TABLE Doctors (
    doctor_id INT PRIMARY KEY AUTO_INCREMENT,
    doctor_name VARCHAR(100),
    specialization VARCHAR(100),
    dept_id INT,
    phone VARCHAR(15),
    email VARCHAR(100),
    FOREIGN KEY (dept_id) REFERENCES Departments(dept_id)
);
select * from doctors
INSERT INTO Doctors (doctor_name, specialization, dept_id, phone, email) VALUES
('Dr. Siva', 'Cardiologist', 1, '9876543210', 'Siva@hospital.com'),
('Dr. Priya', 'Neurologist', 2, '9876501234', 'priya@hospital.com'),
('Dr. Arun', 'Pediatrician', 3, '9785612301', 'arun@hospital.com'),
('Dr. Sneha', 'Orthopedic Surgeon', 4, '9845123467', 'sneha@hospital.com'),
('Dr. Deepa', 'General Physician', 5, '9956321478', 'deepa@hospital.com');

//patient
CREATE TABLE Patients (
    patient_id INT PRIMARY KEY AUTO_INCREMENT,
    patient_name VARCHAR(100),
    gender VARCHAR(10),
    age INT,
    phone VARCHAR(15),
    address VARCHAR(255)
);

INSERT INTO Patients (patient_name, gender, age, phone, address) VALUES
('Karan', 'Male', 32, '9876543001', 'Chennai'),
('Anjali', 'Female', 26, '9876543002', 'Coimbatore'),
('Abi', 'Male', 40, '9876543003', 'Madurai'),
('Swetha', 'Female', 22, '9876543004', 'Salem'),
('Vikram', 'Male', 35, '9876543005', 'Trichy');

//Schedule
CREATE TABLE Schedules (
    schedule_id INT PRIMARY KEY AUTO_INCREMENT,
    doctor_id INT,
    day_of_week VARCHAR(20),
    start_time TIME,
    end_time TIME,
    FOREIGN KEY (doctor_id) REFERENCES Doctors(doctor_id)
);

INSERT INTO Schedules (doctor_id, day_of_week, start_time, end_time) VALUES
(1, 'Monday', '09:00:00', '13:00:00'),
(1, 'Wednesday', '14:00:00', '18:00:00'),
(2, 'Tuesday', '10:00:00', '15:00:00'),
(3, 'Monday', '09:00:00', '12:00:00'),
(4, 'Friday', '13:00:00', '17:00:00'),
(5, 'Thursday', '09:00:00', '14:00:00');

-- Appointments Table
CREATE TABLE Appointments (
    appointment_id INT PRIMARY KEY AUTO_INCREMENT,
    patient_id INT,
    doctor_id INT,
    appointment_date DATE,
    appointment_time TIME,
    status VARCHAR(20) DEFAULT 'Scheduled',
    FOREIGN KEY (patient_id) REFERENCES Patients(patient_id),
    FOREIGN KEY (doctor_id) REFERENCES Doctors(doctor_id)
);
select * from Appointments
INSERT INTO Appointments (patient_id, doctor_id, appointment_date, appointment_time, status) VALUES
(1, 1, '2026-02-25', '09:30:00', 'Scheduled'),
(2, 2, '2026-02-25', '11:00:00', 'Completed'),
(3, 3, '2026-02-26', '10:00:00', 'Cancelled'),
(4, 4, '2026-02-27', '15:00:00', 'Scheduled'),
(5, 5, '2026-02-28', '09:15:00', 'Scheduled');


-- Rooms Table
CREATE TABLE Rooms (
    room_id INT PRIMARY KEY AUTO_INCREMENT,
    room_number VARCHAR(10),
    room_type VARCHAR(50),
    status VARCHAR(20) DEFAULT 'Available',
    charges_per_day DECIMAL(10,2)
);
select * from rooms
INSERT INTO Rooms (room_number, room_type, status, charges_per_day) VALUES
('101', 'General Ward', 'Available', 1500.00),
('102', 'Private', 'Occupied', 3000.00),
('103', 'ICU', 'Available', 5000.00),
('104', 'Semi-Private', 'Occupied', 2500.00),
('105', 'General Ward', 'Available', 1500.00);


--Admissions Table
CREATE TABLE Admissions (
    admission_id INT PRIMARY KEY AUTO_INCREMENT,
    patient_id INT,
    room_id INT,
    admit_date DATE,
    discharge_date DATE,
    FOREIGN KEY (patient_id) REFERENCES Patients(patient_id),
    FOREIGN KEY (room_id) REFERENCES Rooms(room_id)
);

TRUNCATE TABLE Admissions;

INSERT INTO Admissions (patient_id, room_id, admit_date, discharge_date) VALUES
(1, 2, '2026-02-20', '2026-02-23'),
(3, 4, '2026-02-18', '2026-02-22'),
(5, 3, '2026-02-21', NULL);

select * from admissions



--Medicines Table
CREATE TABLE Medicines (
    medicine_id INT PRIMARY KEY AUTO_INCREMENT,
    medicine_name VARCHAR(100),
    price DECIMAL(10,2),
    stock INT
);

INSERT INTO Medicines (medicine_name, price, stock) VALUES
('Paracetamol', 20.00, 200),
('Amoxicillin', 50.00, 150),
('Ibuprofen', 30.00, 100),
('Cetrizine', 10.00, 300),
('Azithromycin', 60.00, 120);


--Prescriptions Table
CREATE TABLE Prescriptions (
    prescription_id INT PRIMARY KEY AUTO_INCREMENT,
    appointment_id INT,
    medicine_id INT,
    quantity INT,
    instructions VARCHAR(255),
    FOREIGN KEY (appointment_id) REFERENCES Appointments(appointment_id),
    FOREIGN KEY (medicine_id) REFERENCES Medicines(medicine_id)
);
select * from Prescriptions
INSERT INTO Prescriptions (appointment_id, medicine_id, quantity, instructions) VALUES
(1, 1, 10, 'Take one tablet twice daily after meals'),
(2, 2, 5, 'Take one capsule morning and evening'),
(4, 3, 7, 'Take one tablet after lunch'),
(5, 5, 3, 'Take one tablet daily before breakfast');


//Billing Table
CREATE TABLE Billing (
    bill_id INT PRIMARY KEY AUTO_INCREMENT,
    patient_id INT,
    admission_id INT,
    total_amount DECIMAL(10,2),
    payment_status VARCHAR(20) DEFAULT 'Pending',
    payment_date DATE,
    FOREIGN KEY (patient_id) REFERENCES Patients(patient_id),
    FOREIGN KEY (admission_id) REFERENCES Admissions(admission_id)
);

INSERT INTO Billing (patient_id, admission_id, total_amount, payment_status, payment_date) VALUES
(1, 1, 6500.00, 'Paid', '2026-02-23'),
(3, 2, 8200.00, 'Paid', '2026-02-22'),
(5, 3, 12000.00, 'Pending', NULL);

select * from Billing

SELECT * FROM Doctors;//show all Doctors
SELECT patient_name, address FROM Patients; //Show all patients name and address
Select * from Rooms where status = 'Available';//Show all rooms which are available
 //Show patients above 30 years
 Select patient_name, age from Patients where age > 30;
 
 Select doctor_name From Doctors Where dept_id IN (1, 2, 3); // Show doctors in selected departments

Select * From Medicines Where price < 50; //Display all medicines with price less than 50
Select * From Billing Where payment_status = 'Pending';// Display all pending bills
Select distinct room_type from Rooms; //Show unique room types
//Count total available rooms
Select Count(*) as available_rooms from Rooms Where status = 'Available';
Select * From Doctors Where doctor_name Like 'Dr. S%';//Find doctors whose name starts with ‘Dr. S’

//Total and average room charges by room type
Select room_type, Count(*) as total_rooms, avg(charges_per_day) as avg_charge
from Rooms
group by room_type;

//Show room types having average charge above 2000
Select room_type, avg(charges_per_day) as avg_charge
from Rooms
group by room_type
having avg(charges_per_day) > 2000

//List all patients ordered by age
Select patient_name, age, address
From Patients
order by age desc;
order by avg_charge desc;

//Show admitted patients with room details
select p.patient_name, r.room_number, r.room_type, a.admit_date, a.discharge_date
from Admissions a
join Patients p on a.patient_id = p.patient_id
join Rooms r on a.room_id = r.room_id;



//Find patients who have unpaid bills
Select patient_name
from Patients
where patient_id in (
    select patient_id from Billing where payment_status = 'Pending'
);



CREATE TABLE Patients (
    PatientID INT PRIMARY KEY,
    PatientName VARCHAR(50),
    Age INT,
    Disease VARCHAR(50),
    BillAmount INT,
    Status VARCHAR(20),
    DischargeDate DATE
);
INSERT INTO Patients (PatientID, PatientName, Age, Disease, BillAmount, Status, DischargeDate) VALUES
(201, 'Arun', 25, 'Fever', 5000, 'Paid', '2026-12-10'),
(202, 'Priya', 45, 'Diabetes', 25000, 'Pending', NULL),
(203, 'Karthik', 60, 'Heart Disease', 85000, 'Pending', NULL),
(204, 'Divya', 32, 'Fever', 4500, 'Paid', '2026-12-12'),
(205, 'Ravi', 55, 'Diabetes', 35000, 'Paid', '2026-12-14'),
(206, 'Meena', 28, 'Asthma', 12000, 'Pending', NULL),
(207, 'Suresh', 65, 'Heart Disease', 95000, 'Paid', '2026-12-15'),
(208, 'Kavya', 19, 'Fever', 3000, 'Pending', NULL),
(209, 'Rajesh', 48, 'Asthma', 18000, 'Paid', '2026-12-16'),
(210, 'Anitha', 38, 'Diabetes', 28000, 'Pending', NULL);
select * from Patients where age between 25 and 60 
and Disease = "Asthma" or Disease = "Diabetes"
and Status = "Pending" and DischargeDate = null;
select * from Patients order by BillAmount desc limit 3;
SELECT 
    SUM(BillAmount) AS TotalPendingBill,
    AVG(BillAmount) AS AveragePendingBill,
    MAX(BillAmount) AS HighestPendingBill,
    COUNT(*) AS PendingUndischargedPatients
FROM Patients
WHERE Status = 'Pending' 
  AND DischargeDate IS NULL;
select * from patients 
where disease not in ('fever', 'asthma') 
  and patientname like '_a%' 
order by age desc;
select patientid,patientname,age,billamount as originalbill,billamount * 0.85 as discountedbill
from patients where age >= 60 and status = 'Pending' and dischargedate is null;

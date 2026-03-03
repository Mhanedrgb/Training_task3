--i assumed that address = city
select *
from Doctor


select *
from Patient
order by Age 


select *
from Patient
order by URNumber
offset 4 rows
fetch next 10 rows only


select top 5 *
from Doctor


select distinct PAddress
from Patient

select *
from Patient
where Age = 25


select *
from Patient
where Email is null


select *  
from Doctor
where YearsOfExperience > 5 and Speciality = 'Cardiology'

select *
from Doctor
where Speciality in ('Dermatology', 'Oncology')

select *
from Patient
where Age between 18 and 30

select *
from Doctor
where DName like 'DR.%'

select DName as DoctorName, Email as DoctorEmail
from Doctor

select P.PName, PDD.DoctorId, PDD.DrugTradeName, PDD.DrugStrength, PDD.DDate, PDD.Quantity
from Patient_Doctor_Drug PDD inner join Patient P
on PDD.PatientURNumber = P.URNumber


select PAddress, count(*) as PCount
from Patient
group by PAddress


select PAddress, count(*) as PCount
from Patient
group by PAddress
having count(*) > 3

select *
from Patient P
where exists(
	select 1
	from Patient_Doctor_Drug PDD
	where PDD.PatientURNumber = P.URNumber
)


select DName as Name , Email, 'Doctor' as PersonType
from Doctor

union

select PName as Name, Email, 'Patient' as PersonType
from Patient

insert into Doctor
values(1, 'Mohamed', 'mohamed123@gmail.com', '0102231234', 'Oncology', 12)

insert into Patient
values
(1, 'Mohamed', 'Cairo', 21, 'mohamed12s@gmail.com', '01025671234',null, 1), 
(2, 'Mohaned', 'Alex', 30, 'mohanedsdf@gmail.com', '010243561234',null, 1),
(3, 'Nabil', 'Aswan', 45,'nabilk@gmail.com', '0102567234','213', 1),
(4, 'Khaled', 'Sohag', 60, 'khaled32dw@gmail.com', '0102342234','324', 1)


update Doctor
set phone = '012243342'
where Id = 1

update P
set P.PAddress = 'cairo'
from Patient P inner join Patient_Doctor_Drug PDD
on P.URNumber = PDD.PatientURNumber
inner join Doctor D
on PDD.DoctorId = D.Id
where D.DName = 'Mohamed'

delete from Patient
where URNumber = 1


begin try 
	begin transaction;

	insert into Doctor
	values(2, 'Karim', 'karimwer@gmail.com', '0105545345555', 'Neurology', 10);

	insert into Patient
	values(5, 'waled', 'cairo', 33, 'khaled32dw@gmail.com', '0102334534','325', 1);

	commit transaction;
end try
begin catch
	rollback transaction;
	print 'Transaction Failed';
end catch;
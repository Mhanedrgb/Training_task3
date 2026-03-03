create database BarwonHealthDB
use BarwonHealthDB

create table Doctor(
Id int primary key,
DName varchar(20) not null, 
Email varchar(50),
Phone varchar(20) not null,
Speciality varchar(40) not null,
YearsOfExperience int not null
)

create table Patient(
URNumber int primary key,
PName varchar(20) not null, 
PAddress varchar(50) not null,
Age int not null,
Email varchar(50),
Phone varchar(20) not null,
MedicareCardNumber varchar(40),
DoctorId int not null References Doctor(Id)
)

create table PharmaceuticalCompany(
Id int primary key,
CName varchar(20) not null,
CAddress varchar(50) not null,
Phone varchar(20) not null
)

create table Drug(
TradeName varchar(30) not null,
DrugStrength varchar(20) not null,
CId int not null references PharmaceuticalCompany(Id) on delete cascade,
primary key(TradeName, DrugStrength, CId)
)

create table Patient_Doctor_Drug(
PatientURNumber int not null references Patient(URNumber),
DoctorId int not null references Doctor(Id),
DrugTradeName varchar(30) not null,
DrugStrength varchar(20) not null,
CId int not null,
DDate date not null, 
Quantity int not null, 
foreign key(DrugTradeName, DrugStrength, CId) references Drug(TradeName, DrugStrength, CId),
primary key(PatientURNumber, DoctorId, DrugTradeName, DrugStrength, CId, DDate)
)

use collegedb;
show tables;
select * from stu where Age=18 and Dept="CSE";
select * from stu where Dept="IT" or Dept="ECE";
select * from stu where Marks!=92;
select Name from stu where Name like "%i" ;
select * from stu where Dept in ("IT","CSE");
select Name,Marks,
	case
		when Marks>=40 then 'PASS'
		when Marks<40 then 'FAIL'
	end as Grade
from stu;



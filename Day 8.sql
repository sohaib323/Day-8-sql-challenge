Day 8 (11/11): String Functions


### Practice Questions:

1. Convert all patient names to uppercase.
2. Find the length of each staff member's name.
3. Concatenate staff_id and staff_name with a hyphen separator.

### Daily Challenge:

**Question:** Create a patient summary that shows patient_id, full name in uppercase, service in lowercase,
age category (if age >= 65 then 'Senior', if age >= 18 then 'Adult', else 'Minor'), 
and name length.
Only show patients whose name length is greater than 10 characters.


select upper(name) from patients;

select length(staff_name)  from staff;

select concat(staff_id,'-',staff_name) from staff;


### Daily Challenge:

**Question:** Create a patient summary that shows patient_id, full name in uppercase, service in lowercase,
age category (if age >= 65 then 'Senior', if age >= 18 then 'Adult', else 'Minor'), 
and name length.
Only show patients whose name length is greater than 10 characters.



select 
 patient_id,
 upper(name)as name,
 lower(service) as service,
 length(name) as len_name,
 case 
   when age >= 65 then 'Senior'
   when age >= 18 then 'Adult'
   else 'Minor'
end as age_category
from patients
where length(name)>10;
















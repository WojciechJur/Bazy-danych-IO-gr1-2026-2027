#zad1

select avg(pensja) as srednia_pensja from EMPLOYEE;

select JOB_POSITION_ID, 
avg(pensja) as srednia_pensja, 
count(*) as liczba_pracownikow
from EMPLOYEE
GROUP BY JOB_POSITION_ID;

select DEPARTMENT_ID,
avg(YEAR(curdate()) - YEAR(BIRTH_DATE)) as sredni_wiek
from EMPLOYEE
group by DEPARTMENT_ID;

#zad2

select DEPARTMENT_ID,
sum(pensja) as laczna_pensja
from EMPLOYEE
group by DEPARTMENT_ID
ORDER BY laczna_pensja DESC;

SELECT JOB_POSITION_ID,
AVG(pensja) AS srednia_pensja
from EMPLOYEE
GROUP BY JOB_POSITION_ID
having count(*) >= 3 and avg(pensja) > 3000;

SELECT DEPARTMENT_ID,
count(distinct pensja) as liczba_roznych_pensji
from EMPLOYEE
group by DEPARTMENT_ID
having count(*) > 4
order by liczba_roznych_pensji asc;

#zad3

create table DEPARTMENT as select * from company_2025.DEPARTMENT;
create table JOB_POSITION as select * from company_2025.JOB_POSITION;

select d.DEPARTMENT_NAME,
count(e.EMPLOYEE_NAME) as liczba_pracownikow from DEPARTMENT d
LEFT JOIN EMPLOYEE e ON d.department_id = e.DEPARTMENT_ID
group by d.DEPARTMENT_ID, d.DEPARTMENT_NAME;

select d.DEPARTMENT_NAME,
group_concat(concat(e.FIRST_NAME, '', e.LAST_NAME) separator ', ') as pracownicy
from DEPARTMENT d left join EMPLOYEE e on d.DEPARTMENT_ID = e.DEPARTMENT_ID
group by d.DEPARTMENT_ID, d.DEPARTMENT_NAME;

#zad4

select e.LAST_NAME, jp.JOB_POSITION_NAME
from EMPLOYEE e
natural join JOB_POSITION jp
WHERE e.BIRTH_DATE between '1990-01-01' and '1999-12-31';

select e.FIRST_NAME,
e.LAST_NAME
from EMPLOYEE e join JOB_POSITION jp on e.JOB_POSITION_ID = jp.JOB_POSITION_ID
where jp.JOB_POSITION_NAME = 'Magazynier'
ORDER BY e.BIRTH_DATE DESC
LIMIT 5;

select concat(c1.SHORT_NAME, ' - ', s2.SHORT_NAME) as para_klientow
from CLIENT c1
JOIN CLIENT c2 on c2.CLIENT_ID = c1.CLIENT_ID = 5;

#zad5

select 
jp.JOB_POSITION_NAME,
avg(e.pensja) as srednie_zarobki
from EMPLOYEE e
JOIN JOB_POSITION jp ON e.JOB_POSITION_ID = jp.JOB_POSITION_ID
left join DEPARTMENT d ON e.DEPARTMENT_ID = D>DEPARTMENT_ID
where d.DEPARTMENT_NAME not in ('IT','HR') or d.DEPARTMENT_NAME is NULL
group by jp.JOB_POSITION_ID, jp.JOB_POSITION_NAME
HAVING count(*) > 3;

select distinct jp.JOB_POSITION_NAME as stanowisko,
FIRST_VALUE(e.FIRST_NAME) OVER (
PARTITION by e.JOB_POSITION_ID order by e.birth_DATE desc
) as imie_najmlodszego,
FIRST_VALUE(e.LAST_NAME) over (
PARTITION BY e.JOB_POSITION_ID ORDER BY e.BIRTH_DATE desc
) as nazwisko_najmlodszego,
MAX(e.BIRTH_DATE) over (PARTITION BY e.JOB_POSITION_ID) AS data_urodzenia_najmlodszego,
MIN(e.BIRTH_DATE) over (PARTITION BY e.JOB_POSITION_ID) AS data_urodzenia_najmlodszego,
d.DEpartment_NAME as department
from EMPLOYEE e
join JOB_POSITION jp on e.JOB_POSITION_ID = jp.JOB_POSITION_ID
left join DEPARTMENT d ON e.DEPARTMENT_ID = d.DEPARTMENT_ID;

select jp.JOB_POSITION_NAME as stanowisko,

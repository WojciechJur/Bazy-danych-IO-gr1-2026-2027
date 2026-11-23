create table `CLIENT` as select * from company_2025.CLIENT;
create table `ORDER` as select * from company_2025.`ORDER`;
create table EMPLOYEE as select * from company_2025.EMPLOYEE;

select * from `ORDER`;

select * from `ORDER` where order_status = 5;

select ORDER_ID, ORDER_STATUS
from `ORDER`
where CLIENT_ID in (1, 3 ,5);

SELECT * from EMPLOYEE
where pensja between 5000 and 7000;

SELECT * from `CLIENT` where SHORT_NAME LIKE '%eco%' and IS_COMPANY = 1;

SELECT * from `ORDER` where month(ORDER_DATE) in (6, 7);

select * from CLIENT where TAX_IDENTIFIER is not null and TAX_IDENTIFIER <> ''
order by SHORT_NAME ASC;

select distinct first_name from EMPLOYEE;

select concat(FIRST_NAME, '_', LAST_NAME) as pracownik from EMPLOYEE where LAST_NAME LIKE 'ko%';

select LAST_NAME, pensja from EMPLOYEE where year(DATE_OF_EMPLOYMENT) between 2010 and 2014;

select FIRST_NAME, LAST_NAME, pensja,
pensja * 0.75 as pensja_netto,
pensja * 0.25 as kwota_podatku
from EMPLOYEE;

select * from CLIENT
where TAX_IDENTIFIER is null or TAX_IDENTIFIER = '';

select SHORT_NAME
from CLIENT
where SHORT_NAME LIKE 'K%' or short_name like '%ski'
order by SHORT_NAME desc;
 
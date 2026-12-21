#ZAD1
select c.full_name, ca.street, char_length(ca.street) as dlugosc_ulicy, left(ca.street, 5) as pierwsze_5_liter
from CLIENT c left join CLIENT_ADDRESS ca on c.client_id = ca.CLIENT_ID;

SELECt distinct c.SHORT_NAME, ak.ADRESS_TYPE_NAME
from CLIENT c left join CLIENT_ADDRESS ca ON c.CLIENT_ID + ca.CLIENT_ID
LEFT join ADDRESS_TYPE ak ON ca.ADDRESS_TYPE_ID = ak.ADDRESS_TYPE_ID;

select p.PRODUCT_NAME, cat.CATEGORY_NAME, substr(p.PRODUCT_NAME, 1, 3) AS pierwsze_3_znaki
from PRODUCT p left join CATEGORY cat on p.CATEGORY_ID = cat.CATEGORY_ID;

select distinct p.PRODUCT_NAME, p.DESCRIPTION from PRODUCT p join ORDER_POSITION op on p.PRODUCT_ID = op.PRODUCT_ID;

#zad2
select c.SHORT_NAME as nazwa_klienta,
o.ORDER_ID as numer_zamowienia,
o.order_date as data_zamowienia,
DATEDIFF(curdate(), o.ORDER_DATE) as dni_do_zamowienia
from `ORDER` o join CLIENT c on o.CLIENT_ID = c.CLIENT_ID;

select o.ORDER_ID, o.ORDER_DATE, date_add(o.ORDER_DATE, interval 14 DAY) as termin_platnosci
from `ORDER` o join ORDER_STATUS os ON o.ORDER_STATUS = os.ORDER_STATUS_ID
where os.STATUS_NAME NOT in (`Zwrocone`, `Zamknięte`);

select e.FIRST_NAME, e.LAST_NAEM, e.DATE_OF_EMPLOYMENT,
dayname(e.DATE_OF_EmPLOYMENT) as dzien_tygodnia,
d.DEPARTAMENT_NAME from EMPLOYEE e left join DEPARTMENT d on e.DEPARTMENT_ID = d.DEPARTMENT_ID;

SELECT c.CLIENT_ID, c.SHORT_NAME, datediff(MAX90.ORDER_DATE), MIN(o.ORDER_DATE) as roznica_dni
from client c left join `ORDER` o on c.CLIENT_ID = o.CLIENT_ID
group by c.CLIENT_ID, c.SHORT_NAME;

SELECT 
CONCAT( CITY,', ', GROUP_CONCAT(DISTINCT LEFT(POSTAL_CODE, 2)
ORDER BY LEFT(POSTAL_CODE, 2) SEPARATOR ', ')) AS miasto_i_prefiksy
FROM CLIENT_ADDRESS
GROUP BY CITY;

SELECT 
CONCAT(e.LAST_NAME, ' ', e.FIRST_NAME) AS pracownik,
d.DEPARTMENT_NAME AS dzial,
DATEDIFF(CURDATE(), e.DATE_OF_EMPLOYMENT) AS dni_od_zatrudnienia
FROM EMPLOYEE e
LEFT JOIN DEPARTMENT d ON e.DEPARTMENT_ID = d.DEPARTMENT_ID;

SELECT 
CONCAT(c.FULL_NAME, ' - ', c.SHORT_NAME) AS klient,
GROUP_CONCAT(
RIGHT(LPAD(o.ORDER_ID, 3, '0'), 3)
ORDER BY o.ORDER_ID
SEPARATOR ', '
) AS ostatnie_cyfry_zamowien
FROM CLIENT c
LEFT JOIN `ORDER` o ON c.CLIENT_ID = o.CLIENT_ID
GROUP BY c.CLIENT_ID, c.FULL_NAME, c.SHORT_NAME;

SELECT 
e.FIRST_NAME,
e.LAST_NAME,
CONCAT(
LOWER(LEFT(e.FIRST_NAME, 3)),
UPPER(RIGHT(e.LAST_NAME, 4)),
CHAR_LENGTH(e.FIRST_NAME) + CHAR_LENGTH(IFNULL(e.STREET, ''))
) AS haslo
FROM EMPLOYEE e;
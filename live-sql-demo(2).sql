select e.first_name,e.last_name,d.DEPARTMENT_NAME
from hr.EMPLOYEES e 
inner join hr.DEPARTMENTS d
on e.DEPARTMENT_ID = e.DEPARTMENT_ID


-- inner joini farklı bir tabloda tekrar görelim
select hr.EMPLOYEES.first_name,hr.EMPLOYEES.last_name,hr.DEPARTMENTS.department_name
from hr.EMPLOYEES e 
inner join hr.DEPARTMENTS d
on e.DEPARTMENT_ID=d.DEPARTMENT_ID


-- departmanı olmayan çalışanları listeleyen sorguyu yazalım 
select e.first_name,e.last_name,d.department_name
from hr.EMPLOYEES e 
left join hr.DEPARTMENTS d
on e.DEPARTMENT_ID =d.DEPARTMENT_ID


-- tüm departmanları listelemek için çalışan yoksa boş kalacak şekilde sorguyu yazalım
select e.first_name,e.last_name,d.department_name
from hr.EMPLOYEES e 
right join hr.DEPARTMENTS d
on e.DEPARTMENT_ID =d.DEPARTMENT_ID


-- hem boş departmanları hem de departman olmayan çalışanları gçsteren sorguyu yazalım
select e.first_name,e.last_name,d.department_name
from hr.EMPLOYEES e 
full OUTER join hr.DEPARTMENTS d
on e.DEPARTMENT_ID =d.DEPARTMENT_ID



-- Hangi çalışan, hangi departmanda, hangi şehirde ve hangi ülkede çalışıyor sorgusu
select e.first_name,e.last_name,d.department_name,l.city,c.country_name
from hr.EMPLOYEES e
inner join hr.DEPARTMENTS d on e.DEPARTMENT_ID =d.DEPARTMENT_ID
inner join hr.LOCATIONS l on d.LOCATION_ID =l.LOCATION_ID
inner join hr.COUNTRIES c on l.COUNTRY_ID =c.COUNTRY_ID


-- ıt olmayanların yanına null yazma sorgusu 
select e.first_name,d.department_name
from hr.EMPLOYEES e
left join hr.DEPARTMENTS d
on e.DEPARTMENT_ID=d.DEPARTMENT_ID
where d.DEPARTMENT_NAME='IT'


-- tüm çalışanların isimlerini,maaşlarını ve departman isimlerini listeleyen sorguyu yazın ve departmanı olmayan çalışanlarda görünsün
select e.first_name,e.LAST_NAME,e.salary,d.department_name
from hr.EMPLOYEES e
left join hr.DEPARTMENTS d
on e.DEPARTMENT_ID=d.DEPARTMENT_ID


-- hangi departmanlarda hiç çalışan yoktur. Bu departmanları listeleyen sorguyu yazalım
select d.department_name
from hr.DEPARTMENTS d
left join hr.EMPLOYEES e
on d.DEPARTMENT_ID=e.DEPARTMENT_ID
where e.EMPLOYEE_ID is NULL 

-- her çalışanın ismini yöneticini ve departman ismini gösterin
select e.first_name as EMPLOYEE_name
    m.first_name as manager_name
    d.department_name
from hr.EMPLOYEE e
left join hr.EMPLOYEE m on e.manager_id = m.EMPLOYEE_ID
left join hr.DEPARTMENTS d on e.DEPARTMENT_ID = d.DEPARTMENT_ID

-- ingilterede olan personellerin isimlerini ve şehirlerini listeleyelim
SELECT e.first_name,e.last_name,l.city
FROM hr.employees e
INNER JOIN hr.departments d ON e.department_id = d.department_id
INNER JOIN hr.locations l ON d.location_id = l.location_id
INNER JOIN hr.countries c ON l.country_id = c.country_id
WHERE c.country_name = 'United Kingdom';

-- maaşı 1000 tl den fazla olan çalışanların isimlerini maaşlarını ve iş ünvanların gösteren sorguyu yazalım
SELECT e.first_name,e.last_name,e.salary,j.job_title
FROM hr.employees e
INNER JOIN hr.jobs j ON e.job_id = j.job_id
WHERE e.salary > 1000;

-- en yüksek maaşlı çalışan
SELECT first_name, last_name, salary
FROM hr.employees
WHERE salary = (SELECT MAX(salary) FROM hr.employees);


-- ortalama maaşın üstündeki çalışanları bulan sorgu
SELECT first_name,last_name,salary
FROM hr.employees
WHERE salary > (SELECT AVG(salary) FROM hr.employees);



-- ıt ve finans departmanlarındaki çalışanları listeleyen sorgu 
SELECT e.first_name,e.last_name,d.department_name
FROM hr.employees e
INNER JOIN hr.departments d ON e.department_id = d.department_id
WHERE d.department_name IN ('IT', 'Finance');



-- her departmanda en düşük maaşlı çalışan sorgusu
select first_name,last name,salary, DEPARTMENT_ID
from hr.EMPLOYEES
where (salary,department_ıd) IN(
    select min(salary),department_ıd
    from hr.EMPLOYEES
    group by department_ıd
)

-- ortalama maaşı genel ortalamanın üstünde olan departmanlar
select department_id,Avg(salary) as dept_avg_salary
from hr.EMPLOYEES
group by DEPARTMENT_ID
HAVING avg(salary)>(
    select avg(salary)
    from hr.EMPLOYEES
)


-- en az maaş alan çalışanların bilgilerinin sıralandığı aorgu
select first_name,last_name,salary
from hr.EMPLOYEES
where salary(
    SELECT min (salary)
    from hr.employees
)


-- ıt ve sales departmanlarındaki çalışan personelleri listeleyelim
select first_name,last_name,department_id
from hr.EMPLOYEES
where DEPARTMENT_ID in(
    select department_ıd
    from hr.DEPARTMENTS
    where department_name in ('IT','Sales')
)


-- -- kendi departmanının ortalama maaşından fazla kazanan çalışanları listeleyin
select el.first_name,el.last_name,el.department_id
from hr.EMPLOYEES el
where el.salary >(
    select avg(e2.salary)
    from hr.EMPLOYEES e2
    where e.DEPARTMENT_ID= el.DEPARTMENT_ID
)


-- HER DEPARTMANDA EN DÜŞÜK MAAŞLI ÇALIŞANLARI BULALIM
select first_name,last_name,salary,department_id
from hr.EMPLOYEES
where(salary,DEPARTMENT_ID) in (
    select min(salary),DEPARTMENT_ID
    from hr.EMPLOYEES
    group by DEPARTMENT_ID
)


-- 2.gün

select * from hr.employees

select first_name,last_name from hr.employees

-- tüm iş pozisyonlarını listeleyen sorguyu yazalım 
select * from hr.JOBS
select job_title from hr.jobs

-- belirli bir departmandaki çalışanlar 
select * from hr.EMPLOYEES
where DEPARTMENT_ID=10


-- maaşı 5000 den büyük olan çalışanları getiren sorguyu yazalım 
select first_name,last_name,salary
from hr.EMPLOYEES
where salary>5000


-- belirli bir tarihten sonra işe başlayanları getiren sorgu
select first_name,last_name,hire_date
from hr.EMPLOYEES
where HIRE_DATE >'2000-11-17'



-- karşılaştırma operatörleri
-- eşitlik
select * from hr.EMPLOYEES
where JOB_ID='IT_PROG'

-- eşitsizlik
select *
from hr.EMPLOYEES
where DEPARTMENT_ID !=10


-- aralık belirtme
select *
from hr.EMPLOYEES
where salary between 500 and 1000 


-- liste içinde arama
select *
from hr.EMPLOYEES
where DEPARTMENT_ID
in(10,20,30)


select *
from hr.employees
where last_name
like'%K'

select *
from hr.EMPLOYEES
where COMMISSION_PCT
is NULL


-- mantıksal operatörler
-- and operatörü
select *
from hr.EMPLOYEES
where DEPARTMENT_ID=90
and 
salary > 5000


-- or operatörü 
select *
from hr.EMPLOYEES
where DEPARTMENT_ID=10
or
DEPARTMENT_ID=20 


-- not oparetörü
select * 
from hr.EMPLOYEES
where not DEPARTMENT_ID=10

order by

-- maaşa göre artan sıralama
select first_name,last_name,salary
from hr.EMPLOYEES
order by salary asc


-- maaşa göre azalan sıralama
select first_name,last_name,salary
from hr.EMPLOYEES
order by salary desc 

-- çoklu sıralama
SELECT first_name,last_name,department_id,salary 
from hr.EMPLOYEES
order by DEPARTMENT_ID ASC,salary desc

-- benzersiz departman ıd lerini getir 
select distinct department_id from hr.EMPLOYEES


-- maaşı 800 den büyük çalışanları maaş sırasına göre listeleyin 
select first_name,last_name,salary
from hr.EMPLOYEES
WHERE salary>8000
order by salary desc

-- soyadı a ile başlayan çalışanları bulan sorgu
select *
from hr.EMPLOYEES
where LAST_NAME
like 'A%'


-- ıt departmanındaki çalışanları listeletin(job_ıd 'ıt' ile bailayanlar)
select *
from hr.EMPLOYEES
where JOB_ID
LIKE '%IT'


-- 2006 yılından itibaren işe başlayanları bulun
select first_name,last_name,hire_date
from hr.EMPLOYEES
where EXTRACT(year from HIRE_DATE) = 2015


-- maaşı 500 ile 1000 arasında olan çalışanları listeleyin 
select firs_name,last_name,salary
from hr.EMPLOYEES
where salary between 5000 and 10000
order by salary

-- komisyon almayan çalışanları listeleyin
select first_name,last_name,comission_pct
from hr.EMPLOYEES
where COMMISSION_PCT is not NULL
order by COMMISSION_PCT DESC


-- departman ıd si 10 20 30 olanları getirin
select first_name,last_name,Comission_pct
FROM hr.EMPLOYEES
where DEPARTMENT_ID=10 or department_id =20 or department_id= 30
order by DEPARTMENT_ID

select first_name,last_name,comission_pct
from hr.EMPLOYEES
where deparmant_id in(10,20,30)
order by DEPARTMENT_ID



-- ismi 'A' harfi ile başlayan ve maaşı 7000 den büyük çalışanları bulun
select first_name,last_name,salary
from hr.EMPLOYEES
WHERE FIRST_NAME like 'A%'
and 
salary > 7000
order by salary desc


-- iş pozisyonu 'clerk' ile biten veya maaşı 15000 den büyük olan çalışanları bulan sorguyu yazı 
select first_name,last_name,job_id,salary
from hr.EMPLOYEES
where JOB_ID like '%CLERK'
or
salary > 15000
order by salary desc 




-- telefon numarası olmayan veya telefon numarası '515' ile başlamyan çalışanları bulun
select first_name,last_name,phone_number
from hr.EMPLOYEES
where PHONE_NUMBER is null
or
PHONE_NUMBER NOT like '515%'
order by phone_number


-- STRİNG FONKSİYONLARI

-- Büyük/Küçük harf dönüşümü
select upper(first_name),lower(last_name)
from hr.EMPLOYEES


-- string birleştirme
select first_name || ' ' || last_name as full_name
from hr.EMPLOYEES


-- concat fonksiyonu
select concat(first_name,last_name) as full_name
from hr.EMPLOYEES


-- string uzunluğu
select first_name,lenght(first_name) as name_lenght
from hr.EMPLOYEES

-- alt string
select first_name,substr(first_name,1,3) as short_name
from hr.EMPLOYEES


-- string değiştirme
select first_name,replace(first_name,'e','*') as modified_name
from hr.EMPLOYEES




-- sayısal fonksiyonlar 

-- yuvarlama
select salary,round(salary/12,3) as monthly_salary
from hr.EMPLOYEES

-- yukarı aşağı yuvarlama 
select salary,ceil(salary/12) as monthly_ceil,
floor(salary/12) as monthly_floor
from hr.EMPLOYEES


-- mutlak değer
select abs(-100) from dual

-- mod alma
select mod(salary,1000) from hr.EMPLOYEES

-- üs alma
select power(2,3) from dual


-- Tarih fonksiyonları
select sysdate from dual 

-- tarih farkı(gün olarak)
select first_name,hire_date,sysdate-hire_date as Days_worked
from hr.EMPLOYEES

-- tarih ekleme/çıkarma
select first_name,hire_date +30
from hr.EMPLOYEES

-- tarih parçalama
select hire_date,
    EXTRACT(year from hire_date) as hire_year,
    EXTRACT(month from hire_date) as hire_month,
    EXTRACT(day from hire_date) as hire_day
from hr.EMPLOYEES


-- null değerleri doldurma
SELECT 
    CASE 
        WHEN commission_pct IS NULL THEN 0
        ELSE commission_pct
    END AS commission_pct
FROM hr.employees;


-- Case WHEN
SELECT 
    first_name,
    salary,
    CASE 
        WHEN salary > 5000 THEN 'Yüksek'
        ELSE 'Düşük'
    END AS maas_durumu
FROM hr.employees;


-- departman aslarını kategorize eden sorgu
SELECT 
    department_name,
    CASE 
        WHEN department_name IN ('IT', 'Finance') THEN 'Teknik / Finans'
        WHEN department_name = 'Sales' THEN 'Satış'
        WHEN department_name = 'Marketing' THEN 'Pazarlama'
        ELSE 'Diğer'
    END AS kategori
FROM hr.departments;


-- çalışanların tam adını ve e posta adreslerini büyük harfle gösteren sorgu
SELECT 
    UPPER(first_name || ' ' || last_name) AS tam_ad,
    UPPER(email) AS email
FROM hr.employees;

-- çalışanların çalışma sürelerini yıl olarak hesaplayan sorgu
SELECT 
    first_name,
    last_name,
    hire_date,
    ROUND(MONTHS_BETWEEN(SYSDATE, hire_date) / 12, 2) AS calisma_suresi_yil
FROM hr.employees;

-- maaş durymu ve komisyon durumu analizi yapan sorgu
SELECT 
    first_name,
    last_name,
    salary,

    -- Maaş Analizi
    CASE
        WHEN salary >= 10000 THEN 'Yüksek Maaş'
        WHEN salary BETWEEN 5000 AND 9999 THEN 'Orta Maaş'
        ELSE 'Düşük Maaş'
    END AS maas_durumu,

    commission_pct,

    -- Komisyon Analizi
    CASE
        WHEN commission_pct IS NULL THEN 'Komisyon Yok'
        WHEN commission_pct = 0 THEN 'Komisyon 0'
        WHEN commission_pct > 0.20 THEN 'Yüksek Komisyon'
        ELSE 'Düşük Komisyon'
    END AS komisyon_durumu

FROM hr.employees;
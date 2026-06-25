
drop TABLE if EXISTS fahadmoaj

CREATE Table IF NOT EXISTS fahadmoz(
    id SERIAL PRIMARY key,
    namm VARCHAR(100),
    email VARCHAR(100) UNIQUE

)

-- rename data tabel 
ALTER Table fahadmoz
RENAME to fahadmoaj


-- add a columnn

ALTER Table fahadmoaj
add COLUMN phoneNum INTEGER;

-- drop a clomuns

ALTER Table fahadmoaj
DROP COLUMN phoneNum


-- rename col name
ALTER Table fahadmoaj
RENAME COLUMN namm to name


-- modify constarint 
ALTER Table fahadmoaj
alter COLUMN name TYPE   varchar(50)

-- add constarint

alter Table fahadmoaj
alter COLUMN email set not null 

-- add constraint

alter Table fahadmoaj
add constraint unique_constrint UNIQUE(email)


-- drop constrsiant
alter Table fahadmoaj
drop constraint unique_constrint


-- default value

alter Table fahadmoaj
alter COLUMN email set DEFAULT ('test@gmail.com')


-- drop constraint

ALTER Table fahadmoaj
alter COLUMN email drop not NULL



insert into fahadmoaj (namm)
VALUES('fahad');


select * from fahadmoaj;




---Cau 1---
create table customer(
    customer_id varchar(5) primary key,
    customer_full_name varchar(100) not null ,
    customer_full_email varchar(100) not null unique ,
    customer_phone varchar(15) not null,
    customer_address varchar(225) not null
);

create table room(
    room_id varchar(5) primary key ,
    room_type varchar(50) not null ,
    room_price decimal(10,2) not null,
    room_status varchar(20) not null ,
    room_area int not null
);

create table booking(
    book_id serial primary key ,
    customer_id varchar(5) references customer(customer_id) not null ,
    room_id varchar(5) references room(room_id) not null ,
    check_in_date date not null ,
    check_out_date date not null,
    total_amount decimal(10,2) not null
);

create table payment(
    payment_id serial primary key ,
    booking_id int references booking(book_id) not null ,
    payment_method varchar(50) not null ,
    payment_date date not null ,
    payment_amount decimal(10,2) not null
);
---Cau 2---
insert into customer(customer_id, customer_full_name, customer_full_email, customer_phone, customer_address) VALUES
                                                                                                                 ('C001','Nguyen Thanh Tu','tu.nguyen@example.com','0912345678','Hanoi, Vietnam'),
                                                                                                                 ('C002','Tran Thi Mai','mai.tran@example.com','0923456789','Ho Chi Minh, Vietnam'),
                                                                                                                 ('C003','Le Minh Hoang','hoang.le@example.com','0934567890','Danang, Vietnam'),
                                                                                                                 ('C004','Pham Hoang Nam','nam.pham@example.com','0945678901','Hue, Vietnam'),
                                                                                                                 ('C005','Vu Minh Thu','thu.vu@example.com','0956789012','Hai Phong, Vietnam'),
                                                                                                                 ('C006','Nguyen Thi Lan','lan.nguyen@example.com','0967890123','Quang Ninh, Vietnam'),
                                                                                                                 ('C007','Bui Minh Tuan','tuan.bui@example.com','0978901234','Bac Giang, Vietnam'),
                                                                                                                 ('C008','Pham Quang Hieu','hieu.pham@example.com','0989012345','Quang Nam, Vietnam'),
                                                                                                                 ('C009','Le Thi Lan','lan.le@example.com','0990123456','Da Lat, Vietnam'),
                                                                                                                 ('C010','Nguyen Thi Mai','mai.nguyen@example.com','0901234567','Can Tho, Vietnam');

insert into room(room_id, room_type, room_price, room_status, room_area) values
                                                                             ('R001','Single',100.0,'Available',25),
                                                                             ('R002','Double',150.0,'Booked',40),
                                                                             ('R003','Suite',250.0,'Available',60),
                                                                             ('R004','Single',120.0,'Booked',30),
                                                                             ('R005','Double',160.0,'Available',35);

insert into booking(customer_id, room_id, check_in_date, check_out_date, total_amount) values
                                                                                           ('C001','R001','2025-03-01','2025-03-05',400.0),
                                                                                           ('C002','R002','2025-03-02','2025-03-06',600.0),
                                                                                           ('C003','R003','2025-03-03','2025-03-07',1000.0),
                                                                                           ('C004','R004','2025-03-04','2025-03-08',480.0),
                                                                                           ('C005','R005','2025-03-05','2025-03-09',800.0),
                                                                                           ('C006','R001','2025-03-06','2025-03-10',400.0),
                                                                                           ('C007','R002','2025-03-07','2025-03-11',600.0),
                                                                                           ('C008','R003','2025-03-08','2025-03-12',1000.0),
                                                                                           ('C009','R004','2025-03-09','2025-03-13',480.0),
                                                                                           ('C010','R005','2025-03-10','2025-03-14',800.0);

insert into payment(booking_id, payment_method, payment_date, payment_amount) values
                                                                                  (1,'Cash','2025-03-05',400.0),
                                                                                  (2,'Credit Card','2025-03-06',600.0),
                                                                                  (3,'Bank Transfer','2025-03-07',1000.0),
                                                                                  (4,'Cash','2025-03-08',480.0),
                                                                                  (5,'Credit Card','2025-03-09',800.0),
                                                                                  (6,'Bank Transfer','2025-03-10',400.0),
                                                                                  (7,'Cash','2025-03-11',600.0),
                                                                                  (8,'Credit Card','2025-03-12',1000.0),
                                                                                  (9,'Bank Transfer','2025-03-13',480.0),
                                                                                  (10,'Cash','2025-03-14',800.0);

---Cau 3---
create view booking_room_view as
select room.room_id,total_amount,check_in_date,check_out_date,room_status,room_price from booking join room on booking.room_id = room.room_id;
update booking_room_view
set total_amount = room_price*(check_out_date-check_in_date)
where (room_status ilike 'Booked') and (check_in_date < current_date);
---Cau 4---
delete from payment
where (payment_method ilike 'Cash') and (payment_amount <500);
---Cau 5---
select customer_id,customer_full_name,customer_full_email,customer_phone,customer_address
from customer
order by customer_full_name asc ;
---Cau 6---
select room_id,room_type,room_price,room_area
from room
order by  room_price desc ;
---Cau 7---
select b.customer_id,customer_full_name,room_id,check_in_date,check_out_date
from customer c join booking b on c.customer_id = b.customer_id;
---Cau 8---
select b.customer_id,customer_full_name,payment_method,payment_amount
from (customer c join booking b on c.customer_id = b.customer_id) join payment p on b.book_id = p.booking_id
order by payment_amount desc ;
---Cau 9---
select *
from customer
order by customer_full_name
limit 3
offset 1;
---Cau 10---
select b.customer_id,customer_full_name, count(room_id) as so_phong_dat
from (customer c join booking b on c.customer_id = b.customer_id) join payment p on b.book_id = p.booking_id
group by  b.customer_id,customer_full_name
having sum(payment_amount) >1000;
---Cau 11---
select b.room_id,room_type, sum(payment_amount) as tong_tien
from (room r join booking b on b.room_id = r.room_id) join payment p on b.book_id = p.booking_id
group by  b.room_id,room_type
having (sum(payment_amount) < 1000) and (count(b.customer_id) >= 3);
---Cau 12---
select b.customer_id,customer_full_name, b.room_id, sum(payment_amount) as tong_tien
from (customer c join booking b on c.customer_id = b.customer_id) join payment p on b.book_id = p.booking_id
group by  b.customer_id,customer_full_name,b.room_id
having sum(payment_amount) >1000;
---Cau 13---
select customer_id,customer_full_name,customer_full_email,customer_phone
from customer
where (customer_full_name ilike '%Minh%') or (customer_address ilike '%Hanoi%')
order by customer_full_name asc ;
---Cau 14---
select room_id,room_type,room_price
from room
limit 5
offset 5;
---Cau 15---
create view cau15_view
as
select b.room_id,room_type,b.customer_id,customer_full_name
from (booking b join customer c on b.customer_id = c.customer_id) join room r on b.room_id = r.room_id
where check_in_date < '2025-03-10';
---Cau 16---
create view cau16_view
as
select b.room_id,room_area,b.customer_id,customer_full_name
from (booking b join customer c on b.customer_id = c.customer_id) join room r on b.room_id = r.room_id
where room_area > 30;
---Cau 17---
create or replace function check_insert_booking()
returns trigger as $$
    begin
        begin
            if (NEW.check_in_date<NEW.check_out_date) then
                commit;
            else
                raise notice 'Ngày đặt phòng không thể sau ngày trả phòng được !';
                rollback ;
            end if;
        end;

    end;
    $$ language plpgsql;

create trigger check_insert_booking_trg
after insert on booking
for each row
execute function check_insert_booking();
---Cau 18---
create or replace function update_room_status_on_booking()
    returns trigger as $$
begin
    update room
    set room_status = 'Booked'
    where room_id = NEW.room_id;
end;
$$ language plpgsql;

create trigger update_room_status_on_booking_trg
after insert on booking
for each row
execute function update_room_status_on_booking();
---Cau 19---
create or replace procedure add_customer( IN v_customer_id varchar(5) ,
                                          IN v_customer_full_name varchar(100),
                                          IN v_customer_full_email varchar(100),
                                          IN v_customer_phone varchar(15),
                                          IN v_customer_address varchar(225))
language plpgsql
AS $$
    begin
        insert into customer(customer_id, customer_full_name, customer_full_email, customer_phone, customer_address) values
                                                                                                                 (v_customer_id,v_customer_full_name,v_customer_full_email,v_customer_phone,v_customer_address);
    end;
    $$;
---Cau 20---
create or replace procedure add_payment ( IN p_booking_id INT ,
                                          IN p_payment_method varchar(50),
                                          IN p_payment_amount decimal(10,2),
                                          IN p_payment_date date)
    language plpgsql
AS $$
begin
    insert into payment(booking_id, payment_method, payment_date, payment_amount) values
                                                                                      (p_booking_id,p_payment_method,p_payment_date,p_payment_amount);
end;
$$;



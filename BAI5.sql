create database cart;
use cart;
create table cart_items (
    cartitemid int primary key auto_increment,
    userid int,
    productid int,
    quantity int,
    addeddate datetime default current_timestamp
) engine=innodb default charset=utf8mb4;
alter table cart_items
add constraint chk_quantity check (quantity > 0);
insert into cart_items (userid, productid, quantity)
values (1, 101, 1);
select *
from cart_items
where userid = 1;
update cart_items
set quantity = 5
where userid = 1
and productid = 101;
delete from cart_items
where userid = 1
and productid = 101;
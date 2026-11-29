use company_db;

create table restuarent(
foods_items varchar(50),
foods_price int,
food_ratng int,
food_category varchar(50),
services varchar(50),
service_rating int
);

drop table restuarent;

insert into restuarent values
('bririyani','200','5','nonveg','pick_up','5'),
('chicken_mandi','350','5','nonveg','pick_up','5'),
('porotta_beef','250','5','nonveg','pick_up','5'),
('noodels','100','4','veg','pick_up','5'),
('coffee','50','5','drink','pick_up','5'),
('chappathi_veg_kurma','150','4','veg','pick_up','5'),
('puffs_chicken','30','5','nonveg','pick_up','5'),
('cuttlet_chicken','20','5','nonveg','pick_up','5'),
('appam_curry','200','4','veg','pick_up','5'),
('puttu_curry','200','4','veg','pick_up','5');

select * from restuarent





--Manuel Ortiz
select u.username,
min(r.rating) as lowest_rating
from userbase u
left join reviews r
on u.userid = r.userid
group by u.username
order by u.username;

commit;

select u.email,
s.question,
s.answer
from userbase u
left join securityquestion s
on u.userid = s.userid
order by u.email;

commit;

select u.firstname,
u.email,
u.walletfunds
from userbase u
left join wishlist w
on u.userid = w.userid
where w.userid is null
order by u.firstname;

commit;

select u.username,
count(o.productcode) as number_of_product_order
from userbase u
left join orders o
on u.userid = o.userid
group by u.username
order by u.username;

commit;

select u.username,
floor(months_between(sysdate, u.birthday) / 12) as age
from userbase u
join orders o
on u.userid = o.userid
where o.purchasedate >= add_months(sysdate, -6)
group by u.username, u.birthday;

commit;

select u.username,
u.birthday
from userbase u
join (select userid,
count(*) as friend_count
from friendslist
group by userid) f
on u.userid = f.userid
where f.friend_count = (
select max(count(*))
from friendslist
group by userid);

commit;

select p.productname,
p.releasedate,
p.price,
p.description
from productlist p
join wishlist w
on p.productcode = w.productcode
group by  p.productname,
p.releasedate,
p.price,
p.description
order by p.productname;

commit;

select p.productname,
max(r.rating) as highest_rating,
count(r.rating) as number_of_reviews
from productlist p
join reviews r
on p.productcode = r.productcode
group by p.productname
order by highest_rating desc;

commit;

create view rating_product as 
select p.productname,
p.genre,
r.rating
from productlist p
join reviews r
on p.productcode = r.productcode
where r.rating in (1, 5)
order by r.rating asc;

commit;

select p.genre,
count(o.productcode) as count_of_product
from productlist p
join orders o
on p.productcode = o.productcode
group by p.genre
order by p.genre asc;

commit;

create view publisher_product as
select p.publisher,
avg(p.price) as average_price,
sum(u.hoursplayed) as  total_hours_played
from productlist p
left join userlibrary u
on p.productcode = u.productcode
group by p.publisher
order by p.publisher;

commit;

select p.publisher,
sum(o.price) as money_spent
from orders o
join productlist p
on o.productcode = p.productcode
group by p.publisher
order by money_spent;

commit;

select us.ticketid,
u.username,
us.email,
us.issue
from usersupport us
join userbase u
on us.email = u.email
where us.status in ('New', 'In Progress')
order by us.dateupdated desc;

commit;

select u.username,
count(us.ticketid) as count_of_ticket
from usersupport us
join userbase u
on us.email = u.email
group by u.username
order by count_of_ticket;

commit;

select distinct
u.userid,
u.email
from userbase u
join usersupport us
on u.email = us.email
where lower(u.email) like '%' || lower(u.firstname) || '%'
or lower(u.email) like '%' || lower(u.lastname) || '%'
or lower(u.email) like '%' || lower(u.firstname) || '%' || lower(u.lastname) || '%';

commit;

select distinct
us.email
from usersupport us
left join userbase u
on us.email = u.email
where us.status in ('NEW', 'IN PROGRESS')
and u.email is null;

commit;

select us.ticketid,
u.firstname,
u.lastname,
u.username
from usersupport us
join userbase u
on us.email = u.email
where us.issue like '%' || u.username || '%';

commit;

select distinct
u.username,
u.password
from userbase u
join usersupport us
on u.email = us.email;

commit;

create view display_incfractions as 
select u.username,
i.dateassigned,
i.penalty
from infractions i
join userbase u
on i.userid = u.userid
where i.penalty is not null
and i.dateassigned >= add_months(sysdate, -1);

commit;

select u.username,
u.email
from userbase u
join infractions i
on u.userid = i.userid
and i.dateassigned >= add_months(sysdate, -4)
where floor(months_between(sysdate, u.birthday) / 12) >= 18
and i.infractionid is null;

commit;

select u.username,
i.dateassigned,
i.rulenum || ' ' || c.title as full_name
from infractions i
join userbase u
on i.userid = u.userid
join communityrules c
on i.rulenum = c.rulenum
where i.penalty is not null
order by i.dateassigned desc;

commit;

select u.userid,
u.username,
u.email,
sum(c.severitypoint) as total_points
from userbase u
join infractions i
on u.userid = i.userid
join communityrules c 
on i.rulenum = c.rulenum
group by u.userid,
u.username,
u.email
order by total_points;

commit;

select c.title,
c.description,
i.penalty
from infractions i
join communityrules c
on i.rulenum = c.rulenum
order by i.dateassigned desc;

commit;

select u.username,
count(i.infractionid) as count_of_infraction
from userbase u
join infractions i
on u.userid = i.userid
group by u.username
having count(i.infractionid) >= 15
order by count_of_infraction desc;

commit;
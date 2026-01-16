select name, case name when 'Denis' then true else false end as  check_name
from (
select distinct
	(select name from person pe where pe.id=po.person_id) as name
  from person_order po
    where po.order_date='2022-01-07'
	  and (po.menu_id=13
	  or po.menu_id=14
	  or po.menu_id=18))
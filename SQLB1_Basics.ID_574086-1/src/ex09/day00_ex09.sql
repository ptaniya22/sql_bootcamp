SELECT (select name from person pe where  pe.id=pv.person_id) AS person_name ,
        (select name from pizzeria pz where pz.id=pv.pizzeria_id) AS pizzeria_name
FROM (select person_id, pizzeria_id from person_visits  
  where visit_date between '2022-01-07' and '2022-01-09') as pv  
order by person_name, pizzeria_name desc;



--QUERY DE COMO DEBE APARECE EN EL CASO 2
select
u.user_id,
tm.movements_type,
um.amount,
um.fecha 
from user_data u
left join user_movements um on um.user_id=u.user_id
left join type_movements tm on tm.movements_id=um.movements_id

--El total de aportes y retiros para diciembre de 2021
select 
tm.movements_type,
SUM(um.amount) as total_amount
from user_movements um left join  type_movements tm on tm.movements_id=um.movements_id
where 
um.fecha >='01-12-2021'
and um.fecha < '01-01-2022'
group by movements_type

--Cantidad y Monto promedio de aportes y rescates por fecha.
select 
um.fecha,
tm.movements_type,
COUNT(*) as Cantidad,
AVG(um.amount) as Promedio
from user_movements um left join type_movements tm on tm.movements_id=um.movements_id
group by um.fecha, tm.movements_type
order by um.fecha


--El nombre y apellido del usuario con más aportes
select 
ud.name,
ud.last_name,
sum(um.amount) as total_subscriptions
from user_data ud left join user_movements um on um.user_id=ud.user_id
left join type_movements tm on tm.movements_id=um.movements_id
WHERE tm.movements_type= 'subscription'
group by ud.user_id, ud.name, ud.last_name
order by total_subscriptions desc

2. Muestra los nombres de todas las películas con una clasificación por
edades de ‘R’.

select *
from film f 
where rating = 'R'

3. Encuentra los nombres de los actores que tengan un “actor_id” entre 30
y 40.

select * 
from actor a 
where actor_id > '30' and actor_id < '40'

4. Obtén las películas cuyo idioma coincide con el idioma original.

select *
from film f 
join  public."language"
on f.language_id = language.language_id
where f.language_id = "original_language_id" ;

5. Ordena las películas por duración de forma ascendente.

select *
from FILM
order by length

6. Encuentra el nombre y apellido de los actores que tengan ‘Allen’ en su
apellido.

select *
from public.actor
where last_name like '%ALLEN%'

7. Encuentra la cantidad total de películas en cada clasificación de la tabla
“film” y muestra la clasificación junto con el recuento.

SELECT rating, COUNT(*) AS total_peliculas
FROM public.film
GROUP BY rating;

8. Encuentra el título de todas las películas que son ‘PG-13’ o tienen una
duración mayor a 3 horas en la tabla film.

select *
from public.film
where rating ='PG-13'or length > 180;

9. Encuentra la variabilidad de lo que costaría reemplazar las películas.

select VARIANCE (replacement_cost) AS varianza_reemplazo  
from public.film;

10. Encuentra la mayor y menor duración de una película de nuestra BBDD

select title, length
from public.film
where length IN (
    (select MIN(length) from public.film),
    (select MAX(length) from public.film)
)
order by length asc;

11. Encuentra lo que costó el antepenúltimo alquiler ordenado por día.

select *
from public.rental
join public.payment on rental.rental_id = payment.rental_id
order by rental_date desc
limit 1  OFFSET 2;

12. Encuentra el título de las películas en la tabla “film” que no sean ni ‘NC-
17’ ni ‘G’ en cuanto a su clasificación.

select *
from public.film
where rating not in ('NC-17', 'G' );

13. Encuentra el promedio de duración de las películas para cada
clasificación de la tabla film y muestra la clasificación junto con el
promedio de duración.

select AVG(length) as duracion_media, rating 
from public.film
group by rating ;

14. Encuentra el título de todas las películas que tengan una duración mayor
a 180 minutos.

select title , length  
from public.film
where length > 180 ;

15. ¿Cuánto dinero ha generado en total la empresa?

select sum (amount)
from public.payment

16. Muestra los 10 clientes con mayor valor de id.

select customer_id, first_name, last_name
from public.customer
order by customer_id desc 
limit 10;

17. Encuentra el nombre y apellido de los actores que aparecen en la
película con título ‘Egg Igby’.

select title, first_name AS nombre, last_name AS apellido
from public.film f 
inner join public.film_actor
on f.film_id = film_actor.film_id
inner join public.actor
on public.film_actor.actor_id = public.actor.actor_id
where title = ('EGG IGBY') ;

18. Selecciona todos los nombres de las películas únicos.

select distinct title
from film f;

19. Encuentra el título de las películas que son comedias y tienen una
duración mayor a 180 minutos en la tabla “film”.

select f.film_id , title, name, length
from film f 
inner join film_category fc on F.film_id = FC.film_id 
inner join category c on FC.category_id  = C.category_id 
where NAME =('Comedy') and length > 180;

20. Encuentra las categorías de películas que tienen un promedio de
duración superior a 110 minutos y muestra el nombre de la categoría
junto con el promedio de duración.

select name, AVG(length) as duracion_media 
from film f 
inner join film_category fc on F.film_id = FC.film_id 
inner join category c on FC.category_id  = C.category_id 
group by c."name" 
having  AVG (length) > 110;

21. ¿Cuál es la media de duración del alquiler de las películas?

select AVG(return_date - rental_date) as media_duracion_alquiler
from public.rental;

22. Crea una columna con el nombre y apellidos de todos los actores y
actrices.

select concat(first_name, ' ', last_name  )
from actor;

23. Números de alquiler por día, ordenados por cantidad de alquiler de
forma descendente

select 
    r.rental_date::date as dia_de_alquiler, 
    count (*) as cantidad_de_alquileres
from public.rental r
group by r.rental_date::date
order by cantidad_de_alquileres desc;

24. Encuentra las películas con una duración superior al promedio.

select title, length
from  public.film
where length > (select AVG(length) from public.film ) ;

25. Averigua el número de alquileres registrados por mes.

select 
	to_char(r.rental_date, 'YYYY-MM') as mes_de_alquiler,
	count (*) as total_alquileres
from rental r
group by to_char(r.rental_date, 'YYYY-MM')
order by to_char(r.rental_date, 'YYYY-MM');

26. Encuentra el promedio, la desviación estándar y varianza del total
pagado.

select 
	AVG(amount) as media_coste,
	stddev(amount) as desviacion_estandard_coste,
	variance(amount) as varianza_coste
from public.payment;


27. ¿Qué películas se alquilan por encima del precio medio?

select 
	r.rental_id, f.film_id, f.title, p.amount 
from payment p 
inner join rental r on p.rental_id = r.rental_id 
inner join inventory i on r.inventory_id =i.inventory_id 
inner join film f on i.film_id = f.film_id 
where amount > (select avg (amount) from payment p)  ;

28. Muestra el id de los actores que hayan participado en más de 40
películas.

select 
	fa.actor_id,
	count(*) as peliculas_totales
from film_actor fa
group by fa.actor_id 
having count(*) > 40;

29. Obtener todas las películas y, si están disponibles en el inventario,
mostrar la cantidad disponible.

select 
    f.title as titulo, 
    count (i.inventory_id) as cantidad_disponible
from public.film f
left join public.inventory i on f.film_id = i.film_id
group by f.title
order by cantidad_disponible desc;

30. Obtener los actores y el número de películas en las que ha actuado.

select
	a.actor_id , a.first_name , a.last_name, 
	count(f.film_id ) as total_peliculas
from actor a 
left join film_actor fa on a.actor_id = fa.actor_id 
left join film f on fa.film_id = f.film_id 
group by a.actor_id
order by a.actor_id , a.first_name , a.last_name;

31. Obtener todas las películas y mostrar los actores que han actuado en
ellas, incluso si algunas películas no tienen actores asociados.

select 
	f.title as titulo_pelicula,
	a.first_name as nombre,
	a.last_name as apellido	
from film f 
right join film_actor fa on f.film_id  = fa.film_id 
right join actor a on fa.actor_id = a.actor_id
order by f.title ;

32. Obtener todos los actores y mostrar las películas en las que han
actuado, incluso si algunos actores no han actuado en ninguna película.

select 
	a.first_name as nombre,
	a.last_name as apellido,
	f.title as titulo_pelicula
from actor a 
left join film_actor fa on a.actor_id   = fa.actor_id 
left join film f  on fa.film_id  = f.film_id 
order by a.first_name ;

33. Obtener todas las películas que tenemos y todos los registros de
alquiler.

select 
	f.title as titulo, 
	count (r.rental_id) as cantidad_de_alquileres
from film f 
left join inventory i on f.film_id = i.film_id 
left join rental r on i.inventory_id = r.inventory_id 
group by f.title
order by f.title asc;

34. Encuentra los 5 clientes que más dinero se hayan gastado con nosotros.

select 
	c.first_name as nombre_cliente,
	c.last_name  as apellido_cliente,
	SUM(p.amount) as total_gastado
from customer c 
left join rental r on c.customer_id = r.customer_id 
left join payment p on r.rental_id  = p.rental_id 
group by c.first_name, c.last_name
order by SUM(p.amount) desc 
limit 5;

35. Selecciona todos los actores cuyo primer nombre es 'Johnny'.

select *
from actor a 
where a.first_name like '%JOHNNY%' ;

36. Renombra la columna “first_name” como Nombre y “last_name” como
Apellido.

select 
	a.first_name as Nombre,
	a.last_name  as Apellido
from actor a ;

37. Encuentra el ID del actor más bajo y más alto en la tabla actor.

select MIN(a.actor_id), max(a.actor_id)
from actor a;

38. Cuenta cuántos actores hay en la tabla “actor”.

select
	count (*)
from actor a ;

39. Selecciona todos los actores y ordénalos por apellido en orden
ascendente.

select *
from actor a
order by a.last_name asc;

40. Selecciona las primeras 5 películas de la tabla “film”.

select *
from film f 
limit 5;

41. Agrupa los actores por su nombre y cuenta cuántos actores tienen el
mismo nombre. ¿Cuál es el nombre más repetido?

select 
	a.first_name as nombre,
	count (a.first_name) as veces_que_se_repite
from actor a
group by a.first_name
order by count (a.first_name) desc
limit 1;

42. Encuentra todos los alquileres y los nombres de los clientes que los
realizaron.

select 
	r.rental_id ,
	c.first_name ,
	c.last_name 
from rental r
inner join customer c on r.customer_id = c.customer_id 
;

43. Muestra todos los clientes y sus alquileres si existen, incluyendo
aquellos que no tienen alquileres.

select 
	c.first_name,
	c.last_name ,
	r.rental_id	
from customer c
left join rental r on c.customer_id = r.customer_id 
order by rental_id asc;

44. Realiza un CROSS JOIN entre las tablas film y category. ¿Aporta valor
esta consulta? ¿Por qué? Deja después de la consulta la contestación.

select * 
from film f 
cross join category c;

##  El cross join hace el producto cartesiano por lo que nos va a poner cada pelicula con todos los generos posibles por lo que no aporta nada al analisis.... 

45. Encuentra los actores que han participado en películas de la categoría
'Action'.

select distinct 
	a.first_name as nombre ,
	a.last_name as apellido ,
	c."name" as categoria 
from  actor a
inner join film_actor fa on a.actor_id = fa.actor_id 
inner join film f  on fa.film_id = f.film_id 
inner join film_category fc on f.film_id = fc.film_id 
inner join category c  on fc.category_id =c.category_id 
where c."name" =('Action')
order by a.first_name;

46. Encuentra todos los actores que no han participado en películas.

select  
	a.first_name as nombre ,
	a.last_name as apellido,
	count(fa.film_id) as total_peliculas
from  actor a
left join film_actor fa on a.actor_id = fa.actor_id 
left join film f  on fa.film_id = f.film_id 
group by a.first_name, a.last_name
having count (fa.film_id) = 0;

48. Crea una vista llamada “actor_num_peliculas” que muestre los nombres
de los actores y el número de películas en las que han participado.

create view  actor_num_peliculas AS
	select 
		a.first_name as nombre , 
		a.last_name as apellido , 
		count (fa.film_id ) as peliculas_parcipadas
	from actor a 
	left join film_actor fa on a.actor_id = fa.actor_id
	group by a.first_name , a.last_name;

select * from actor_num_peliculas
order by nombre, apellido;

49. Calcula el número total de alquileres realizados por cada cliente.

select 
	count (r.rental_id) as total_alquileres ,
	c.first_name as nombre ,
	c.last_name  as apellido
from rental r
left join customer c on r.customer_id = c.customer_id 
group by 	c.customer_id, c.first_name ,	c.last_name;

50. Calcula la duración total de las películas en la categoría 'Action'.

select 
	c.name as Nombre_Categoria,
	SUM(length) as duracion_total
from film f
inner join film_category fc  on f.film_id = fc.film_id 
inner join category c  on fc.category_id = c.category_id 
where c.name = 'Action'
group by c.name;

51. Crea una tabla temporal llamada “cliente_rentas_temporal” para
almacenar el total de alquileres por cliente.

create temp table cliente_rentas_temporal as
select 
	c.customer_id as codigo_cliente,
	c.first_name as nombre,
	c.last_name as apellido,
	count (r.rental_id) as total_alquileres
from rental r 
left join customer c on r.customer_id = c.customer_id 
group by c.customer_id, c.first_name ,	c.last_name;

52. Crea una tabla temporal llamada “peliculas_alquiladas” que almacene las
películas que han sido alquiladas al menos 10 veces.

create temp table peliculas_alquiladas as
select 
	f.film_id as id_pelicula,
	f.title as Titulo,
	count (r.rental_id ) as cantidad_alquileres
from film f
left join inventory i on f.film_id = i.film_id 
left join rental r on i.inventory_id = r.inventory_id
group by f.film_id, f.title
having count (r.rental_id) >= 10
order by cantidad_alquileres desc;

53. Encuentra el título de las películas que han sido alquiladas por el cliente
con el nombre ‘Tammy Sanders’ y que aún no se han devuelto. Ordena
los resultados alfabéticamente por título de película.

select
	c.first_name as nombre,
	c.last_name as apellido ,
	f.title as titulo_pelicula
from customer c 
left join rental r  on c.customer_id  = r.customer_id 
left join inventory i on r.inventory_id = i.inventory_id 
left join film f on i.film_id = f.film_id 
where r.return_date is null and c.first_name = 'TAMMY' and c.last_name = 'SANDERS';


54. Encuentra los nombres de los actores que han actuado en al menos una
película que pertenece a la categoría ‘Sci-Fi’. Ordena los resultados
alfabéticamente por apellido.

select distinct 
	a.actor_id as codigo_actor,
	a.first_name as nombre_actor,
	a.last_name as apellido_actor,
	c."name"
from actor a 
inner join film_actor fa on a.actor_id = fa.actor_id 
inner join film f on fa.film_id = f.film_id 
inner join film_category fc on f.film_id = fc.film_id 
inner join category c on fc.category_id = c.category_id 
where c."name" = 'Sci-Fi'
order by a.last_name ;

55. Encuentra el nombre y apellido de los actores que han actuado en
películas que se alquilaron después de que la película ‘Spartacus
Cheaper’ se alquilara por primera vez. Ordena los resultados
alfabéticamente por apellido.

drop table if exist primer_alquiler_spartacus;

create temp table primer_alquiler_spartacus as
	select 
		f.title as titulo_pelicula,
		min (r.rental_date) as fecha_minima
	from film f 
	left join inventory i on f.film_id = i.film_id 
	left join rental r on i.inventory_id = r.inventory_id 
	where f.title = 'SPARTACUS CHEAPER'
	group by f.title;
	
select distinct
	a.first_name as nombre_actor,
	a.last_name as apellido_actor
from actor a
left join film_actor fa on a.actor_id = fa.actor_id 
left join film f on fa.film_id = f.film_id
left join inventory i on f.film_id = i.film_id 
left join rental r on i.inventory_id = r.inventory_id
where r.rental_date > (select fecha_minima from primer_alquiler_spartacus)
order by a.last_name;

56. Encuentra el nombre y apellido de los actores que no han actuado en
ninguna película de la categoría ‘Music’.

select distinct
	a.first_name as nombre_actor,
	a.last_name as apellido_actor
from actor a
where a.actor_id not in (
	select distinct fa.actor_id
    from film_actor fa
    inner join film_category fc on fa.film_id = fc.film_id
    inner join category c ON fc.category_id = c.category_id
   	where c.name = 'Music')
order by a.last_name, a.first_name;

57. Encuentra el título de todas las películas que fueron alquiladas por más
de 8 días.

select distinct 
	f.film_id ,
	f.title 
from film f 
inner join inventory i on f.film_id = i.film_id 
inner join rental r on i.inventory_id = r.inventory_id 
where  (r.return_date - r.rental_date ) > interval '8 days'
order by f.title ;

58. Encuentra el título de todas las películas que son de la misma categoría
que ‘Animation’.

select distinct 
	f.film_id ,
	f.title 
from film f 
inner join film_category fc on f.film_id = fc.film_id 
inner join category c on fc.category_id = c.category_id 
where c."name" = 'Animation'
order by f.title ;

59. Encuentra los nombres de las películas que tienen la misma duración
que la película con el título ‘Dancing Fever’. Ordena los resultados
alfabéticamente por título de película.

select distinct 
	f.film_id ,
	f.title 
from film f 
where  f.length = (
	select f2.length 
	from film f2 
	where f2.title = 'DANCING FEVER'
	limit 1)
order by f.title ;

60. Encuentra los nombres de los clientes que han alquilado al menos 7
películas distintas. Ordena los resultados alfabéticamente por apellido.

select  
	c.customer_id as codigo_cliente,
	c.first_name as nombre_cliente,
	c.last_name as apellido_cliente,
	count (distinct i.inventory_id ) as total_alquileres_diferentes
from customer c 
inner join rental r on c.customer_id = r.customer_id 
inner join inventory i on r.inventory_id = i.inventory_id 
group by c.customer_id, c.first_name ,	c.last_name
having count (distinct i.inventory_id ) >= 7
order by c.last_name ;  

61. Encuentra la cantidad total de películas alquiladas por categoría y
muestra el nombre de la categoría junto con el recuento de alquileres.

select 
	count (r.rental_id ) as total_veces_alquilada,
	c."name" as categoria
from film f 
left join film_category fc on f.film_id = fc.film_id 
left join category c on fc.category_id = c.category_id 
inner join inventory i on f.film_id = i.film_id 
inner join rental r on i.inventory_id = r.inventory_id 
group by c."name" 
order by total_veces_alquilada ;

62. Encuentra el número de películas por categoría estrenadas en 2006.


select distinct
	c."name" as categoria ,
	count (c.category_id ) as numero_de_peliculas_por_categoria
from film f 
left join film_category fc on f.film_id = fc.film_id 
left join category c on fc. category_id = c.category_id 
where f.release_year  = 2006
group by c."name"  
order by numero_de_peliculas_por_categoria desc ;


63. Obtén todas las combinaciones posibles de trabajadores con las tiendas
que tenemos.

select 
	s.staff_id as codigo_empleado,
	s.first_name as nombre,
	s.last_name as apellido,
	s2.store_id as codigo_tienda
from staff s 
cross join store s2 ;


64. Encuentra la cantidad total de películas alquiladas por cada cliente y
muestra el ID del cliente, su nombre y apellido junto con la cantidad de
películas alquiladas.

select 
	c.customer_id as codigo_cliente ,
	c.first_name as nombre_cliente,
	c.last_name as apellido_cliente,
	count(r.rental_id ) as total_alquileres
from customer c 
left join rental r on c.customer_id = r.customer_id 
group by c.customer_id, c.first_name ,c.last_name
order by c.customer_id ;



	
	








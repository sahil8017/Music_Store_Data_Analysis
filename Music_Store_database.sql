-- Who is the senior most employee based on job title?
/*
select employee_id, first_name, last_name, title from employee
order by case 
when title = 'Senior General Manager' Then 1 
when title = 'General Manager' Then 2
when title = 'Sales Manager' Then 3
when title = 'IT Manager' Then 4
when title = 'Sales Support Agent' Then 5
when title = 'IT Staff' Then 6
else 7 
end 
limit 1
*/

-- Which countries have the most Invoices?
/*
select billing_country, count(invoice_id) as most_invoice from invoice
group by billing_country
order by most_invoice DESC
limit 5
*/

--What are top 3 values of total invoice?
/*
select invoice_id, total from invoice
order by total DESC
limit 3
*/

/* Which city has the best customers? We would like to throw a promotional Music
Festival in the city we made the most money. Write a query that returns one city that
has the highest sum of invoice totals. Return both the city name & sum of all invoice
totals */
/*
select billing_city, sum(total) as invoice_totals from invoice
group by billing_city
order by invoice_totals DESC
LIMIT 1
*/

/* Who is the best customer? The customer who has spent the most money will be
declared the best customer. Write a query that returns the person who has spent the
most money */
-- select first_name, last_name, 
/*
select c.customer_id, c.first_name, c.last_name, sum(i.total) as moneys from customer as c
join invoice as i on c.customer_id = i.customer_id 
group by c.customer_id
order by moneys desc
limit 1
*/

/* Write query to return the email, first name, last name, & Genre of all Rock Music
listeners. Return your list ordered alphabetically by email starting with A */
/*
select c.email, c.first_name, c.last_name, g.name from customer as c
join invoice as i on i.customer_id = c.customer_id
join invoice_line as il on il.invoice_id = i.invoice_id
join track as t on t.track_id = il.track_id
join genre as g on g.genre_id = t.genre_id
where g.name = 'Rock'
group by c.customer_id, g.name
order by c.email asc
*/

/*  Let's invite the artists who have written the most rock music in our dataset. Write a
query that returns the Artist name and total track count of the top 10 rock bands */
/*
select ar.name, count(t.track_id) as track_count from artist as ar
join album as al on al.artist_id = ar.artist_id
join track as t on t.album_id = al.album_id
join genre as g on g.genre_id = t.genre_id
where g.name = 'Rock'
group by ar.name
order by track_count desc
limit 10
*/

/* Return all the track names that have a song length longer than the average song length.
Return the Name and Milliseconds for each track. Order by the song length with the
longest songs listed first */
/*
select name, milliseconds from track
where milliseconds > (select avg(milliseconds) from track)
order by milliseconds desc
*/

/*  Find how much amount spent by each customer on artists? Write a query to return
customer name, artist name and total spent */
/*
select c.first_name, c.last_name, ar.name, sum(il.unit_price * il.quantity) as total_spent from customer as c
join invoice as i on i.customer_id = c.customer_id
join invoice_line as il on il.invoice_id = i.invoice_id
join track as t on il.track_id = t.track_id
join album as al on al.album_id = t.album_id
join artist as ar on ar.artist_id = al.artist_id
group by c.customer_id, c.first_name, c.last_name, ar.artist_id, ar.name
order by total_spent desc
*/

/* We want to find out the most popular music Genre for each country. We determine the
most popular genre as the genre with the highest amount of purchases. Write a query
that returns each country along with the top Genre. For countries where the maximum
number of purchases is shared return all Genres */
/*
with purchased_genre as (
select c.country, g.name as genre_name, count(il.invoice_line_id) as purchases from customer as c
join invoice as i on i.customer_id = c.customer_id
join invoice_line as il on il.invoice_id = i.invoice_id
join track as t on t.track_id = il.track_id
join genre as g on g.genre_id = t.genre_id
group by c.country, g.name
order by purchases desc
),
ranked_genre as (
select
*, Rank() over(
partition by country
order by purchases desc
) as genre_rank from purchased_genre
)

select country, genre_name, purchases
from ranked_genre where genre_rank = 1
order by country;
*/

/* Write a query that determines the customer that has spent the most on music for each
country. Write a query that returns the country along with the top customer and how
much they spent. For countries where the top amount spent is shared, provide all
customers who spent this amount */
/*
with customer_spending as (
select c.country, c.first_name, c.last_name, sum(i.total) as total_amt_spent from customer as c 
join invoice as i on i.customer_id = c.customer_id
group by c.customer_id, c.first_name, c.last_name, c.country
),
ranked as (
select *, Rank() over(
partition by country
order by total_amt_spent desc
) as rnk from customer_spending
)
select country, first_name, last_name, total_amt_spent from ranked
where rnk = 1
order by country
*/
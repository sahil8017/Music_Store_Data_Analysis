# Music Store Data Analysis

This is a SQL project that explores a digital music store's database. I analyzed various aspects of the business, such as employee hierarchy, customer behavior, and music genres' popularity. 

The main goal was to answer specific business questions using SQL queries, ranging from basic data retrieval to more complex analytical problems.

## Tech Stack
- SQL (compatible with PostgreSQL, MySQL, SQL Server, etc.)
- Topics covered: Joins, Aggregate Functions, Subqueries, CTEs, Window Functions.

## Dataset Overview
The data is essentially a snapshot of a digital music store.

### Database Schema
Here is the Entity-Relationship (ER) diagram representing the database structure:

```mermaid
erDiagram
    Employee ||--o{ Customer : "SupportRepId"
    Employee ||--o{ Employee : "ReportsTo"
    Customer ||--o{ Invoice : "CustomerId"
    Invoice ||--o{ InvoiceLine : "InvoiceId"
    Track ||--o{ InvoiceLine : "TrackId"
    Track ||--o{ PlaylistTrack : "TrackId"
    Playlist ||--o{ PlaylistTrack : "PlaylistId"
    Album ||--o{ Track : "AlbumId"
    Artist ||--o{ Album : "ArtistId"
    Genre ||--o{ Track : "GenreId"
    MediaType ||--o{ Track : "MediaTypeId"

    Employee {
        int EmployeeId PK
        string LastName
        string FirstName
        string Title
        int ReportsTo FK
        datetime BirthDate
        datetime HireDate
        string Address
        string City
        string State
        string Country
        string PostalCode
        string Phone
        string Fax
        string Email
    }
    Customer {
        int CustomerId PK
        string FirstName
        string LastName
        string Company
        string Address
        string City
        string State
        string Country
        string PostalCode
        string Phone
        string Fax
        string Email
        int SupportRepId FK
    }
    Invoice {
        int InvoiceId PK
        int CustomerId FK
        datetime InvoiceDate
        string BillingAddress
        string BillingCity
        string BillingState
        string BillingCountry
        string BillingPostalCode
        float Total
    }
    InvoiceLine {
        int InvoiceLineId PK
        int InvoiceId FK
        int TrackId FK
        float UnitPrice
        int Quantity
    }
    Track {
        int TrackId PK
        string Name
        int AlbumId FK
        int MediaTypeId FK
        int GenreId FK
        string Composer
        int Milliseconds
        int Bytes
        float UnitPrice
    }
    PlaylistTrack {
        int PlaylistId PK
        int TrackId PK
    }
    Playlist {
        int PlaylistId PK
        string Name
    }
    Album {
        int AlbumId PK
        string Title
        int ArtistId FK
    }
    Artist {
        int ArtistId PK
        string Name
    }
    Genre {
        int GenreId PK
        string Name
    }
    MediaType {
        int MediaTypeId PK
        string Name
    }
```

## Questions Answered

### Question Set 1 - Easy
1. Who is the senior most employee based on job title?
2. Which countries have the most Invoices?
3. What are top 3 values of total invoice?
4. Which city has the best customers? We would like to throw a promotional Music Festival in the city we made the most money. Write a query that returns one city that has the highest sum of invoice totals. Return both the city name & sum of all invoice totals.
5. Who is the best customer? The customer who has spent the most money will be declared the best customer. Write a query that returns the person who has spent the most money.

### Question Set 2 - Moderate
1. Write query to return the email, first name, last name, & Genre of all Rock Music listeners. Return your list ordered alphabetically by email starting with A.
2. Let's invite the artists who have written the most rock music in our dataset. Write a query that returns the Artist name and total track count of the top 10 rock bands.
3. Return all the track names that have a song length longer than the average song length. Return the Name and Milliseconds for each track. Order by the song length with the longest songs listed first.

### Question Set 3 - Advance
1. Find how much amount spent by each customer on artists? Write a query to return customer name, artist name and total spent.
2. We want to find out the most popular music Genre for each country. We determine the most popular genre as the genre with the highest amount of purchases. Write a query that returns each country along with the top Genre. For countries where the maximum number of purchases is shared return all Genres.
3. Write a query that determines the customer that has spent the most on music for each country. Write a query that returns the country along with the top customer and how much they spent. For countries where the top amount spent is shared, provide all customers who spent this amount.

## Insights & Takeaways

Based on the queries I wrote, here are some of the analytical takeaways:
- **Revenue Hotspots:** By aggregating invoice totals geographically, I identified the top-performing countries and cities, showing exactly where to focus promotional events like a Music Festival.
- **Customer Value:** Complex joins allowed me to find the top spending customers globally and per country, which is critical for targeted loyalty programs.
- **Content Strategy:** I found that Rock is heavily represented in the dataset. By ranking genres and artists, the business can make data-driven decisions on which bands to invite for events and what music genres to license next.
- **Query Complexity:** The analysis scales from simple retrieval to advanced SQL techniques. I utilized Common Table Expressions (CTEs) and Window Functions like `RANK() OVER (PARTITION BY ...)` to solve complex, localized problems (like the top genre per country or the top customer per country).

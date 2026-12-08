# Restaurant Database (SQL)

A relational database for a restaurant, designed from scratch: the first ERD, normalisation to Third Normal Form, the relational mapping, and the SQL that creates the tables and answers questions about the data.

## What is in the repo

| File | What it is |
| --- | --- |
| `queries (2).sql` | The full script: CREATE TABLE statements, sample data, and five analysis queries |
| `Database_Project_Report (3).pdf` | The project report: entities, relationships, the normalisation steps and why each change was made |
| `ERD_after_normlazaion.png` | The ERD after normalisation |
| `Mapping_after_normla.pdf` | The mapping from the ERD to the relational tables |
| `Run query1_query2.png`, `Run query3_query4.png`, `Run query5.png` | Screenshots of the five queries and their results |

## Tables

| Table | What it holds |
| --- | --- |
| `Customer` | CustomerID, name, email, phone, password |
| `Staff` | StaffID, name, role, phone, optional Gmail |
| `Tables` | TableNumber and capacity |
| `Category` | CategoryID and category name |
| `MenuItem` | Menu item, image URL, optional description, price, category |
| `Reservation` | Customer, table, date, time and number of guests |
| `Order` | Customer, order date and total amount |
| `OrderItem` | Order, menu item and quantity |
| `Payment` | Order, payment method and optional payment status |

Relationships: one customer makes many reservations and many orders; a reservation belongs to one table; an order contains many order items; each order item points to one menu item; each menu item belongs to one category; an order is paid by a payment.

## Normalisation

- 1NF: every column holds a single value and every table has a primary key.
- 2NF: the order items were modelled with a composite key (order, menu item), so quantity depends on the whole key.
- 3NF: the price was removed from the order item rows, because price depends on the menu item and not on the order. That removed the transitive dependency and the duplicate price data.

The final script uses a surrogate `OrderItemID` key on `OrderItem` so each row can be referenced on its own.

## The five queries

1. Chocolate items sorted by price, high to low.
2. Sales statistics per menu category: order count, total sales, average, highest and lowest price.
3. Customers ordered by how many reservations they made, least to most.
4. The five highest value orders with the customer, date and item count.
5. A payment report for 15 to 20 May 2025, with the payment status translated to Paid, Pending Payment or Unknown.

## How to run it

The script uses MySQL syntax (backticks around table names). Open `queries (2).sql` in MySQL Workbench or run it with the MySQL command line client, then execute it in order: it creates the tables, inserts the sample rows, selects the contents of every table, then runs the five queries.

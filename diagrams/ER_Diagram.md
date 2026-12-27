# Little Lemon ER Diagram

```mermaid
erDiagram
    Customers ||--o{ Bookings : places
    Customers ||--o{ Orders : places
    Employees ||--o{ Bookings : serves
    Menu ||--o{ Orders : ordered_as

    Customers { varchar CustomerID PK
                 varchar CustomerName
                 varchar City
                 varchar Country }
    Employees { int EmployeeID PK
                 varchar Name
                 varchar Role }
    Menu { int MenuID PK
            varchar CourseName
            decimal Price }
    Bookings { int BookingID PK
                date BookingDate
                int TableNumber
                varchar CustomerID FK
                int EmployeeID FK }
    Orders { varchar OrderID PK
              date OrderDate
              varchar CustomerID FK
              int Quantity
              decimal Sales }
```

## Normalization
- 1NF: atomic attributes, no repeating groups
- 2NF: each table has single PK, no partial dependencies
- 3NF: no transitive dependencies — customer/menu/employee info isolated

# Contact Management System

A Windows Forms address book built with C#, ADO.NET, and SQL Server. Add a contact, update their details, or remove a record from the contact list.

![Contact editor showing a fictional contact, country selector, and photo controls](docs/contact-editor.png)

## Project overview

This simple Windows Forms project demonstrates how to use [**ADO.NET**](https://learn.microsoft.com/en-us/dotnet/framework/data/adonet/) to connect to a SQL Server database, execute queries, and handle data efficiently. The same principles apply to other relational databases.

The project focuses on writing optimized queries and performing common database operations. It also demonstrates how **3-tier architecture** helps organize larger applications by dividing responsibilities across three layers.

- **Presentation Layer** — Displays contacts and collects user input.
- **Business Layer** — Handles contact and country lookups and decides whether to add or update a contact.
- **Data Access Layer** — Opens database connections and executes parameterized SQL queries.

Separating these responsibilities makes code easier to reuse, helps applications scale, and supports security by keeping database access in one layer.

## Using the app

- Choose **Add New Contact** to enter a name, email, phone number, date of birth, country, and address.
- Select a row and right-click to **Edit** or **Delete** a contact.
- Choose **Set Image** to link a photo. Keep the file in place because the app stores its local path.

## Run from source

Use Windows with Visual Studio Community, the **.NET desktop development** workload, the **.NET Framework 4.8 targeting pack**, and SQL Server. SQL Server Express LocalDB also works.

1. Clone the repository or extract the ZIP archive.
2. In SQL Server Management Studio, connect to a fresh SQL Server instance with Windows Authentication. Run [database/setup.sql](database/setup.sql) with permission to create a database. It creates the ContactsDB schema and five countries. It stops if either application table already exists.
3. The app uses the default local SQL Server instance (.) with Windows Authentication. For another instance, set the CONTACTS_CONNECTION_STRING user environment variable before opening Visual Studio. For LocalDB, run this in PowerShell and restart Visual Studio.

   ~~~powershell
   [Environment]::SetEnvironmentVariable(
       "CONTACTS_CONNECTION_STRING",
       "Server=(localdb)\MSSQLLocalDB;Database=ContactsDB;Integrated Security=True;",
       "User"
   )
   ~~~

4. Open **ContactManagementSystem.sln**, set **ContactManagement.UI** as the startup project, and press **Ctrl+F5**.

The contact list starts empty. The screenshot uses fictional data.

## Three-tier architecture

| Project | Responsibility |
| --- | --- |
| ContactManagement.UI | Windows Forms screens and user interaction |
| ContactManagement.Business | Contact and country objects, lookups, and save operations |
| ContactManagement.DataAccess | SQL Server connections and parameterized ADO.NET queries |

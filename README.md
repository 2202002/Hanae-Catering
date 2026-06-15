# Hanae Catering

A Java web application for an online catering service — customers can browse products and catering packages, place orders, and manage their account, while an admin panel handles the catalog behind the scenes.

Built with **Java Servlets and JSP**, backed by a **MySQL** database, and structured as a classic NetBeans / Apache Ant web project.

---

## Features

- **Authentication and roles** — user registration, login/logout, and role-based access (customer / admin)
- **Catalog** — browse products (*proizvodi*) and catering packages (*paketi*) organized by category
- **Ordering** — order individual products or full packages, with an order confirmation step
- **Admin panel** — add and remove packages and manage the catalog
- **MySQL persistence** — all data (users, products, packages, orders) stored in a MySQL database

---

## Tech Stack

| Layer | Technology |
|-------|------------|
| Language | Java |
| Web | Jakarta/Java Servlets + JSP |
| Database | MySQL (JDBC, mysql-connector-java 8.0.28) |
| Build | Apache Ant (`build.xml`) |
| IDE | NetBeans |
| Server | Servlet container (e.g. Apache Tomcat) |

---

## Project Structure

```
Hanae/
├── build.xml                 # Ant build script
├── nbproject/                # NetBeans project configuration
├── src/
│   ├── conf/                 # MANIFEST.MF
│   └── java/
│       ├── database/         # DBKonekcija, DBUtil (MySQL connection helpers)
│       ├── modeli/           # Domain models: Korisnik, Proizvod, Paket, Narudzbina, Kategorija, Role
│       └── servleti/         # Servlets: Login, Logout, Registracija, Menu, Paket, ordering & admin
└── web/
    ├── *.jsp                 # Views: index, login, registracija, menu, paket, admin, order confirmations
    ├── META-INF/             # context.xml
    └── WEB-INF/lib/          # mysql-connector-java-8.0.28.jar
```

---

## Getting Started

### Prerequisites

- JDK (8 or newer)
- MySQL Server
- A servlet container such as Apache Tomcat
- NetBeans (recommended) or Apache Ant

### Setup

1. **Clone the repository**
   ```bash
   git clone https://github.com/2202002/Hanae-Catering.git
   ```

2. **Create the database**

   Create a MySQL database named `hanaebaza` and import your schema/tables into it.

3. **Configure the database connection**

   Open `Hanae/src/java/database/DBKonekcija.java` and update the credentials to match your MySQL setup:
   ```java
   private static final String URL =
       "jdbc:mysql://localhost:3306/hanaebaza?useUnicode=true&characterEncoding=UTF-8&serverTimezone=Europe/Belgrade";
   private static final String USER = "root";
   private static final String PASSWORD = "";
   ```

4. **Build and deploy**

   Open the project in NetBeans and run it (it will build with Ant and deploy to the configured server), or build a WAR with Ant and deploy it to Tomcat manually.

5. **Open the application**

   Navigate to the deployed context in your browser (e.g. `http://localhost:8080/Hanae`).

---

## Notes

- The MySQL connector (`mysql-connector-java-8.0.28.jar`) is bundled in `web/WEB-INF/lib/`.
- Database credentials are configured directly in `DBKonekcija.java`. For a production setup, move these to an external configuration file or environment variables.

---

## License

This project was developed for educational purposes. Add a license here if you plan to share or reuse the code.

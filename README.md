# Gadget Shop (Java EE)

A full-stack Java EE (JSP, Servlets, JSTL, JDBC) e-commerce web application backed by MySQL (`gadget_shop`), featuring product browsing, shopping cart, order management, user accounts, and an admin dashboard.

## Key Features
- **Storefront:** Product catalog, product details, and responsive UI (`home.jsp`, `products.jsp`, `product-detail.jsp`).
- **Shopping Cart & Orders:** Cart operations, checkout flow, order history, and order item views (`cart.jsp`, `orders.jsp`, `order-history.jsp`).
- **Authentication & Role Access:** User login/registration, admin login, and servlet filters (`AdminFilter`, `OrderFilter`).
- **Admin Panel:** Dashboard, product/image uploads, and user management (`admin-home.jsp`, `dashboard.jsp`, `users.jsp`).

## Screenshots & Presentation
- **Presentation Slides:** [gadget_shop_HT.pptx](gadget_shop_HT.pptx)

![Home](docs/screenshots/home.png)
![Product View](docs/screenshots/productview.png)
![Cart](docs/screenshots/productmanagement.png)
![Admin Dashboard](docs/screenshots/admin-dashboard.png)
![ER Diagram](docs/screenshots/er-diagram.png)


## Tech Stack
- **Backend:** Java EE (Servlets, JSP, JSTL, JDBC)
- **Frontend:** HTML, CSS, Bootstrap, JavaScript
- **Database:** MySQL (`schema.sql`)

## Local Setup
1. Create the database and import `schema.sql` into MySQL.
2. Configure database connection settings in `src/main/java/util/DBUtil.java` (avoid hardcoding production credentials).
3. Deploy the project on Apache Tomcat with the JARs in `src/main/webapp/WEB-INF/lib/`.

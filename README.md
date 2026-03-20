# 🏭 Rice Mill Management System
### Spring MVC + JSP + Hibernate + MySQL

---

## 📁 Project Structure

```
ricemill/
├── pom.xml
└── src/main/
    ├── java/com/ricemill/
    │   ├── controller/          ← Spring MVC Controllers
    │   │   ├── DashboardController.java
    │   │   ├── OrderController.java
    │   │   └── OtherControllers.java  (Stock, Billing, Reports, Settings, Login)
    │   ├── model/               ← Entity / Model classes
    │   │   ├── Order.java
    │   │   ├── StockEntry.java
    │   │   ├── User.java
    │   │   └── MillSettings.java
    │   ├── dao/                 ← Data Access Layer
    │   │   ├── OrderDAO.java + OrderDAOImpl.java
    │   │   ├── StockDAO.java
    │   │   └── UserAndSettingsDAO.java
    │   ├── service/             ← Business Logic Layer
    │   │   ├── OrderService.java
    │   │   └── AllServices.java (Stock, User, Settings, Report)
    │   └── interceptor/
    │       └── AuthInterceptor.java   ← Session login protection
    ├── resources/
    │   ├── applicationContext.xml     ← Hibernate + DataSource config
    │   ├── db.properties              ← DB credentials
    │   └── schema.sql                 ← MySQL schema + default data
    └── webapp/
        ├── index.jsp                  ← Redirects to /dashboard
        ├── static/css/style.css       ← All styles
        └── WEB-INF/
            ├── web.xml
            ├── dispatcher-servlet.xml
            └── views/
                ├── login.jsp
                ├── sidebar.jsp
                ├── dashboard/index.jsp
                ├── orders/list.jsp
                ├── orders/new.jsp
                ├── orders/view.jsp
                ├── stock/index.jsp
                ├── billing/index.jsp
                ├── reports/index.jsp
                └── settings/index.jsp
```

---

## ⚙️ Setup Instructions

### 1. Requirements
- Java 11+
- Maven 3.6+
- MySQL 8.0+
- Apache Tomcat 9+

### 2. Database Setup
```sql
-- Open MySQL and run:
source src/main/resources/schema.sql
```
This creates the `ricemill_db` database with all tables and default data.

### 3. Configure DB credentials
Edit `src/main/resources/db.properties`:
```properties
db.url=jdbc:mysql://localhost:3306/ricemill_db?useSSL=false&serverTimezone=Asia/Kolkata
db.username=root
db.password=YOUR_MYSQL_PASSWORD
```

### 4. Build the WAR
```bash
mvn clean package
```
Output: `target/ricemill.war`

### 5. Deploy to Tomcat
Copy `target/ricemill.war` to Tomcat's `webapps/` folder and start Tomcat.

### 6. Open in Browser
```
http://localhost:8080/ricemill
```

---

## 🔐 Default Login Credentials
| Username | Password |
|----------|----------|
| admin1   | admin123 |
| admin2   | admin123 |

> ⚠️ Change passwords after first login via Settings page!

---

## 📱 Modules

| Module | URL | Description |
|--------|-----|-------------|
| Dashboard | `/dashboard` | Today's overview |
| Orders | `/orders` | All customer orders |
| New Order | `/orders/new` | Create new order |
| Stock | `/stock` | Stock management |
| Billing | `/billing` | Payments & dues |
| Reports | `/reports` | Daily/Monthly/Customer reports |
| Settings | `/settings` | Rates, users, mill info |

---

## 🔄 Order Status Flow
```
RECEIVED → STEAMING → MILLING → READY → DELIVERED
```

## 📦 Products Tracked
- Raw Rice (Un-steamed)
- Steamed & Milled Rice
- Mirchi Powder (Milakai Thool)
- Malli Powder (Malli Thool)
- Thavootu (Bran/Husk)

# Bus Ticket Reservation System

A comprehensive web application for bus ticket reservation built with Java, JDBC, and HTML/CSS/JavaScript.

## Features

- **Search Buses**: Search for available bus routes between cities
- **Book Tickets**: Book bus tickets with passenger details and seat selection
- **View Bookings**: View and manage existing bookings
- **Cancel Bookings**: Cancel confirmed bookings
- **Real-time Availability**: Check seat availability for specific dates
- **Modern UI**: Responsive and user-friendly interface

## Technology Stack

- **Backend**: Java 11, Servlets, JDBC
- **Database**: MySQL 8.0
- **Frontend**: HTML5, CSS3, JavaScript, JSP
- **Build Tool**: Maven
- **Server**: Apache Tomcat (or any servlet container)

## Prerequisites

- Java 11 or higher
- MySQL 8.0 or higher
- Apache Tomcat 9.0 or higher
- Maven 3.6 or higher

## Installation & Setup

### 1. Database Setup

1. Install MySQL and create a database:
```sql
CREATE DATABASE bus_reservation;
```

2. Run the SQL script to create tables and insert sample data:
```bash
mysql -u root -p bus_reservation < database_schema.sql
```

3. Update database credentials in `src/main/java/com/busticket/config/DatabaseConfig.java`:
```java
private static final String URL = "jdbc:mysql://localhost:3306/bus_reservation";
private static final String USERNAME = "your_username";
private static final String PASSWORD = "your_password";
```

### 2. Build and Deploy

1. Clone or download the project
2. Build the project:
```bash
mvn clean package
```

3. Deploy the generated WAR file to your Tomcat server:
```bash
cp target/bus-reservation-system-1.0.0.war $TOMCAT_HOME/webapps/
```

4. Start Tomcat server

### 3. Access the Application

Open your browser and navigate to:
```
http://localhost:8080/bus-reservation-system-1.0.0/
```

## Project Structure

```
src/
├── main/
│   ├── java/
│   │   └── com/busticket/
│   │       ├── config/
│   │       │   └── DatabaseConfig.java
│   │       ├── model/
│   │       │   ├── Bus.java
│   │       │   ├── Route.java
│   │       │   └── Booking.java
│   │       ├── dao/
│   │       │   ├── RouteDAO.java
│   │       │   └── BookingDAO.java
│   │       └── servlet/
│   │           ├── SearchServlet.java
│   │           └── BookingServlet.java
│   └── webapp/
│       ├── WEB-INF/
│       │   └── web.xml
│       ├── css/
│       │   └── style.css
│       ├── index.jsp
│       ├── search.jsp
│       ├── booking.jsp
│       ├── booking-confirmation.jsp
│       ├── mybookings.jsp
│       └── error.jsp
├── database_schema.sql
└── pom.xml
```

## Database Schema

### Tables

1. **buses**: Stores bus information
   - bus_id (Primary Key)
   - bus_number, bus_name, total_seats, bus_type
   - is_active flag

2. **routes**: Stores route information
   - route_id (Primary Key)
   - source, destination, departure_time, arrival_time
   - fare, bus_id (Foreign Key)
   - is_active flag

3. **bookings**: Stores booking information
   - booking_id (Primary Key)
   - passenger details (name, email, phone)
   - route_id (Foreign Key), travel_date
   - number_of_seats, total_fare, seat_numbers
   - booking_status, booking_date

## Usage

### Search for Buses
1. Navigate to the home page
2. Select source and destination cities
3. Click "Search Buses"
4. View available routes with departure/arrival times and fares

### Book a Ticket
1. From search results, click "Book Now" on desired route
2. Fill in passenger details
3. Select travel date and number of seats
4. Optionally specify seat numbers
5. Review total fare and confirm booking

### View Bookings
1. Click "My Bookings" on the home page
2. Enter your email address
3. View all your bookings with details
4. Cancel bookings if needed

## API Endpoints

- `GET /search` - Search for bus routes
- `GET /booking?action=book&routeId={id}` - Book a ticket
- `POST /booking?action=create` - Create a new booking
- `GET /booking?action=view&email={email}` - View bookings by email
- `POST /booking?action=cancel` - Cancel a booking

## Configuration

### Database Configuration
Update `DatabaseConfig.java` with your MySQL credentials:
```java
private static final String URL = "jdbc:mysql://localhost:3306/bus_reservation";
private static final String USERNAME = "your_username";
private static final String PASSWORD = "your_password";
```

### Maven Configuration
The project uses Maven for dependency management. Key dependencies:
- Servlet API 4.0.1
- MySQL Connector 8.0.33
- JSTL 1.2
- Jackson for JSON processing

## Features Implemented

✅ **Search Functionality**: Search buses by source and destination
✅ **Booking System**: Complete booking flow with validation
✅ **Seat Management**: Track available seats and seat numbers
✅ **Booking Management**: View and cancel bookings
✅ **Responsive Design**: Mobile-friendly interface
✅ **Error Handling**: Comprehensive error handling and user feedback
✅ **Data Validation**: Client and server-side validation
✅ **Modern UI**: Clean, professional design with CSS animations

## Future Enhancements

- User authentication and registration
- Payment gateway integration
- Email notifications
- Admin panel for route management
- Real-time seat availability updates
- Mobile app integration
- Advanced search filters (date, time, bus type)
- Booking history and analytics

## Troubleshooting

### Common Issues

1. **Database Connection Error**
   - Verify MySQL is running
   - Check database credentials in DatabaseConfig.java
   - Ensure database and tables exist

2. **404 Error on Servlets**
   - Verify web.xml configuration
   - Check servlet annotations
   - Ensure proper deployment

3. **Build Errors**
   - Verify Java version (11+)
   - Check Maven installation
   - Run `mvn clean install`

## License

This project is open source and available under the MIT License.

## Support

For support or questions, please contact the development team.















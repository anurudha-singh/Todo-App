# Spring Boot TODO Backend with JWT Authentication

## API Documentation

This is a comprehensive Spring Boot backend application that provides TODO management with JWT-based authentication.

## Features Implemented

✅ **Authentication & Authorization**
- User registration with encrypted passwords
- JWT-based stateless authentication
- Role-based access control (USER, ADMIN)
- Secure password encoding with BCrypt

✅ **TODO Management**
- Create, read, update, delete todos
- User-specific todo isolation
- Validation for required fields

✅ **Security Configuration**
- JWT token generation and validation
- Protected endpoints requiring authentication
- Custom JWT authentication filter
- Stateless session management

✅ **Database Integration**
- JPA/Hibernate with H2 database (development)
- Entity relationships (User -> Todos)
- Automatic schema generation

## API Endpoints

### Authentication Endpoints

#### Register User
```http
POST /auth/register
Content-Type: application/json

{
    "username": "testuser",
    "password": "password123"
}
```

#### Login User
```http
POST /auth/login
Content-Type: application/json

{
    "username": "testuser", 
    "password": "password123"
}
```

Response:
```json
{
    "token": "eyJhbGciOiJIUzI1NiJ9...",
    "type": "Bearer"
}
```

### TODO Endpoints (Require Authentication)

#### Get All Todos
```http
GET /todos
Authorization: Bearer <your-jwt-token>
```

#### Get Todo by ID
```http
GET /todos/{id}
Authorization: Bearer <your-jwt-token>
```

#### Create Todo
```http
POST /todos
Authorization: Bearer <your-jwt-token>
Content-Type: application/json

{
    "title": "Learn Spring Boot",
    "completed": false
}
```

#### Update Todo
```http
PUT /todos/{id}
Authorization: Bearer <your-jwt-token>
Content-Type: application/json

{
    "title": "Learn Spring Boot - Updated",
    "completed": true
}
```

#### Delete Todo
```http
DELETE /todos/{id}
Authorization: Bearer <your-jwt-token>
```

## Testing the Application

### 1. Start the Application
```bash
./gradlew bootRun
```

### 2. Register a New User
```bash
curl -X POST http://localhost:8080/auth/register \
  -H "Content-Type: application/json" \
  -d '{"username":"testuser","password":"password123"}'
```

### 3. Login to Get JWT Token
```bash
curl -X POST http://localhost:8080/auth/login \
  -H "Content-Type: application/json" \
  -d '{"username":"testuser","password":"password123"}'
```

### 4. Use JWT Token for TODO Operations
```bash
# Create a todo
curl -X POST http://localhost:8080/todos \
  -H "Authorization: Bearer YOUR_JWT_TOKEN" \
  -H "Content-Type: application/json" \
  -d '{"title":"Learn Spring Boot","completed":false}'

# Get all todos
curl -X GET http://localhost:8080/todos \
  -H "Authorization: Bearer YOUR_JWT_TOKEN"
```

## Database Access

- **H2 Console**: http://localhost:8080/h2-console
- **JDBC URL**: jdbc:h2:mem:testdb
- **Username**: sa
- **Password**: (empty)

## Architecture

### Project Structure
```
src/main/java/com/example/anurudh/
├── controller/          # REST Controllers
│   ├── AuthController.java
│   └── TodoController.java
├── service/            # Business Logic
│   └── TodoService.java
├── repository/         # Data Access Layer
│   ├── UserRepository.java
│   └── TodoRepository.java
├── model/             # Entity Classes
│   ├── User.java
│   ├── Todo.java
│   └── Role.java
├── security/          # Security Components
│   ├── JwtUtil.java
│   ├── JwtAuthenticationFilter.java
│   └── CustomUserDetailsService.java
├── config/           # Configuration Classes
│   ├── SecurityConfig.java
│   └── PasswordConfig.java
└── dto/             # Data Transfer Objects
    ├── AuthRequest.java
    ├── RegisterRequest.java
    ├── AuthResponse.java
    └── TodoRequest.java
```

### Security Flow
1. User registers/logs in via `/auth` endpoints
2. Server validates credentials and generates JWT token
3. Client sends JWT token in `Authorization: Bearer <token>` header
4. `JwtAuthenticationFilter` intercepts requests and validates tokens
5. Authenticated requests can access protected `/todos` endpoints

## Technology Stack

- **Framework**: Spring Boot 4.0.0
- **Security**: Spring Security with JWT
- **Database**: H2 (In-memory for development)
- **ORM**: JPA/Hibernate
- **Build Tool**: Gradle
- **Java Version**: 21

## Configuration

Key configuration properties in `application.properties`:

```properties
# JWT Configuration
jwt.secret=mySecretKey123456789012345678901234567890123456789012345678901234567890
jwt.expiration=86400000

# Database Configuration
spring.datasource.url=jdbc:h2:mem:testdb
spring.jpa.hibernate.ddl-auto=create-drop
spring.h2.console.enabled=true
```

## Next Steps / Enhancements

- [ ] Refresh token implementation
- [ ] Email verification for registration
- [ ] Password reset functionality
- [ ] Rate limiting for API endpoints
- [ ] API documentation with Swagger/OpenAPI
- [ ] Docker containerization
- [ ] Production database configuration (PostgreSQL/MySQL)
- [ ] Unit and integration tests
- [ ] Logging and monitoring
- [ ] Deployment configuration for cloud platforms

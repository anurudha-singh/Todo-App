# 🚀 Spring Boot TODO Backend with JWT Authentication

A production-grade Spring Boot REST API for TODO management with comprehensive JWT-based authentication and authorization.

## ✨ Features

- **🔐 JWT Authentication**: Stateless authentication with JSON Web Tokens
- **👤 User Management**: Registration, login with encrypted passwords
- **📝 TODO Operations**: Complete CRUD operations for todos
- **🛡️ Security**: Role-based access control, protected endpoints
- **🗄️ Database Integration**: JPA/Hibernate with H2 database
- **📊 User Isolation**: Each user can only access their own todos
- **✅ Validation**: Input validation on all endpoints
- **🔧 Production Ready**: Proper error handling and response structure

## 🏗️ Architecture

### Project Structure
```
src/main/java/com/example/anurudh/
├── 🎯 controller/          # REST API Controllers
│   ├── AuthController.java     # Authentication endpoints
│   └── TodoController.java     # TODO CRUD endpoints
├── 🔧 service/             # Business Logic Layer
│   └── TodoService.java        # TODO business operations
├── 💾 repository/          # Data Access Layer
│   ├── UserRepository.java     # User data operations
│   └── TodoRepository.java     # TODO data operations
├── 📦 model/              # Entity Classes
│   ├── User.java              # User entity with UserDetails
│   ├── Todo.java              # TODO entity
│   └── Role.java              # User roles enum
├── 🔒 security/           # Security Components
│   ├── JwtUtil.java           # JWT token operations
│   ├── JwtAuthenticationFilter.java  # JWT request filter
│   └── CustomUserDetailsService.java # User loading service
├── ⚙️ config/             # Configuration Classes
│   ├── SecurityConfig.java     # Security configuration
│   └── PasswordConfig.java     # Password encoding config
└── 📋 dto/               # Data Transfer Objects
    ├── AuthRequest.java       # Login request DTO
    ├── RegisterRequest.java   # Registration request DTO
    ├── AuthResponse.java      # Authentication response DTO
    └── TodoRequest.java       # TODO request DTO
```

## 🚀 Quick Start

### Prerequisites
- Java 21
- Gradle 9.2.1
- Git

### 1. Clone and Setup
```bash
git clone <your-repository>
cd anurudh
```

### 2. Run the Application
```bash
./gradlew bootRun
```

The application will start on `http://localhost:8080`

### 3. Access H2 Database Console
- URL: http://localhost:8080/h2-console
- JDBC URL: `jdbc:h2:mem:testdb`
- Username: `sa`
- Password: (empty)

## 📡 API Endpoints

### 🔐 Authentication Endpoints

#### Register User
```http
POST /auth/register
Content-Type: application/json

{
    "username": "john_doe",
    "password": "securePassword123"
}
```

**Response:**
```json
"User registered successfully!"
```

#### Login User
```http
POST /auth/login
Content-Type: application/json

{
    "username": "john_doe",
    "password": "securePassword123"
}
```

**Response:**
```json
{
    "token": "eyJhbGciOiJIUzI1NiJ9...",
    "type": "Bearer"
}
```

### 📝 TODO Endpoints (Authenticated)

All TODO endpoints require JWT token in Authorization header:
```
Authorization: Bearer <your-jwt-token>
```

#### Get All Todos
```http
GET /todos
```

#### Get Todo by ID
```http
GET /todos/{id}
```

#### Create Todo
```http
POST /todos
Content-Type: application/json

{
    "title": "Complete Spring Boot project",
    "completed": false
}
```

#### Update Todo
```http
PUT /todos/{id}
Content-Type: application/json

{
    "title": "Complete Spring Boot project - DONE",
    "completed": true
}
```

#### Delete Todo
```http
DELETE /todos/{id}
```

## 🧪 Testing

### Automated Test Script
Run the comprehensive test script:
```bash
./test-api.sh
```

### Manual Testing with cURL

1. **Register a user:**
```bash
curl -X POST http://localhost:8080/auth/register \
  -H "Content-Type: application/json" \
  -d '{"username":"testuser","password":"password123"}'
```

2. **Login and get token:**
```bash
curl -X POST http://localhost:8080/auth/login \
  -H "Content-Type: application/json" \
  -d '{"username":"testuser","password":"password123"}'
```

3. **Create a todo (replace YOUR_JWT_TOKEN):**
```bash
curl -X POST http://localhost:8080/todos \
  -H "Authorization: Bearer YOUR_JWT_TOKEN" \
  -H "Content-Type: application/json" \
  -d '{"title":"Learn Spring Boot","completed":false}'
```

### Postman Collection
Import `postman-collection.json` into Postman for GUI-based testing.

## 🔧 Configuration

### Application Properties
```properties
# JWT Configuration
jwt.secret=mySecretKey123456789012345678901234567890123456789012345678901234567890
jwt.expiration=86400000  # 24 hours in milliseconds

# Database Configuration (H2)
spring.datasource.url=jdbc:h2:mem:testdb
spring.datasource.username=sa
spring.datasource.password=
spring.h2.console.enabled=true

# JPA Configuration
spring.jpa.hibernate.ddl-auto=create-drop
spring.jpa.show-sql=true
```

## 🛡️ Security Features

### JWT Token Security
- **Stateless Authentication**: No server-side session storage
- **Token Expiration**: Configurable token lifetime (24 hours default)
- **Secure Headers**: Tokens passed via Authorization header
- **Role-based Access**: User roles embedded in JWT claims

### Password Security
- **BCrypt Encryption**: Industry-standard password hashing
- **Salt Generation**: Automatic salt generation for each password
- **No Plain Text**: Passwords never stored in plain text

### API Security
- **Protected Endpoints**: All TODO endpoints require authentication
- **User Isolation**: Users can only access their own data
- **Input Validation**: Request validation on all endpoints
- **CORS Configuration**: Cross-origin requests properly configured

## 🎯 Security Flow

1. **Registration**: User provides username/password → Password encrypted with BCrypt → User saved with ROLE_USER
2. **Login**: Credentials validated → JWT token generated with user info and roles → Token returned to client
3. **API Access**: Client sends JWT in Authorization header → `JwtAuthenticationFilter` validates token → User authenticated in SecurityContext → Request processed
4. **Data Access**: Each TODO operation checks user ownership → Only user's own todos accessible

## 💾 Database Schema

### Users Table
```sql
CREATE TABLE users (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    username VARCHAR(255) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL
);
```

### User Roles Table
```sql
CREATE TABLE user_roles (
    user_id BIGINT NOT NULL,
    roles VARCHAR(255),
    FOREIGN KEY (user_id) REFERENCES users(id)
);
```

### Todos Table
```sql
CREATE TABLE todos (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(255) NOT NULL,
    completed BOOLEAN NOT NULL,
    user_id BIGINT,
    FOREIGN KEY (user_id) REFERENCES users(id)
);
```

## 🔍 Error Handling

### Common HTTP Status Codes
- `200 OK` - Successful requests
- `201 Created` - Resource created successfully
- `400 Bad Request` - Validation errors or invalid input
- `401 Unauthorized` - Missing or invalid JWT token
- `403 Forbidden` - Valid token but insufficient permissions
- `404 Not Found` - Resource not found or not owned by user
- `500 Internal Server Error` - Server-side errors

### Sample Error Responses
```json
{
    "timestamp": "2025-11-28T14:30:45.123+00:00",
    "status": 401,
    "error": "Unauthorized",
    "message": "JWT token is expired",
    "path": "/todos"
}
```

## 📋 Technology Stack

- **Framework**: Spring Boot 4.0.0
- **Security**: Spring Security 6.x with JWT
- **Database**: H2 (Development) / PostgreSQL (Production)
- **ORM**: Spring Data JPA with Hibernate
- **Build Tool**: Gradle 9.2.1
- **Java Version**: 21
- **JWT Library**: jjwt 0.11.5

## 🚀 Deployment

### Production Considerations

1. **Database**: Replace H2 with PostgreSQL/MySQL
```properties
spring.datasource.url=jdbc:postgresql://localhost:5432/todoapp
spring.datasource.username=${DB_USERNAME}
spring.datasource.password=${DB_PASSWORD}
spring.jpa.hibernate.ddl-auto=validate
```

2. **JWT Secret**: Use environment variable
```properties
jwt.secret=${JWT_SECRET:fallback-secret-key}
```

3. **HTTPS**: Enable SSL/TLS in production
4. **Logging**: Configure appropriate logging levels
5. **Monitoring**: Add actuator endpoints for health checks

## 🔮 Future Enhancements

- [ ] **Refresh Tokens**: Implement token refresh mechanism
- [ ] **Email Verification**: Email confirmation for registration
- [ ] **Password Reset**: Forgot password functionality
- [ ] **Role Management**: Admin panel for user management
- [ ] **Rate Limiting**: API rate limiting and throttling
- [ ] **Swagger Documentation**: OpenAPI 3.0 documentation
- [ ] **Unit Tests**: Comprehensive test coverage
- [ ] **Integration Tests**: End-to-end testing
- [ ] **Docker Support**: Containerization with Docker
- [ ] **CI/CD Pipeline**: GitHub Actions workflow
- [ ] **Monitoring**: Application performance monitoring
- [ ] **Caching**: Redis caching for improved performance

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add some amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 🙏 Acknowledgments

- Spring Boot team for the amazing framework
- JWT.io for JWT implementation guidance
- Spring Security documentation and community

---

**Made with ❤️ and Spring Boot**

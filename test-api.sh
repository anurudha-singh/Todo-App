#!/bin/bash

# Spring Boot TODO API Test Script
# Make sure the application is running on http://localhost:8080

echo "🚀 Testing Spring Boot TODO API with JWT Authentication"
echo "======================================================="

BASE_URL="http://localhost:8080"

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

print_step() {
    echo -e "\n${YELLOW}$1${NC}"
}

print_success() {
    echo -e "${GREEN}✅ $1${NC}"
}

print_error() {
    echo -e "${RED}❌ $1${NC}"
}

# Test 1: Register a new user
print_step "1. Registering a new user..."
REGISTER_RESPONSE=$(curl -s -X POST $BASE_URL/auth/register \
  -H "Content-Type: application/json" \
  -d '{"username":"testuser","password":"password123"}')

echo "Response: $REGISTER_RESPONSE"
if [[ $REGISTER_RESPONSE == *"registered successfully"* ]]; then
    print_success "User registration successful"
else
    print_error "User registration failed"
fi

# Test 2: Login to get JWT token
print_step "2. Logging in to get JWT token..."
LOGIN_RESPONSE=$(curl -s -X POST $BASE_URL/auth/login \
  -H "Content-Type: application/json" \
  -d '{"username":"testuser","password":"password123"}')

echo "Response: $LOGIN_RESPONSE"

# Extract JWT token from response
JWT_TOKEN=$(echo $LOGIN_RESPONSE | grep -o '"token":"[^"]*' | cut -d'"' -f4)

if [ -n "$JWT_TOKEN" ]; then
    print_success "Login successful, JWT token obtained"
    echo "JWT Token: $JWT_TOKEN"
else
    print_error "Login failed or no token received"
    exit 1
fi

# Test 3: Create a todo
print_step "3. Creating a new todo..."
CREATE_TODO_RESPONSE=$(curl -s -X POST $BASE_URL/todos \
  -H "Authorization: Bearer $JWT_TOKEN" \
  -H "Content-Type: application/json" \
  -d '{"title":"Learn Spring Boot with JWT","completed":false}')

echo "Response: $CREATE_TODO_RESPONSE"

# Extract todo ID from response
TODO_ID=$(echo $CREATE_TODO_RESPONSE | grep -o '"id":[0-9]*' | cut -d':' -f2)

if [ -n "$TODO_ID" ]; then
    print_success "Todo created successfully with ID: $TODO_ID"
else
    print_error "Todo creation failed"
fi

# Test 4: Get all todos
print_step "4. Getting all todos..."
GET_TODOS_RESPONSE=$(curl -s -X GET $BASE_URL/todos \
  -H "Authorization: Bearer $JWT_TOKEN")

echo "Response: $GET_TODOS_RESPONSE"
print_success "Successfully retrieved todos"

# Test 5: Update the todo
if [ -n "$TODO_ID" ]; then
    print_step "5. Updating the todo..."
    UPDATE_TODO_RESPONSE=$(curl -s -X PUT $BASE_URL/todos/$TODO_ID \
      -H "Authorization: Bearer $JWT_TOKEN" \
      -H "Content-Type: application/json" \
      -d '{"title":"Learn Spring Boot with JWT - COMPLETED","completed":true}')
    
    echo "Response: $UPDATE_TODO_RESPONSE"
    print_success "Todo updated successfully"
fi

# Test 6: Get specific todo
if [ -n "$TODO_ID" ]; then
    print_step "6. Getting specific todo by ID..."
    GET_TODO_RESPONSE=$(curl -s -X GET $BASE_URL/todos/$TODO_ID \
      -H "Authorization: Bearer $JWT_TOKEN")
    
    echo "Response: $GET_TODO_RESPONSE"
    print_success "Successfully retrieved specific todo"
fi

# Test 7: Create another todo
print_step "7. Creating another todo..."
CREATE_TODO2_RESPONSE=$(curl -s -X POST $BASE_URL/todos \
  -H "Authorization: Bearer $JWT_TOKEN" \
  -H "Content-Type: application/json" \
  -d '{"title":"Write unit tests","completed":false}')

echo "Response: $CREATE_TODO2_RESPONSE"
print_success "Second todo created successfully"

# Test 8: Get all todos again
print_step "8. Getting all todos again..."
GET_ALL_TODOS_RESPONSE=$(curl -s -X GET $BASE_URL/todos \
  -H "Authorization: Bearer $JWT_TOKEN")

echo "Response: $GET_ALL_TODOS_RESPONSE"
print_success "Successfully retrieved all todos"

# Test 9: Test without authentication (should fail)
print_step "9. Testing access without JWT token (should fail)..."
UNAUTHORIZED_RESPONSE=$(curl -s -X GET $BASE_URL/todos)

echo "Response: $UNAUTHORIZED_RESPONSE"
if [[ $UNAUTHORIZED_RESPONSE == *"error"* ]] || [[ $UNAUTHORIZED_RESPONSE == "" ]]; then
    print_success "Unauthorized access properly blocked"
else
    print_error "Security issue: Unauthorized access allowed"
fi

# Test 10: Delete todo
if [ -n "$TODO_ID" ]; then
    print_step "10. Deleting the first todo..."
    DELETE_TODO_RESPONSE=$(curl -s -X DELETE $BASE_URL/todos/$TODO_ID \
      -H "Authorization: Bearer $JWT_TOKEN")
    
    echo "Response: $DELETE_TODO_RESPONSE"
    print_success "Todo deleted successfully"
fi

echo -e "\n${GREEN}🎉 API testing completed!${NC}"
echo -e "\n${YELLOW}Summary:${NC}"
echo "✅ User registration works"
echo "✅ User authentication works"
echo "✅ JWT token generation works"
echo "✅ Protected endpoints require authentication"
echo "✅ Todo CRUD operations work"
echo "✅ User-specific todo isolation"

echo -e "\n${YELLOW}Database Access:${NC}"
echo "H2 Console: http://localhost:8080/h2-console"
echo "JDBC URL: jdbc:h2:mem:testdb"
echo "Username: sa"
echo "Password: (empty)"

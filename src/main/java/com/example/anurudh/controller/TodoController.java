package com.example.anurudh.controller;

import com.example.anurudh.dto.TodoRequest;
import com.example.anurudh.model.Todo;
import com.example.anurudh.model.User;
import com.example.anurudh.service.TodoService;
import jakarta.validation.Valid;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.security.core.Authentication;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Optional;

@RestController
@RequestMapping("/todos")
@CrossOrigin(origins = "*")
public class TodoController {

    @Autowired
    private TodoService todoService;

    private User getCurrentUser() {
        Authentication authentication = SecurityContextHolder.getContext().getAuthentication();
        return (User) authentication.getPrincipal();
    }

    @GetMapping
    public ResponseEntity<List<Todo>> getAllTodos() {
        User currentUser = getCurrentUser();
        List<Todo> todos = todoService.getAllTodosByUser(currentUser);
        return ResponseEntity.ok(todos);
    }

    @GetMapping("/{id}")
    public ResponseEntity<Todo> getTodoById(@PathVariable Long id) {
        User currentUser = getCurrentUser();
        Optional<Todo> todo = todoService.getTodoById(id, currentUser);
        return todo.map(ResponseEntity::ok)
                  .orElse(ResponseEntity.notFound().build());
    }

    @PostMapping
    public ResponseEntity<Todo> createTodo(@Valid @RequestBody TodoRequest todoRequest) {
        User currentUser = getCurrentUser();
        Todo createdTodo = todoService.createTodo(todoRequest, currentUser);
        return ResponseEntity.ok(createdTodo);
    }

    @PutMapping("/{id}")
    public ResponseEntity<Todo> updateTodo(@PathVariable Long id, 
                                          @Valid @RequestBody TodoRequest todoRequest) {
        User currentUser = getCurrentUser();
        Optional<Todo> updatedTodo = todoService.updateTodo(id, todoRequest, currentUser);
        return updatedTodo.map(ResponseEntity::ok)
                         .orElse(ResponseEntity.notFound().build());
    }

    @DeleteMapping("/{id}")
    public ResponseEntity<?> deleteTodo(@PathVariable Long id) {
        User currentUser = getCurrentUser();
        boolean deleted = todoService.deleteTodo(id, currentUser);
        if (deleted) {
            return ResponseEntity.ok("Todo deleted successfully!");
        } else {
            return ResponseEntity.notFound().build();
        }
    }
}

package com.example.anurudh.service;
import com.example.anurudh.dto.TodoRequest;
import com.example.anurudh.model.Todo;
import com.example.anurudh.model.User;
import com.example.anurudh.repository.TodoRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Optional;

@Service
public class TodoService {

    @Autowired
    private TodoRepository todoRepository;

    public List<Todo> getAllTodosByUser(User user) {
        return todoRepository.findByUser(user);
    }

    public Optional<Todo> getTodoById(Long id, User user) {
        return todoRepository.findByIdAndUser(id, user);
    }

    public Todo createTodo(TodoRequest todoRequest, User user) {
        Todo todo = new Todo();
        todo.setTitle(todoRequest.getTitle());
        todo.setCompleted(todoRequest.getCompleted());
        todo.setUser(user);
        return todoRepository.save(todo);
    }

    public Optional<Todo> updateTodo(Long id, TodoRequest todoRequest, User user) {
        Optional<Todo> existingTodo = todoRepository.findByIdAndUser(id, user);
        if (existingTodo.isPresent()) {
            Todo todo = existingTodo.get();
            todo.setTitle(todoRequest.getTitle());
            todo.setCompleted(todoRequest.getCompleted());
            return Optional.of(todoRepository.save(todo));
        }
        return Optional.empty();
    }

    public boolean deleteTodo(Long id, User user) {
        Optional<Todo> todo = todoRepository.findByIdAndUser(id, user);
        if (todo.isPresent()) {
            todoRepository.delete(todo.get());
            return true;
        }
        return false;
    }
}

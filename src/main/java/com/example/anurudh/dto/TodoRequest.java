package com.example.anurudh.dto;

import lombok.Data;
import jakarta.validation.constraints.NotBlank;

@Data
public class TodoRequest {
    
    @NotBlank(message = "Title is required")
    private String title;
    
    private Boolean completed = false;
}

package com.example.anurudh;
import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;

@SpringBootApplication
public class AnurudhApplication {

	public static void main(String[] args) {
		SpringApplication.run(AnurudhApplication.class, args);
		System.out.println("🚀 Spring Boot TODO Backend with JWT Authentication is running!");
		System.out.println("📍 Server running on: http://localhost:8080");
		System.out.println("🔐 Auth endpoints: /auth/register, /auth/login");
		System.out.println("📝 TODO endpoints: /todos (requires JWT token)");
		System.out.println("💾 H2 Console: http://localhost:8080/h2-console");
	}

}

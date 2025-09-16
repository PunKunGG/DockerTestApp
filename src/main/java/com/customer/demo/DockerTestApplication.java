package com.customer.demo;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RestController;

@SpringBootApplication
@RestController
public class DockerTestApplication {
	
	@GetMapping("/")
	public String hello() {
		return "Hello from Spring Boot + Docker!";
	}
	
	public static void main(String[] args) {
		SpringApplication.run(DockerTestApplication.class, args);
		
		System.out.println("=== Spring Ready !!! ===");
	}

}

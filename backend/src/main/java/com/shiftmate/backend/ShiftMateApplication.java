package com.shiftmate.backend;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.boot.autoconfigure.security.servlet.UserDetailsServiceAutoConfiguration;

// Do not create or print Spring Boot's generated default login credentials.
// The real authentication configuration belongs to REQ-101/102.
@SpringBootApplication(exclude = UserDetailsServiceAutoConfiguration.class)
public class ShiftMateApplication {

    public static void main(String[] args) {
        SpringApplication.run(ShiftMateApplication.class, args);
    }
}

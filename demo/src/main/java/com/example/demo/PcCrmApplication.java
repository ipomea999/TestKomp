package com.example.demo;

import com.example.demo.model.Component;
import com.example.demo.repository.ComponentRepository;
import org.springframework.boot.CommandLineRunner;
import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.context.annotation.Bean;

@SpringBootApplication
public class PcCrmApplication {

    public static void main(String[] args) {
        SpringApplication.run(PcCrmApplication.class, args);
    }

    @Bean
    public CommandLineRunner initData(ComponentRepository repository) {
        return args -> {
            repository.save(new Component(null, "Intel Core i5-12400F", "CPU", 12000.0, 10));
            repository.save(new Component(null, "NVIDIA RTX 4060", "GPU", 35000.0, 5));
            repository.save(new Component(null, "Kingston FURY 16GB", "RAM", 4500.0, 20));
            repository.save(new Component(null, "Crucial 1TB NVMe", "SSD", 6000.0, 15));
        };
    }
}
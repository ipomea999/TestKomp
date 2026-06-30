package com.example.demo.controller;

import com.example.demo.dto.OrderRequest;
import com.example.demo.model.*;
import com.example.demo.service.CrmService;
import lombok.RequiredArgsConstructor;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api")
@RequiredArgsConstructor
public class CrmController {

    private final CrmService crmService;

    @GetMapping("/components")
    public List<Component> getComponents() {
        return crmService.getAllComponents();
    }

    @PostMapping("/components")
    public Component addComponent(@RequestBody Component component) {
        return crmService.addComponent(component);
    }

    @GetMapping("/orders")
    public List<Order> getOrders() {
        return crmService.getAllOrders();
    }

    @PostMapping("/orders")
    public Order createOrder(@RequestBody OrderRequest request) {
        return crmService.createOrder(request);
    }

    @PatchMapping("/orders/{id}/status")
    public Order updateStatus(@PathVariable Long id, @RequestParam OrderStatus status) {
        return crmService.updateOrderStatus(id, status);
    }
}
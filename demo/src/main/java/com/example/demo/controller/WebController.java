package com.example.demo.controller;

import com.example.demo.model.OrderStatus;
import com.example.demo.service.CrmService;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@Controller
@RequiredArgsConstructor
public class WebController {

    private final CrmService crmService;

    @GetMapping("/")
    public String index(Model model) {
        model.addAttribute("components", crmService.getAllComponents());
        model.addAttribute("orders", crmService.getAllOrders());
        model.addAttribute("statuses", OrderStatus.values());
        return "index";
    }

    @PostMapping("/orders/create")
    public String createOrder(@RequestParam String customerName,
                              @RequestParam String customerPhone,
                              @RequestParam String customerEmail,
                              @RequestParam String comment,
                              @RequestParam(value = "componentIds", required = false) List<Long> componentIds) {
        if (componentIds != null && !componentIds.isEmpty()) {
            com.example.demo.dto.OrderRequest request = new com.example.demo.dto.OrderRequest();
            request.setCustomerName(customerName);
            request.setCustomerPhone(customerPhone);
            request.setCustomerEmail(customerEmail);
            request.setComment(comment);
            request.setComponentIds(componentIds);
            crmService.createOrder(request);
        }
        return "redirect:/";
    }

    @PostMapping("/orders/{id}/status")
    public String updateStatus(@PathVariable Long id, @RequestParam OrderStatus status) {
        crmService.updateOrderStatus(id, status);
        return "redirect:/";
    }
}
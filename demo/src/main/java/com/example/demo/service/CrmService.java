package com.example.demo.service;

import com.example.demo.dto.OrderRequest;
import com.example.demo.model.*;
import com.example.demo.repository.*;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

@Service
@RequiredArgsConstructor
public class CrmService {

    private final ComponentRepository componentRepository;
    private final OrderRepository orderRepository;

    public List<Component> getAllComponents() {
        return componentRepository.findAll();
    }

    public Component addComponent(Component component) {
        return componentRepository.save(component);
    }

    public List<Order> getAllOrders() {
        return orderRepository.findAll();
    }

    @Transactional
    public Order createOrder(OrderRequest request) {
        List<Component> components = componentRepository.findAllById(request.getComponentIds());

        if (components.isEmpty()) {
            throw new IllegalArgumentException("Не выбрано ни одной детали для заказа");
        }

        for (Component comp : components) {
            if (comp.getStock() <= 0) {
                throw new IllegalStateException("Детали '" + comp.getName() + "' нет в наличии.");
            }
            comp.setStock(comp.getStock() - 1);
            componentRepository.save(comp);
        }

        double total = components.stream().mapToDouble(Component::getPrice).sum();

        Order order = new Order();
        order.setCustomerName(request.getCustomerName());
        order.setCustomerPhone(request.getCustomerPhone());
        order.setCustomerEmail(request.getCustomerEmail());
        order.setComment(request.getComment());
        order.setStatus(OrderStatus.CREATED);
        order.setComponents(components);
        order.setTotalPrice(total);

        return orderRepository.save(order);
    }

    @Transactional
    public Order updateOrderStatus(Long orderId, OrderStatus status) {
        Order order = orderRepository.findById(orderId)
                .orElseThrow(() -> new IllegalArgumentException("Заказ не найден"));
        order.setStatus(status);
        return orderRepository.save(order);
    }
}
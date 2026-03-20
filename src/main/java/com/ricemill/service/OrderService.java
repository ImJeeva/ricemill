package com.ricemill.service;

import com.ricemill.model.Order;

import java.time.LocalDate;
import java.util.List;

public interface OrderService {
    void save(Order order);
    void updateStatus(int orderId, Order.OrderStatus status);
    void markPaid(int orderId, Order.PaymentMode mode);
    Order getById(int id);
    List<Order> getAll();
    List<Order> getByDate(LocalDate date);
    List<Order> getByCustomerName(String name);
    List<Order> getPendingPayments();
    long countToday();
    double revenueToday();
}

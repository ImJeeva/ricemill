package com.ricemill.dao;

import com.ricemill.model.Order;
import java.time.LocalDate;
import java.util.List;

public interface OrderDAO {
    void save(Order order);
    void update(Order order);
    Order getById(int id);
    List<Order> getAll();
    List<Order> getByDate(LocalDate date);
    List<Order> getByCustomerName(String name);
    List<Order> getByStatus(Order.OrderStatus status);
    List<Order> getByPaymentStatus(Order.PaymentStatus status);
    long countByDate(LocalDate date);
    double sumRevenueByDate(LocalDate date);
}

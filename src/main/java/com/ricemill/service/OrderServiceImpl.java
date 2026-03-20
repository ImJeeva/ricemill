package com.ricemill.service;

import com.ricemill.dao.OrderDAO;
import com.ricemill.model.Order;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDate;
import java.util.List;

@Service
@Transactional
public class OrderServiceImpl implements OrderService {

    @Autowired
    private OrderDAO orderDAO;

    @Override
    public void save(Order order) {
        orderDAO.save(order);
    }

    @Override
    public void updateStatus(int orderId, Order.OrderStatus status) {
        Order order = orderDAO.getById(orderId);
        if (order != null) {
            order.setStatus(status);
            orderDAO.update(order);
        }
    }

    @Override
    public void markPaid(int orderId, Order.PaymentMode mode) {
        Order order = orderDAO.getById(orderId);
        if (order != null) {
            order.setPaymentStatus(Order.PaymentStatus.PAID);
            order.setPaymentMode(mode);
            orderDAO.update(order);
        }
    }

    @Override
    @Transactional(readOnly = true)
    public Order getById(int id) {
        return orderDAO.getById(id);
    }

    @Override
    @Transactional(readOnly = true)
    public List<Order> getAll() {
        return orderDAO.getAll();
    }

    @Override
    @Transactional(readOnly = true)
    public List<Order> getByDate(LocalDate date) {
        return orderDAO.getByDate(date);
    }

    @Override
    @Transactional(readOnly = true)
    public List<Order> getByCustomerName(String name) {
        return orderDAO.getByCustomerName(name);
    }

    @Override
    @Transactional(readOnly = true)
    public List<Order> getPendingPayments() {
        return orderDAO.getByPaymentStatus(Order.PaymentStatus.PENDING);
    }

    @Override
    @Transactional(readOnly = true)
    public long countToday() {
        return orderDAO.countByDate(LocalDate.now());
    }

    @Override
    @Transactional(readOnly = true)
    public double revenueToday() {
        return orderDAO.sumRevenueByDate(LocalDate.now());
    }
}

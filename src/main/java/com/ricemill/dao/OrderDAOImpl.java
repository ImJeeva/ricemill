package com.ricemill.dao;

import com.ricemill.model.Order;
import com.ricemill.model.Order.OrderStatus;
import com.ricemill.model.Order.PaymentStatus;
import org.hibernate.SessionFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;

import java.time.LocalDate;
import java.util.List;

@Repository
public class OrderDAOImpl implements OrderDAO {

    @Autowired
    private SessionFactory sessionFactory;

    @Override
    public void save(Order order) {
        sessionFactory.getCurrentSession().persist(order);
    }

    @Override
    public void update(Order order) {
        sessionFactory.getCurrentSession().merge(order);
    }

    @Override
    public Order getById(int id) {
        return sessionFactory.getCurrentSession().get(Order.class, id);
    }

    @Override
    public List<Order> getAll() {
        return sessionFactory.getCurrentSession()
                .createQuery("FROM Order o ORDER BY o.orderDate DESC, o.createdAt DESC", Order.class)
                .getResultList();
    }

    @Override
    public List<Order> getByDate(LocalDate date) {
        return sessionFactory.getCurrentSession()
                .createQuery("FROM Order o WHERE o.orderDate = :date ORDER BY o.createdAt DESC", Order.class)
                .setParameter("date", date)
                .getResultList();
    }

    @Override
    public List<Order> getByCustomerName(String name) {
        return sessionFactory.getCurrentSession()
                .createQuery("FROM Order o WHERE LOWER(o.customerName) LIKE :name ORDER BY o.orderDate DESC", Order.class)
                .setParameter("name", "%" + name.toLowerCase() + "%")
                .getResultList();
    }

    @Override
    public List<Order> getByStatus(OrderStatus status) {
        return sessionFactory.getCurrentSession()
                .createQuery("FROM Order o WHERE o.status = :status ORDER BY o.createdAt DESC", Order.class)
                .setParameter("status", status)
                .getResultList();
    }

    @Override
    public List<Order> getByPaymentStatus(PaymentStatus status) {
        return sessionFactory.getCurrentSession()
                .createQuery("FROM Order o WHERE o.paymentStatus = :status ORDER BY o.orderDate DESC", Order.class)
                .setParameter("status", status)
                .getResultList();
    }

    @Override
    public long countByDate(LocalDate date) {
        Long result = sessionFactory.getCurrentSession()
                .createQuery("SELECT COUNT(o) FROM Order o WHERE o.orderDate = :date", Long.class)
                .setParameter("date", date)
                .uniqueResult();
        return result != null ? result : 0L;
    }

    @Override
    public double sumRevenueByDate(LocalDate date) {
        Double result = sessionFactory.getCurrentSession()
                .createQuery(
                    "SELECT COALESCE(SUM(o.totalAmount), 0) FROM Order o WHERE o.orderDate = :date AND o.paymentStatus = :status",
                    Double.class)
                .setParameter("date", date)
                .setParameter("status", PaymentStatus.PAID)
                .uniqueResult();
        return result != null ? result : 0.0;
    }
}

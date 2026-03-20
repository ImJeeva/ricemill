package com.ricemill.dao;

import com.ricemill.model.StockEntry;
import com.ricemill.model.StockEntry.EntryType;
import com.ricemill.model.StockEntry.Product;
import org.hibernate.SessionFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public class StockDAOImpl implements StockDAO {

    @Autowired
    private SessionFactory sessionFactory;

    @Override
    public void save(StockEntry entry) {
        sessionFactory.getCurrentSession().persist(entry);
    }

    @Override
    public List<StockEntry> getAll() {
        return sessionFactory.getCurrentSession()
                .createQuery("FROM StockEntry ORDER BY entryDate DESC, createdAt DESC", StockEntry.class)
                .getResultList();
    }

    @Override
    public List<StockEntry> getByProduct(Product product) {
        return sessionFactory.getCurrentSession()
                .createQuery("FROM StockEntry WHERE product = :p ORDER BY entryDate DESC", StockEntry.class)
                .setParameter("p", product)
                .getResultList();
    }

    @Override
    public double getCurrentStock(Product product) {
        Double incoming = sessionFactory.getCurrentSession()
                .createQuery(
                    "SELECT COALESCE(SUM(s.quantity), 0) FROM StockEntry s WHERE s.product = :p AND s.type = :t",
                    Double.class)
                .setParameter("p", product)
                .setParameter("t", EntryType.INCOMING)
                .uniqueResult();

        Double outgoing = sessionFactory.getCurrentSession()
                .createQuery(
                    "SELECT COALESCE(SUM(s.quantity), 0) FROM StockEntry s WHERE s.product = :p AND s.type = :t",
                    Double.class)
                .setParameter("p", product)
                .setParameter("t", EntryType.OUTGOING)
                .uniqueResult();

        return (incoming != null ? incoming : 0.0) - (outgoing != null ? outgoing : 0.0);
    }
}

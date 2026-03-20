package com.ricemill.dao;

import com.ricemill.model.User;
import org.hibernate.SessionFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;

@Repository
public class UserDAOImpl implements UserDAO {

    @Autowired
    private SessionFactory sessionFactory;

    @Override
    public User findById(int id) {
        return sessionFactory.getCurrentSession().get(User.class, id);
    }

    @Override
    public User findByUsername(String username) {
        return sessionFactory.getCurrentSession()
                .createQuery("FROM User WHERE username = :u AND active = true", User.class)
                .setParameter("u", username)
                .uniqueResult();
    }

    @Override
    public void update(User user) {
        sessionFactory.getCurrentSession().merge(user);
    }
}

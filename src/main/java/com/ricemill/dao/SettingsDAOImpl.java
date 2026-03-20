package com.ricemill.dao;

import com.ricemill.model.MillSettings;
import org.hibernate.SessionFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;

@Repository
public class SettingsDAOImpl implements SettingsDAO {

    @Autowired
    private SessionFactory sessionFactory;

    @Override
    public MillSettings get() {
        MillSettings s = sessionFactory.getCurrentSession().get(MillSettings.class, 1);
        if (s == null) {
            s = new MillSettings();
            sessionFactory.getCurrentSession().persist(s);
        }
        return s;
    }

    @Override
    public void saveOrUpdate(MillSettings settings) {
        sessionFactory.getCurrentSession().merge(settings);
    }
}

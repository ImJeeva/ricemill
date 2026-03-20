package com.ricemill.dao;

import com.ricemill.model.User;

public interface UserDAO {
    User findById(int id);
    User findByUsername(String username);
    void update(User user);
}

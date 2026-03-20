package com.ricemill.service;

import com.ricemill.model.User;

public interface UserService {
    User authenticate(String username, String password);
    void updateCredentials(int userId, String newUsername, String newPassword);
}

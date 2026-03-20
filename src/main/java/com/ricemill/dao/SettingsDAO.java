package com.ricemill.dao;

import com.ricemill.model.MillSettings;

public interface SettingsDAO {
    MillSettings get();
    void saveOrUpdate(MillSettings settings);
}

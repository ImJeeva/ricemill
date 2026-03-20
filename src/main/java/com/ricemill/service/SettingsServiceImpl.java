package com.ricemill.service;

import com.ricemill.dao.SettingsDAO;
import com.ricemill.model.MillSettings;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

@Service
@Transactional
public class SettingsServiceImpl implements SettingsService {

    @Autowired
    private SettingsDAO settingsDAO;

    @Override
    @Transactional(readOnly = true)
    public MillSettings getSettings() {
        return settingsDAO.get();
    }

    @Override
    public void saveSettings(MillSettings settings) {
        settingsDAO.saveOrUpdate(settings);
    }
}

package com.ricemill.service;

import com.ricemill.model.MillSettings;

public interface SettingsService {
    MillSettings getSettings();
    void saveSettings(MillSettings settings);
}

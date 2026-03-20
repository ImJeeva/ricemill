package com.ricemill.controller;

import com.ricemill.model.MillSettings;
import com.ricemill.service.SettingsService;
import com.ricemill.service.UserService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

@Controller
@RequestMapping("/settings")
public class SettingsController {

    @Autowired
    private SettingsService settingsService;

    @Autowired
    private UserService userService;

    @GetMapping
    public String index(Model model) {
        model.addAttribute("settings", settingsService.getSettings());
        return "settings/index";
    }

    @PostMapping("/saveRates")
    public String saveRates(
            @RequestParam double steamMillRate,
            @RequestParam double steamRate,
            @RequestParam double millRate,
            @RequestParam double mirchiRate,
            @RequestParam double malliRate,
            @RequestParam double thavootuRate) {

        MillSettings s = settingsService.getSettings();
        s.setSteamMillRate(steamMillRate);
        s.setSteamOnlyRate(steamRate);
        s.setMillOnlyRate(millRate);
        s.setMirchiRate(mirchiRate);
        s.setMalliRate(malliRate);
        s.setThavootuRate(thavootuRate);
        settingsService.saveSettings(s);
        return "redirect:/settings";
    }

    @PostMapping("/changePassword")
    public String changePassword(
            @RequestParam int userId,
            @RequestParam String username,
            @RequestParam String password) {
        userService.updateCredentials(userId, username, password);
        return "redirect:/settings";
    }

    @PostMapping("/saveMill")
    public String saveMill(
            @RequestParam String millName,
            @RequestParam String address,
            @RequestParam String phone) {
        MillSettings s = settingsService.getSettings();
        s.setMillName(millName);
        s.setAddress(address);
        s.setPhone(phone);
        settingsService.saveSettings(s);
        return "redirect:/settings";
    }
}

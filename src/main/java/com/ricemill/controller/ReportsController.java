package com.ricemill.controller;

import com.ricemill.service.OrderService;
import com.ricemill.service.ReportService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import java.time.LocalDate;

@Controller
@RequestMapping("/reports")
public class ReportsController {

    @Autowired private ReportService reportService;
    @Autowired private OrderService  orderService;

    @GetMapping
    public String daily(Model model) {
        model.addAttribute("dailySummary", reportService.getDailySummary(LocalDate.now()));
        model.addAttribute("activeTab", "daily");
        return "reports/index";
    }

    @GetMapping("/monthly")
    public String monthly(
            @RequestParam(defaultValue = "0") int year,
            @RequestParam(defaultValue = "0") int month,
            Model model) {
        LocalDate now = LocalDate.now();
        int y = (year  == 0) ? now.getYear()       : year;
        int m = (month == 0) ? now.getMonthValue() : month;
        model.addAttribute("monthlySummary", reportService.getMonthlySummary(y, m));
        model.addAttribute("selectedYear",   y);
        model.addAttribute("selectedMonth",  m);
        model.addAttribute("activeTab", "monthly");
        return "reports/index";
    }

    @GetMapping("/customer")
    public String customerHistory(
            @RequestParam(required = false) String name,
            Model model) {
        if (name != null && !name.trim().isEmpty()) {
            model.addAttribute("customerOrders", orderService.getByCustomerName(name.trim()));
            model.addAttribute("searchName", name.trim());
        }
        model.addAttribute("activeTab", "customer");
        return "reports/index";
    }
}

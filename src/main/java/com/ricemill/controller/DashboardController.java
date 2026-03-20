package com.ricemill.controller;

import com.ricemill.service.OrderService;
import com.ricemill.service.ReportService;
import com.ricemill.service.StockService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;

import java.time.LocalDate;

@Controller
public class DashboardController {

    @Autowired private OrderService  orderService;
    @Autowired private StockService  stockService;
    @Autowired private ReportService reportService;

    @GetMapping({"/", "/dashboard"})
    public String dashboard(Model model) {
        model.addAttribute("dailySummary",  reportService.getDailySummary(LocalDate.now()));
        model.addAttribute("stockSummary",  stockService.getStockSummary());
        model.addAttribute("stockMap",      stockService.getAllCurrentStock());
        model.addAttribute("pendingOrders", orderService.getPendingPayments());
        model.addAttribute("recentOrders",  orderService.getByDate(LocalDate.now()));
        return "dashboard/index";
    }
}

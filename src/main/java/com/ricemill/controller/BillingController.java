package com.ricemill.controller;

import com.ricemill.model.Order;
import com.ricemill.service.OrderService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import java.time.LocalDate;

@Controller
@RequestMapping("/billing")
public class BillingController {

    @Autowired
    private OrderService orderService;

    @GetMapping
    public String index(Model model) {
        model.addAttribute("pendingBills", orderService.getPendingPayments());
        model.addAttribute("allOrders",    orderService.getByDate(LocalDate.now()));
        return "billing/index";
    }

    @PostMapping("/markPaid")
    public String markPaid(
            @RequestParam int orderId,
            @RequestParam(required = false) Order.PaymentMode paymentMode) {
        Order.PaymentMode mode = (paymentMode != null) ? paymentMode : Order.PaymentMode.CASH;
        orderService.markPaid(orderId, mode);
        return "redirect:/billing";
    }
}

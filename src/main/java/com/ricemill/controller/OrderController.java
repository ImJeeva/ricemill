package com.ricemill.controller;

import com.ricemill.model.Order;
import com.ricemill.service.OrderService;
import com.ricemill.service.SettingsService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.format.annotation.DateTimeFormat;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import java.time.LocalDate;

@Controller
@RequestMapping("/orders")
public class OrderController {

    @Autowired private OrderService    orderService;
    @Autowired private SettingsService settingsService;

    @GetMapping
    public String list(Model model) {
        model.addAttribute("orders", orderService.getAll());
        return "orders/list";
    }

    @GetMapping("/new")
    public String newOrderForm(Model model) {
        model.addAttribute("rates", settingsService.getSettings());
        return "orders/new";
    }

    @PostMapping("/save")
    public String save(
            @RequestParam String customerName,
            @RequestParam(required = false) String phone,
            @RequestParam String riceType,
            @RequestParam double weight,
            @RequestParam String unit,
            @RequestParam Order.ServiceType serviceType,
            @RequestParam(required = false) String notes,
            @RequestParam double ratePerKg,
            @RequestParam double totalAmount,
            @RequestParam Order.PaymentStatus paymentStatus,
            @RequestParam(required = false) Order.PaymentMode paymentMode,
            @RequestParam Order.OrderStatus status,
            @RequestParam @DateTimeFormat(iso = DateTimeFormat.ISO.DATE) LocalDate orderDate) {

        Order order = new Order();
        order.setCustomerName(customerName);
        order.setPhone(phone);
        order.setRiceType(riceType);
        order.setWeight(weight);
        order.setUnit(unit);
        order.setServiceType(serviceType);
        order.setNotes(notes);
        order.setRatePerKg(ratePerKg);
        order.setTotalAmount(totalAmount);
        order.setPaymentStatus(paymentStatus);
        order.setPaymentMode(paymentMode);
        order.setStatus(status);
        order.setOrderDate(orderDate);

        orderService.save(order);
        return "redirect:/orders";
    }

    @GetMapping("/{id}")
    public String view(@PathVariable int id, Model model) {
        model.addAttribute("order", orderService.getById(id));
        return "orders/view";
    }

    @PostMapping("/updateStatus")
    public String updateStatus(@RequestParam int orderId,
                               @RequestParam Order.OrderStatus status) {
        orderService.updateStatus(orderId, status);
        return "redirect:/orders/" + orderId;
    }
}

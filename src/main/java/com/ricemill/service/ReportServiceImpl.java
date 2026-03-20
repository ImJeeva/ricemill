package com.ricemill.service;

import com.ricemill.dao.OrderDAO;
import com.ricemill.dto.DailySummary;
import com.ricemill.dto.MonthlySummary;
import com.ricemill.model.Order;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDate;
import java.util.*;
import java.util.stream.Collectors;

@Service
@Transactional(readOnly = true)
public class ReportServiceImpl implements ReportService {

    @Autowired
    private OrderDAO orderDAO;

    @Override
    public DailySummary getDailySummary(LocalDate date) {
        List<Order> orders = orderDAO.getByDate(date);

        DailySummary summary = new DailySummary();
        summary.setDate(date);
        summary.setOrders(orders);
        summary.setTotalOrders(orders.size());

        summary.setCompletedOrders(orders.stream()
                .filter(o -> o.getStatus() == Order.OrderStatus.DELIVERED).count());
        summary.setPendingOrders(orders.stream()
                .filter(o -> o.getStatus() != Order.OrderStatus.DELIVERED).count());

        summary.setTotalRevenue(orders.stream()
                .filter(o -> o.getPaymentStatus() == Order.PaymentStatus.PAID)
                .mapToDouble(Order::getTotalAmount).sum());
        summary.setTotalPendingDues(orders.stream()
                .filter(o -> o.getPaymentStatus() == Order.PaymentStatus.PENDING)
                .mapToDouble(Order::getTotalAmount).sum());
        summary.setTotalWeightProcessed(orders.stream()
                .mapToDouble(Order::getWeight).sum());

        // Service-type breakdown
        summary.setSteamMillCount(orders.stream().filter(o -> o.getServiceType() == Order.ServiceType.STEAM_MILL).count());
        summary.setSteamOnlyCount(orders.stream().filter(o -> o.getServiceType() == Order.ServiceType.STEAM_ONLY).count());
        summary.setMillOnlyCount(orders.stream().filter(o -> o.getServiceType() == Order.ServiceType.MILL_ONLY).count());

        summary.setSteamMillWeight(orders.stream().filter(o -> o.getServiceType() == Order.ServiceType.STEAM_MILL).mapToDouble(Order::getWeight).sum());
        summary.setSteamOnlyWeight(orders.stream().filter(o -> o.getServiceType() == Order.ServiceType.STEAM_ONLY).mapToDouble(Order::getWeight).sum());
        summary.setMillOnlyWeight(orders.stream().filter(o -> o.getServiceType() == Order.ServiceType.MILL_ONLY).mapToDouble(Order::getWeight).sum());

        // Payment mode breakdown
        summary.setCashCollected(orders.stream()
                .filter(o -> o.getPaymentStatus() == Order.PaymentStatus.PAID && o.getPaymentMode() == Order.PaymentMode.CASH)
                .mapToDouble(Order::getTotalAmount).sum());
        summary.setUpiCollected(orders.stream()
                .filter(o -> o.getPaymentStatus() == Order.PaymentStatus.PAID && o.getPaymentMode() == Order.PaymentMode.UPI)
                .mapToDouble(Order::getTotalAmount).sum());
        summary.setBankCollected(orders.stream()
                .filter(o -> o.getPaymentStatus() == Order.PaymentStatus.PAID && o.getPaymentMode() == Order.PaymentMode.BANK)
                .mapToDouble(Order::getTotalAmount).sum());

        return summary;
    }

    @Override
    public MonthlySummary getMonthlySummary(int year, int month) {
        LocalDate start = LocalDate.of(year, month, 1);
        LocalDate end   = start.withDayOfMonth(start.lengthOfMonth());

        List<Order> allOrders = new ArrayList<>();
        for (LocalDate d = start; !d.isAfter(end); d = d.plusDays(1)) {
            allOrders.addAll(orderDAO.getByDate(d));
        }

        MonthlySummary summary = new MonthlySummary();
        summary.setYear(year);
        summary.setMonth(month);
        summary.setTotalOrders(allOrders.size());

        summary.setTotalRevenue(allOrders.stream()
                .filter(o -> o.getPaymentStatus() == Order.PaymentStatus.PAID)
                .mapToDouble(Order::getTotalAmount).sum());
        summary.setPendingDues(allOrders.stream()
                .filter(o -> o.getPaymentStatus() == Order.PaymentStatus.PENDING)
                .mapToDouble(Order::getTotalAmount).sum());
        summary.setTotalWeightProcessed(allOrders.stream()
                .mapToDouble(Order::getWeight).sum());

        // Service counts
        summary.setSteamMillCount(allOrders.stream().filter(o -> o.getServiceType() == Order.ServiceType.STEAM_MILL).count());
        summary.setSteamOnlyCount(allOrders.stream().filter(o -> o.getServiceType() == Order.ServiceType.STEAM_ONLY).count());
        summary.setMillOnlyCount(allOrders.stream().filter(o -> o.getServiceType() == Order.ServiceType.MILL_ONLY).count());

        // Top customers sorted by revenue descending
        Map<String, Double> customerRevenue = allOrders.stream()
                .filter(o -> o.getPaymentStatus() == Order.PaymentStatus.PAID)
                .collect(Collectors.groupingBy(
                        Order::getCustomerName,
                        Collectors.summingDouble(Order::getTotalAmount)));

        LinkedHashMap<String, Double> sorted = customerRevenue.entrySet().stream()
                .sorted(Map.Entry.<String, Double>comparingByValue().reversed())
                .collect(Collectors.toMap(
                        Map.Entry::getKey, Map.Entry::getValue,
                        (e1, e2) -> e1, LinkedHashMap::new));

        summary.setTopCustomers(sorted);
        return summary;
    }
}

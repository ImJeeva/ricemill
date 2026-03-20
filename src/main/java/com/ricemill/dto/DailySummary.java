package com.ricemill.dto;

import com.ricemill.model.Order;
import lombok.Data;

import java.time.LocalDate;
import java.util.List;

@Data
public class DailySummary {

    private LocalDate date;
    private long totalOrders;
    private long completedOrders;
    private long pendingOrders;
    private double totalRevenue;
    private double totalPendingDues;
    private double totalWeightProcessed;
    private List<Order> orders;

    // Service-type breakdown
    private long steamMillCount;
    private long steamOnlyCount;
    private long millOnlyCount;

    private double steamMillWeight;
    private double steamOnlyWeight;
    private double millOnlyWeight;

    // Payment breakdown
    private double cashCollected;
    private double upiCollected;
    private double bankCollected;
}

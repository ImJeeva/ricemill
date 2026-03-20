package com.ricemill.dto;

import lombok.Data;

import java.util.LinkedHashMap;
import java.util.Map;

@Data
public class MonthlySummary {

    private int year;
    private int month;
    private int totalOrders;
    private double totalRevenue;
    private double pendingDues;
    private double totalWeightProcessed; // kg

    // Customer name → total amount paid
    private Map<String, Double> topCustomers = new LinkedHashMap<>();

    // Service type → count
    private long steamMillCount;
    private long steamOnlyCount;
    private long millOnlyCount;
}

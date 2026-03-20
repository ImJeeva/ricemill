package com.ricemill.model;

import lombok.Data;
import jakarta.persistence.*;
import java.time.LocalDate;
import java.time.LocalDateTime;

@Data
@Entity
@Table(name = "orders")
public class Order {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private int id;

    // ── Customer ──
    @Column(nullable = false, length = 100)
    private String customerName;

    @Column(length = 15)
    private String phone;

    // ── Rice ──
    @Column(nullable = false, length = 100)
    private String riceType;

    @Column(nullable = false)
    private double weight;

    @Column(nullable = false, length = 5)
    private String unit; // kg / ton

    // ── Service ──
    @Enumerated(EnumType.STRING)
    @Column(nullable = false)
    private ServiceType serviceType;

    // ── Billing ──
    private double ratePerKg;
    private double totalAmount;

    @Enumerated(EnumType.STRING)
    private PaymentStatus paymentStatus = PaymentStatus.PENDING;

    @Enumerated(EnumType.STRING)
    private PaymentMode paymentMode;

    // ── Status ──
    @Enumerated(EnumType.STRING)
    @Column(nullable = false)
    private OrderStatus status = OrderStatus.RECEIVED;

    @Column(columnDefinition = "TEXT")
    private String notes;

    @Column(nullable = false)
    private LocalDate orderDate;

    @Column(updatable = false)
    private LocalDateTime createdAt = LocalDateTime.now();

    private LocalDateTime updatedAt;

    @PreUpdate
    public void onUpdate() { this.updatedAt = LocalDateTime.now(); }

    // ── Enums ──
    public enum ServiceType  { STEAM_MILL, STEAM_ONLY, MILL_ONLY }
    public enum PaymentStatus { PENDING, PAID }
    public enum PaymentMode  { CASH, UPI, BANK }
    public enum OrderStatus  { RECEIVED, STEAMING, MILLING, READY, DELIVERED }
}

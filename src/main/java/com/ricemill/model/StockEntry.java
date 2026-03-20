package com.ricemill.model;

import lombok.Data;
import jakarta.persistence.*;
import java.time.LocalDate;
import java.time.LocalDateTime;

@Data
@Entity
@Table(name = "stock_entries")
public class StockEntry {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private int id;

    @Enumerated(EnumType.STRING)
    @Column(nullable = false)
    private Product product;

    @Enumerated(EnumType.STRING)
    @Column(nullable = false)
    private EntryType type; // INCOMING or OUTGOING

    @Column(nullable = false)
    private double quantity; // always positive; type determines direction

    @Column(length = 200)
    private String note; // supplier name or reason

    @Column(nullable = false)
    private LocalDate entryDate;

    @Column(updatable = false)
    private LocalDateTime createdAt = LocalDateTime.now();

    // ── Enums ──
    public enum Product {
        RAW_RICE,
        STEAMED_RICE,
        RAW_WHEAT,
        STEAMED_WHEAT,
        MIRCHI_POWDER,
        MALLI_POWDER,
        THAVOOTU
    }

    public enum EntryType { INCOMING, OUTGOING }
}

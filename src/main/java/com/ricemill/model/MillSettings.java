package com.ricemill.model;

import lombok.Data;
import jakarta.persistence.*;

@Data
@Entity
@Table(name = "mill_settings")
public class MillSettings {

    @Id
    private int id = 1; // single-row config table

    // ── Mill Info ──
    private String millName;
    private String address;
    private String phone;

    // ── Billing Rates (₹ per kg) ──
    private double steamMillRate  = 6.0;
    private double steamOnlyRate  = 2.5;
    private double millOnlyRate   = 3.5;
    private double mirchiRate     = 80.0;
    private double malliRate      = 120.0;
    private double thavootuRate   = 5.0;
}

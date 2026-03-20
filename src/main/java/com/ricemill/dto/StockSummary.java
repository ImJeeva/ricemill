package com.ricemill.dto;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@NoArgsConstructor
@AllArgsConstructor
public class StockSummary {

    private double rawRice;
    private double steamedRice;
    private double rawWheat;
    private double steamedWheat;
    private double mirchiPowder;
    private double malliPowder;
    private double thavootu;

    public double getTotal() {
        return rawRice + steamedRice + rawWheat + steamedWheat + mirchiPowder + malliPowder + thavootu;
    }
}

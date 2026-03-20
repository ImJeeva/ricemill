package com.ricemill.service;

import com.ricemill.dto.DailySummary;
import com.ricemill.dto.MonthlySummary;

import java.time.LocalDate;

public interface ReportService {
    DailySummary getDailySummary(LocalDate date);
    MonthlySummary getMonthlySummary(int year, int month);
}

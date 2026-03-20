package com.ricemill.service;

import com.ricemill.dto.StockSummary;
import com.ricemill.model.StockEntry;
import com.ricemill.model.StockEntry.Product;

import java.util.List;
import java.util.Map;

public interface StockService {
    void addEntry(StockEntry entry);
    List<StockEntry> getAll();
    Map<Product, Double> getAllCurrentStock();
    StockSummary getStockSummary();
}

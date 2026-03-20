package com.ricemill.dao;

import com.ricemill.model.StockEntry;
import com.ricemill.model.StockEntry.Product;

import java.util.List;

public interface StockDAO {
    void save(StockEntry entry);
    List<StockEntry> getAll();
    List<StockEntry> getByProduct(Product product);
    double getCurrentStock(Product product);
}

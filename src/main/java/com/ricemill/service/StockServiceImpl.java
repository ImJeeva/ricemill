package com.ricemill.service;

import com.ricemill.dao.StockDAO;
import com.ricemill.dto.StockSummary;
import com.ricemill.model.StockEntry;
import com.ricemill.model.StockEntry.Product;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

@Service
@Transactional
public class StockServiceImpl implements StockService {

    @Autowired
    private StockDAO stockDAO;

    @Override
    public void addEntry(StockEntry entry) {
        stockDAO.save(entry);
    }

    @Override
    @Transactional(readOnly = true)
    public List<StockEntry> getAll() {
        return stockDAO.getAll();
    }

    @Override
    @Transactional(readOnly = true)
    public Map<Product, Double> getAllCurrentStock() {
        Map<Product, Double> map = new LinkedHashMap<>();
        for (Product p : Product.values()) {
            map.put(p, stockDAO.getCurrentStock(p));
        }
        return map;
    }

    @Override
    @Transactional(readOnly = true)
    public StockSummary getStockSummary() {
        return new StockSummary(
                stockDAO.getCurrentStock(Product.RAW_RICE),
                stockDAO.getCurrentStock(Product.STEAMED_RICE),
                stockDAO.getCurrentStock(Product.RAW_WHEAT),
                stockDAO.getCurrentStock(Product.STEAMED_WHEAT),
                stockDAO.getCurrentStock(Product.MIRCHI_POWDER),
                stockDAO.getCurrentStock(Product.MALLI_POWDER),
                stockDAO.getCurrentStock(Product.THAVOOTU)
        );
    }
}

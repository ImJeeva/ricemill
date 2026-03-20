package com.ricemill.controller;

import com.ricemill.model.StockEntry;
import com.ricemill.model.StockEntry.EntryType;
import com.ricemill.model.StockEntry.Product;
import com.ricemill.service.StockService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.format.annotation.DateTimeFormat;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import java.time.LocalDate;

@Controller
@RequestMapping("/stock")
public class StockController {

    @Autowired
    private StockService stockService;

    @GetMapping
    public String index(Model model) {
        model.addAttribute("entries",  stockService.getAll());
        model.addAttribute("stockMap", stockService.getAllCurrentStock());
        return "stock/index";
    }

    @PostMapping("/save")
    public String save(
            @RequestParam Product product,
            @RequestParam EntryType type,
            @RequestParam double quantity,
            @RequestParam(required = false) String note,
            @RequestParam @DateTimeFormat(iso = DateTimeFormat.ISO.DATE) LocalDate date) {

        StockEntry entry = new StockEntry();
        entry.setProduct(product);
        entry.setType(type);
        entry.setQuantity(quantity);
        entry.setNote(note);
        entry.setEntryDate(date);

        stockService.addEntry(entry);
        return "redirect:/stock";
    }
}

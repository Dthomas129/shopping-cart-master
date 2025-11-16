package com.shashi.discount;

import com.shashi.beans.CartBean;
import com.shashi.beans.ProductBean;
import com.shashi.service.impl.ProductServiceImpl;

import java.util.List;
import java.util.Arrays;

public class DiscountCalculator {
    private final List<DiscountStrategy> strategies;

    public DiscountCalculator(DiscountStrategy... strategies) {
        this.strategies = Arrays.asList(strategies);
    }

    public double calculateItemDiscount(ProductBean product, int quantity, String promoCode) {
        return strategies.stream()
                .mapToDouble(s -> s.calculateDiscount(product, quantity, promoCode))
                .sum();
    }

    public double calculateTotalDiscount(List<CartBean> items, String promoCode) {
        return items.stream()
                .mapToDouble(item -> {
                    ProductBean p = new ProductServiceImpl().getProductDetails(item.getProdId());
                    return calculateItemDiscount(p, item.getQuantity(), promoCode);
                })
                .sum();
    }
}
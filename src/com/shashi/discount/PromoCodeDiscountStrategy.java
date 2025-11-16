package com.shashi.discount;

import com.shashi.beans.ProductBean;

public class PromoCodeDiscountStrategy implements DiscountStrategy {
    @Override
    public double calculateDiscount(ProductBean product, int quantity, String appliedPromoCode) {
        if (appliedPromoCode == null || appliedPromoCode.isEmpty()) {
            return 0.0;
        }
        // Hard-coded promo codes (can be moved to DB/Config later)
        double rate = switch (appliedPromoCode) {
            case "SAVE10" -> 0.10;
            case "SAVE20" -> 0.20;
            default -> 0.0;
        };
        return product.getProdPrice() * quantity * rate;
    }
}
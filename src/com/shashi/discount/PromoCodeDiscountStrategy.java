package com.shashi.discount;

import com.shashi.beans.ProductBean;

public class PromoCodeDiscountStrategy implements DiscountStrategy {
    @Override
    public double calculateDiscount(ProductBean product, int quantity, String appliedPromoCode) {
        if (appliedPromoCode == null || appliedPromoCode.isEmpty()) {
            return 0.0;
        }
        double rate = 0.0;
        if (appliedPromoCode.equals("SAVE10")) {
			rate = 0.10; // 10% discount
		} else if (appliedPromoCode.equals("SAVE20")) {
			rate = 0.20; // 20% discount
		}
        return product.getProdPrice() * quantity * rate;
    }
}
// QuantityDiscountStrategy.java
package com.shashi.discount;

import com.shashi.beans.ProductBean;

public class QuantityDiscountStrategy implements DiscountStrategy {
    private static final int THRESHOLD = 3;
    private static final double RATE    = 0.10;   // 10%

    @Override
    public double calculateDiscount(ProductBean product, int quantity, String appliedPromoCode) {
        return quantity > THRESHOLD
                ? product.getProdPrice() * quantity * RATE
                : 0.0;
    }
}

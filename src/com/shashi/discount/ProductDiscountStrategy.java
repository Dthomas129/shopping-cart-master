package com.shashi.discount;

import com.shashi.beans.ProductBean;

public class ProductDiscountStrategy implements DiscountStrategy {
    @Override
    public double calculateDiscount(ProductBean product, int quantity, String appliedPromoCode) {
        String productPromo = product.getPromoCode();
        if (appliedPromoCode != null && appliedPromoCode.equals(productPromo)) {
            return product.getProdPrice() * quantity * product.getDiscount();
        }
        return 0.0;
    }
}
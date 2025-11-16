package com.shashi.discount;

import com.shashi.beans.ProductBean;

public class BuyTwoGetOneFreeStrategy implements DiscountStrategy {

	@Override
	public double calculateDiscount(ProductBean product, int quantity, String appliedPromoCode) {
		int free = quantity / 3;
        return free * product.getProdPrice();
	}
}
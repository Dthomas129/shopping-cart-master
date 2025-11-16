package com.shashi.discount;

import com.shashi.beans.CartBean;
import com.shashi.beans.ProductBean;

public interface DiscountStrategy {
    
	double calculateDiscount(ProductBean product, int quantity, String appliedPromoCode);

}
package com.yash.EcommerceApp.service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.yash.EcommerceApp.model.EcomCart;
import com.yash.EcommerceApp.model.EcomProducts;
import com.yash.EcommerceApp.model.EcomUser;
import com.yash.EcommerceApp.repository.CartRepository;

@Service
public class CartService {
	
	@Autowired
	private CartRepository CartRepo;
	
	public void addToCart(EcomUser user, EcomProducts product) {
		EcomCart existingCart = CartRepo.findByUserAndProduct(user, product);
		
		if(existingCart != null) {
			existingCart.setQuantity(existingCart.getQuantity() + 1);
			CartRepo.save(existingCart);
		} else {
			EcomCart cart = new EcomCart();
			cart.setUser(user);
			cart.setProduct(product);
			cart.setQuantity(1);
			CartRepo.save(cart);
		}
	}
	
	public List<EcomCart> getCartByUser(EcomUser user) {
		return CartRepo.findByUser(user);
	}
	
	public void removeItem(Long id) {
		CartRepo.deleteById(id);
	}
}

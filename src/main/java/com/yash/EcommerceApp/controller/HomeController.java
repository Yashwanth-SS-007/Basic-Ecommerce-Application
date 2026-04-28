package com.yash.EcommerceApp.controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;

import org.springframework.web.bind.annotation.PostMapping;

import com.yash.EcommerceApp.model.EcomCart;
import com.yash.EcommerceApp.model.EcomProducts;

import com.yash.EcommerceApp.service.ProductService;

@Controller
public class HomeController {
	
	@Autowired
	private ProductService productService;
	
//	@Autowired
//	private CartService cartService;
	
	
	@GetMapping("/")
	public String home(Model model) {
		model.addAttribute("products", productService.getAllProducts());
		return "home";
	}
	
	@GetMapping("/addProduct")
	public String addProductPage(Model model) {
		model.addAttribute("product", new EcomProducts());
		return "addProduct";
	}
	
	@GetMapping("/cart")
	public String cartPage(Model model) {
		
		List<EcomCart> cartItems = new java.util.ArrayList<>();
		double totalAmount = 0;
		
		model.addAttribute("cartItems", cartItems);
		model.addAttribute("totalAmount", totalAmount);
		return "cart";
	}
	
	@PostMapping("/saveProduct")
	public String saveProduct(@ModelAttribute EcomProducts product) {
		productService.saveProduct(product);
		return "redirect:/";
	}
	
//	@GetMapping("/addToCart/{id}")
//	public String addToCart(@PathVariable Long id) {
//		
//		
//		EcomProducts product = productService.getProductById(id);
//		if(product != null) {
//			cartService.addToCart(product);
//		}
//		
//		return "redirect:/cart";
//	}
}

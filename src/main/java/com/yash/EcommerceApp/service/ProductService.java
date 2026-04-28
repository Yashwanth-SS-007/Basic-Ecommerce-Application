package com.yash.EcommerceApp.service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.yash.EcommerceApp.model.EcomProducts;
import com.yash.EcommerceApp.repository.ProductRepository;

@Service
public class ProductService {
	
	@Autowired
	private ProductRepository productRepo;
	
	public List<EcomProducts> getAllProducts() {
		return productRepo.findAll();
	}
	
	public void saveProduct(EcomProducts product) {
		productRepo.save(product);
	}
	
	public EcomProducts getProductById(Long id) {
		return productRepo.findById(id).orElse(null);
	}
}

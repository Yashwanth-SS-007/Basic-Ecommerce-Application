package com.yash.EcommerceApp.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import com.yash.EcommerceApp.model.EcomProducts;

@Repository
public interface ProductRepository extends JpaRepository <EcomProducts, Long>{
	
}

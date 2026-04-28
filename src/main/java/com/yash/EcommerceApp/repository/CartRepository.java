package com.yash.EcommerceApp.repository;

import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import com.yash.EcommerceApp.model.EcomCart;
import com.yash.EcommerceApp.model.EcomProducts;
import com.yash.EcommerceApp.model.EcomUser;

@Repository
public interface CartRepository extends JpaRepository <EcomCart, Long>{
	
	List<EcomCart> findByUser (EcomUser user);
	EcomCart findByUserAndProduct(EcomUser user, EcomProducts product);
}

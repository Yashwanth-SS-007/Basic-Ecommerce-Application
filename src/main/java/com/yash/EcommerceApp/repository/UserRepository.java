package com.yash.EcommerceApp.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import com.yash.EcommerceApp.model.EcomUser;

@Repository
public interface UserRepository extends JpaRepository <EcomUser, Long> {
	EcomUser findByEmail(String email);
}

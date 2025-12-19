package com.SpringBoot.dayNotes.Repository;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;

import com.SpringBoot.dayNotes.Entity.User;

public interface UserRepository extends JpaRepository<User, Integer> {

	@Query(value = "SELECT * FROM users WHERE userName = :name", nativeQuery = true)
	public User findByUserName(String name);

	
}

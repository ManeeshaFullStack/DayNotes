package com.SpringBoot.dayNotes.Service;

import java.util.List;

import com.SpringBoot.dayNotes.Entity.User;

public interface UserService {
	
	public User saveUser(User user);
	public User updateUser(User user);
	public void deleteUser(User user);
	public User findUserById(int id);
	public List<User> findAllUsers();
	public User findByUserName(String name);
}

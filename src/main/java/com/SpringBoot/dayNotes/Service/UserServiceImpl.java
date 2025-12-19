package com.SpringBoot.dayNotes.Service;

import java.util.List;

import org.springframework.stereotype.Service;

import com.SpringBoot.dayNotes.Entity.User;
import com.SpringBoot.dayNotes.Repository.UserRepository;

@Service
public class UserServiceImpl implements UserService {

	private UserRepository userRepository;
	
	public UserServiceImpl(UserRepository userRepository) {
		super();
		this.userRepository = userRepository;
	}

	
	@Override
	public User saveUser(User user) {
		return userRepository.save(user);
	}

	@Override
	public User updateUser(User user) {
		return userRepository.save(user);
	}

	@Override
	public void deleteUser(User user) {
		userRepository.delete(user);
	}

	@Override
	public User findUserById(int id) {
		return userRepository.findById(id).get();
	}

	@Override
	public List<User> findAllUsers() {
		return userRepository.findAll();
	}


	@Override
	public User findByUserName(String name) {
		return userRepository.findByUserName(name);
	}

}

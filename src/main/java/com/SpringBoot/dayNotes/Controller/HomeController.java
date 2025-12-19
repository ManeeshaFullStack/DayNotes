package com.SpringBoot.dayNotes.Controller;



import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.servlet.ModelAndView;


import com.SpringBoot.dayNotes.Entity.User;
import com.SpringBoot.dayNotes.Service.EntryService;
import com.SpringBoot.dayNotes.Service.UserService;

import jakarta.servlet.http.HttpSession;

@Controller
public class HomeController {

	
	UserService userService;
	EntryService entryService;
//	//@Autowired
//	public HomeController(UserService userService) {
//		super();
//		this.userService = userService;
//		
//	}
	
	
	public HomeController(UserService userService, EntryService entryService) {
		super();
		
		this.userService = userService;
		this.entryService = entryService;
	}
	

	@GetMapping("/")
	public String print()
	{
		return"index";
	}
	

	@GetMapping("/register")
	public ModelAndView navigateToRegisterpage() {
		ModelAndView model = new ModelAndView("register");
		
	    return model;
	}

	
	@PostMapping("/saveData")
	public String register(@ModelAttribute("user") User user,Model model)
	{
		//ModelAndView  model = new ModelAndView("successfulRegistration");
		
		try {
			User user1 = new User();
			user1.setUserName(user.getUserName());
			user1.setPassword(user.getPassword());
			
			// saving the user in database
			userService.saveUser(user1);
			
			
		} catch (Exception e) {
			// TODO Auto-generated catch block
			e.getMessage();
		}
		return "successfulRegistration";
	}
	
	
	@GetMapping("/login")
	public String login(Model model)
	{
		return "login";
	}
	
	@PostMapping("/authenticate")
	public String verifyLoginData(@ModelAttribute("user") User user, Model model,HttpSession session) {

	    User user1 = userService.findByUserName(user.getUserName());

	    if(user1 != null && user.getPassword().equals(user1.getPassword())) {

	        session.setAttribute("user", user1);

	        return "redirect:/entriesList";
	    }
	   
	    return "login";
	}

	
	
	
	
   
   
   @GetMapping("/header")
	public String homePageView(HttpSession session,Model model)
	{
	   User  user = (User) session.getAttribute("user");
	  
	    if(user != null)
	    {
	    	
	    	return "header";
	    }
	    return "login";
	}
   
   @GetMapping("/logout")
   public String signoutpage(HttpSession session)
   {
	  	session.invalidate();
	    return "redirect:/login"; 
	  
   }
   
   
}

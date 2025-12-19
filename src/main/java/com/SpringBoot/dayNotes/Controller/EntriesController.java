package com.SpringBoot.dayNotes.Controller;

import java.util.List;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.SpringBoot.dayNotes.Entity.Entry;
import com.SpringBoot.dayNotes.Entity.User;
import com.SpringBoot.dayNotes.Service.EntryService;

import jakarta.servlet.http.HttpSession;


@Controller
public class EntriesController {
	private EntryService entryService;
	public EntriesController(EntryService entryService) {
		super();
		this.entryService = entryService;
	}
	

	@GetMapping("/entriesList")
	public String entriesList(HttpSession session,Model model)
	{
		User user = (User) session.getAttribute("user");
		
		if(user != null)
		{
			List<Entry> entries = entryService.findByUserId(user.getId());
			model.addAttribute("entries", entries);
			return "entries";
		}
		return "login";
	}
	
	@GetMapping("/addEntry")
	public String addEntryView(Model model,HttpSession session)
	{
		 User user = (User) session.getAttribute("user");
		 if(user != null) {
			 model.addAttribute("user",user);
			return "entryAdding";
		 }
		 return "login";
	}
	
   @PostMapping("/saveEntry")
   public String savingEntry(@ModelAttribute("entry") Entry entry,Model model,HttpSession session)
   {
	   User user = (User) session.getAttribute("user");
	   if(user != null)
	   {
		  entry.setUserId(user.getId());
		   Entry entry1 = entryService.saveEntry(entry);
		   model.addAttribute("entry", entry1);
		   return "redirect:/entriesList";
	   }
	   
	   return "login";
   }
   
   @GetMapping("/viewEntry")
   public String viewEntry(@RequestParam("id") int id,
                           Model model,
                           HttpSession session) {

       User user = (User) session.getAttribute("user");

       if (user != null) {
           Entry entry = entryService.findEntryById(id);
           model.addAttribute("entry", entry); // important
           return "entryView";
       }

       return "redirect:/login";
   }

   @GetMapping("/editEntry")
   public String editEntry(@RequestParam("id") int id, Model model, HttpSession session) {
       User user = (User) session.getAttribute("user");

       if (user != null) {
           Entry entry = entryService.findEntryById(id);

           model.addAttribute("entry", entry);
           return "updateEntry"; 
       }

       return "redirect:/login";
   }

   
   @PostMapping("/updateEntry")
   public String updateEntry(@ModelAttribute("entry") Entry entry,
                             HttpSession session) {

       User user = (User) session.getAttribute("user");
       if (user == null) {
           return "redirect:/login";
       }

       Entry existingEntry = entryService.findEntryById(entry.getId());
       existingEntry.setDescription(entry.getDescription());
       
       entryService.updateEntry(existingEntry);
       return "redirect:/entriesList";
   }

   
  
   
   @GetMapping("/deleteEntry")
   public String deleteEntry(@RequestParam("id") int id,HttpSession session)
   {
	   User user = (User) session.getAttribute("user");
       if (user != null) {
    	   Entry entry = entryService.findEntryById(id);
    	   entryService.deleteEntry(entry);
    	   return "redirect:/entriesList";
       }
       
       return "redirect:/login";
   }


   
}

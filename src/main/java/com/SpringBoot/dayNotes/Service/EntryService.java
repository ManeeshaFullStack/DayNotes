package com.SpringBoot.dayNotes.Service;

import java.util.List;

import com.SpringBoot.dayNotes.Entity.Entry;



public interface EntryService {
	
	public Entry saveEntry(Entry entry);
	public Entry updateEntry(Entry entry);
	public void deleteEntry(Entry entry);
	public Entry findEntryById(int id);
	public List<Entry> findAllEntries();
	public List<Entry> findByUserId(int id);
}

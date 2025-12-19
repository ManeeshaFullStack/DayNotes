package com.SpringBoot.dayNotes.Service;

import java.util.List;

import org.springframework.stereotype.Service;

import com.SpringBoot.dayNotes.Entity.Entry;
import com.SpringBoot.dayNotes.Repository.EntryRepository;


@Service
public class EntryServiceImpl implements EntryService {
	private EntryRepository  entryRepository;
	// no need of @Autowiring in Spring boot
	public EntryServiceImpl(EntryRepository entryRepository) {
		super();
		this.entryRepository = entryRepository;
	}

	@Override
	public Entry saveEntry(Entry entry) {
		return entryRepository.save(entry);
	}

	@Override
	public Entry updateEntry(Entry entry) {
		return entryRepository.save(entry);
	}

	@Override
	public void deleteEntry(Entry entry) {
		entryRepository.delete(entry);
	}

	@Override
	public Entry findEntryById(int id) {
		return entryRepository.findById(id).get();
	}

	@Override
	public List<Entry> findAllEntries() {
		return entryRepository.findAll();
	}

	@Override
	public List<Entry> findByUserId(int id) {
		return entryRepository.findByUserId(id);
	}

}

package com.SpringBoot.dayNotes.Repository;

import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;

import com.SpringBoot.dayNotes.Entity.Entry;

public interface EntryRepository extends JpaRepository<Entry, Integer> {

	@Query(value="select * from entries where userId = :id", nativeQuery=true)
	public List<Entry> findByUserId(int id);
}

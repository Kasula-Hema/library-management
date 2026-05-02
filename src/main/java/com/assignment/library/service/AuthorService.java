package com.assignment.library.service;

import com.assignment.library.entity.Author;
import com.assignment.library.repository.AuthorRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class AuthorService {

    @Autowired
    private AuthorRepository authorRepository;

    // Get all authors
    public List<Author> getAllAuthors() {
        return authorRepository.findAll();
    }

    // Get author by id
    public Author getAuthorById(Long id) {
        return authorRepository.findById(id)
                .orElseThrow(() -> new RuntimeException("Author not found"));
    }

    // Save author
    public Author saveAuthor(Author author) {
        return authorRepository.save(author);
    }

    // Update author
    public Author updateAuthor(Long id, Author updatedAuthor) {
        Author author = getAuthorById(id);
        author.setName(updatedAuthor.getName());
        author.setNationality(updatedAuthor.getNationality());
        author.setEmail(updatedAuthor.getEmail());
        return authorRepository.save(author);
    }
}
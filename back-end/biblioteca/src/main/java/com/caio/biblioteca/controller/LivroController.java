package com.caio.biblioteca.controller;

import com.caio.biblioteca.model.Livro;
import com.caio.biblioteca.repository.LivroRepository;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/livros")
@CrossOrigin(origins = "*") // allow frontend requests
public class LivroController {

    private final LivroRepository repository;

    public LivroController(LivroRepository repository) {
        this.repository = repository;
    }

    @GetMapping
    public List<Livro> getAll() {
        return repository.findAll();
    }

    @GetMapping("/{id}")
    public Livro getById(@PathVariable String id) {
        return repository.findById(id).orElseThrow(() -> new RuntimeException("Livro não encontrado"));
    }

    @PostMapping
    public Livro create(@RequestBody Livro livro) {
        return repository.save(livro);
    }

    @PutMapping("/{id}")
    public Livro update(@PathVariable Long id, @RequestBody Livro livro) {
        livro.setId(id); // id is now Long
        return repository.save(livro);
    }

    @DeleteMapping("/{id}")
    public void delete(@PathVariable String id) {
        repository.deleteById(id);
    }
}

package com.project.pokedexprojectgroup5.Service;

import com.project.pokedexprojectgroup5.Model.Pokemon;
import com.project.pokedexprojectgroup5.Model.PokemonType;
import com.project.pokedexprojectgroup5.Repository.PokemonRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Optional;

@Service
public class PokemonService implements PokemonServiceInterface
{
    /*
        @Service            This annotation is used to indicates that this class performs some service tasks
        @Autowired          This annotation is used for automatic dependency injection in Spring.
        @Override           This annotation is used to indicate that a method declaration is intended to override
                            a method declaration in a super class
     */

    // Object for the pokémon repository
    private final PokemonRepository pokemonRepository;

    // Constructor for the PokemonService
    @Autowired
    public PokemonService(PokemonRepository pokemonRepository) {
        this.pokemonRepository = pokemonRepository;
    }

    // Method to get all pokémon
    @Override
    public List<Pokemon> getAllPokemon() {
        return pokemonRepository.findAll();
    }

    // Method to get specific pokémon by using its id
    @Override
    public Optional<Pokemon> getPokemonById(int id) {
        return pokemonRepository.findById(id);
    }

    // Method to get specific pokémon by its name
    @Override
    public List<Pokemon> getPokemonByName(String name) {
        return pokemonRepository.findByName(name);
    }

    // Method to get all pokémon with the same type
    @Override
    public List<Pokemon> getPokemonByType(PokemonType type) {
        return pokemonRepository.findByType1OrType2(type.toString());
    }

    // Method to save the pokémon
    @Override
    public void savePokemon(Pokemon pokemon) {
        pokemonRepository.save(pokemon);
    }

    // Method to delete a pokémon by id
    @Override
    public void deletePokemon(int id) {
        pokemonRepository.deleteById(id);
    }
}
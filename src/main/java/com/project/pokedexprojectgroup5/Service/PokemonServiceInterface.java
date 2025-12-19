package com.project.pokedexprojectgroup5.Service;

import com.project.pokedexprojectgroup5.Model.Pokemon;
import com.project.pokedexprojectgroup5.Model.PokemonType;

import java.util.List;
import java.util.Optional;

public interface PokemonServiceInterface
{
    // Method for getting All Pokemon
    List<Pokemon> getAllPokemon();
    // Method for getting pokemon by ID
    Optional<Pokemon> getPokemonById(int id);
    // Method for getting the Pokemon by name
    List<Pokemon> getPokemonByName(String name);
    // Method for getting the Pokemon by type
    List<Pokemon> getPokemonByType(PokemonType type);
    // Method for saving Pokemon Data
    void savePokemon(Pokemon pokemon);
    // Method fpt deleting the pokemon
    void deletePokemon(int id);
}

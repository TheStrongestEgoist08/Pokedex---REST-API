package com.project.pokedexprojectgroup5.Controller;

import com.project.pokedexprojectgroup5.Model.Pokemon;
import com.project.pokedexprojectgroup5.Model.PokemonDTO;
import com.project.pokedexprojectgroup5.Model.PokemonType;
import com.project.pokedexprojectgroup5.Service.PokemonService;

import jakarta.validation.Valid;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.validation.BindingResult;
import org.springframework.validation.FieldError;
import org.springframework.web.bind.annotation.*;

import java.util.HashMap;
import java.util.List;
import java.util.Optional;

@RestController
@RequestMapping("/api/pokemon")
public class PokemonController
{
    /*
        @RestController         This annotation is used to indicates that this class defines RESTful web services.
        @RequestMapping         This annotation is used to is used to map HTTP requests
        @Autowired              This annotation is used to is used for automatic dependency injection in Spring.
        @GetMapping             This annotation is used for handling HTTP GET Request (Retrieving data)
        @PostMapping            This annotation is used for handling HTTP POST Request (Adding data)
        @PutMapping             This annotation is used for handling HTTP PUT Request (Updating data)
        @DeleteMapping          This annotation is used for handling HTTP DELETE Request (Deleting data)

        @PathVariable           This annotation grabs specific parts of the URL that clients send in their requests.
        @Valid                  This annotation is used for validating data inputs
        @RequestBody            This annotation takes data from clients (like JSON) and turns it into usable Java objects
     */

    // Object for PokemonService
    private final PokemonService pokemonService;

    // Constructor for PokemonController
    @Autowired
    public PokemonController(PokemonService pokemonService) {
        this.pokemonService = pokemonService;
    }

    @GetMapping("/showAllPokemon")
    public List<Pokemon> getAllPokemon() {
        // return all the Pokemon using the getAllPokemon method
        return pokemonService.getAllPokemon();
    }

    @GetMapping("/getPokemonByID/{id}")
    public ResponseEntity<?> getPokemonById(@PathVariable int id) {

        /*
            Create an object for the Optional class for Pokemon
            Set the value of the object by calling the getPokemonById Method from the pokemonServiceObject
         */

        Optional<Pokemon> pokemon = pokemonService.getPokemonById(id);

        // Check if the Pokemon is present
        if (pokemon.isPresent()) {
            return ResponseEntity.ok(pokemon);
            // Status 200 ok then it will show the Pokemon in JSON format
        } else {
            return ResponseEntity.notFound().build();
            // Status 404 not found
        }
    }

    @GetMapping("/getPokemonByName/{name}")
    public ResponseEntity<?> getPokemonByName(@PathVariable String name) {

        /*
            Create an object for the list of Pokemon
            Set the value of the object by calling the getPokemonByName Method from the pokemonServiceObject
         */

        List<Pokemon> pokemon = pokemonService.getPokemonByName(name);

        // Check if the Pokemon list was not empty
        if(!pokemon.isEmpty()) {
            return ResponseEntity.ok(pokemon);
            // Status 200 ok then it will show the Pokemon in JSON format
        } else {
            return ResponseEntity.notFound().build();
            // Status 404 not found
        }
    }

    @GetMapping("/filterPokemonByType/{type}")
    public ResponseEntity<?> filterPokemonByType(@PathVariable String type) {
        try {
            /*
                Create an object for Pokemon type and set its value
                Create List of Pokemon and set the Pokemon value using the getPokemonByTypeMethod
             */
            PokemonType pokemonType = PokemonType.valueOf(type.toUpperCase());
            List<Pokemon> pokemonList = pokemonService.getPokemonByType(pokemonType);

            // Check if the list is not empty
            if (!pokemonList.isEmpty()) {
                return ResponseEntity.ok(pokemonList);
                // Status 200 ok then it will show the Pokemon in JSON format
            } else {
                return ResponseEntity.notFound().build();
                // Status 404 not found
            }
        } catch (IllegalArgumentException e) {
            // Catch error encountered while executing the method
            return ResponseEntity.badRequest().body("Invalid Pokémon type: " + type);
            // Status 400 bad request
        }
    }

    @PostMapping("/addPokemon")
    public ResponseEntity<Object> addPokemon(@Valid @RequestBody PokemonDTO pokemonDTO, BindingResult results) {
        // Check if there are validation errors in the request body
        if(results.hasErrors()) {
            // If there are errors, retrieve all errors
            var errors = results.getAllErrors();
            var errorMap = new HashMap<String, String>();

            // Iterate through each error and populate the error map
            for(int i = 0; i < errors.size(); i++) {
                var error = (FieldError) errors.get(i);
                errorMap.put(error.getField(), error.getDefaultMessage());
            }
            // Return a ResponseEntity with status 400 (Bad Request) and the error map in the body
            return ResponseEntity.badRequest().body(errorMap);
        }

        // Create object for pokemon
        Pokemon pokemon = new Pokemon();

        // Set the values of Pokemon values depending on the values of the Validated RequestBody pokemonDTO
        pokemon.setName(pokemonDTO.getName());
        pokemon.setType1(pokemonDTO.getType1());
        pokemon.setType2(pokemonDTO.getType2());
        pokemon.setHealth(pokemonDTO.getHealth());
        pokemon.setAttack(pokemonDTO.getAttack());
        pokemon.setDefense(pokemonDTO.getDefense());
        pokemon.setHeight(pokemonDTO.getHeight());
        pokemon.setWeight(pokemonDTO.getWeight());
        pokemon.setSignature_move(pokemonDTO.getSignature_move());
        pokemon.setShort_description(pokemonDTO.getShort_description());
        pokemon.setImage(pokemonDTO.getImage());

        // Save the Pokemon
        pokemonService.savePokemon(pokemon);

        // Status 200 ok then retrieve and show the Pokemon
        return ResponseEntity.ok(pokemon);
    }

    @PutMapping("/updatePokemon/{ID}")
    public ResponseEntity<Object> updatePokemon (@PathVariable int ID, @Valid @RequestBody PokemonDTO pokemonDTO, BindingResult result)
    {
        // Retrieve the Pokemon object by ID from the service
        Pokemon pokemon = pokemonService.getPokemonById(ID).orElse(null);

        // Check if the Pokemon with the given ID exists
        if (pokemon == null) {
            // If not found, return a ResponseEntity with status 404 (Not Found)
            return ResponseEntity.notFound().build();
        }

        // Check if there are validation errors in the request body
        if(result.hasErrors()) {
            // If there are errors, retrieve all errors
            var errors = result.getAllErrors();
            var errorsMap = new HashMap<String, String>();

            // Iterate through each error and populate the error map
            for(int i = 0; i < errors.size(); i++) {
                var error = (FieldError) errors.get(i);
                errorsMap.put(error.getField(), error.getDefaultMessage());
            }
            // Return a ResponseEntity with status 400 (Bad Request) and the error map in the body
            return ResponseEntity.badRequest().body(errorsMap);
        }

        // Update the attributes of the existing Pokemon object with values from pokemonDTO
        pokemon.setName(pokemonDTO.getName());
        pokemon.setType1(pokemonDTO.getType1());
        pokemon.setType2(pokemonDTO.getType2());
        pokemon.setHealth(pokemonDTO.getHealth());
        pokemon.setAttack(pokemonDTO.getAttack());
        pokemon.setDefense(pokemonDTO.getDefense());
        pokemon.setHeight(pokemonDTO.getHeight());
        pokemon.setWeight(pokemonDTO.getWeight());
        pokemon.setSignature_move(pokemonDTO.getSignature_move());
        pokemon.setShort_description(pokemonDTO.getShort_description());
        pokemon.setImage(pokemonDTO.getImage());

        // save the Pokemon
        pokemonService.savePokemon(pokemon);

        // Return a ResponseEntity with status 200 (OK) and the updated Pokemon object in the body
        return ResponseEntity.ok(pokemon);
    }

    @DeleteMapping("/deletePokemon/{id}")
    public ResponseEntity<?> deletePokemon(@PathVariable int id) {
        // check if the Pokemon with that id exist
        if (pokemonService.getPokemonById(id).isEmpty()) {
            return ResponseEntity.notFound().build();
            // Status 404 not found
        }
        pokemonService.deletePokemon(id);
        // delete Pokemon
        return ResponseEntity.ok("Pokemon deleted successfully");
        // Status 200 ok Pokemon Deleted Successfully
    }
}
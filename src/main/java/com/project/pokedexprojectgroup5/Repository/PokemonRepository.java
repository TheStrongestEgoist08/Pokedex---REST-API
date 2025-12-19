package com.project.pokedexprojectgroup5.Repository;

import com.project.pokedexprojectgroup5.Model.Pokemon;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
// Indicates that this interface is a repository and will be used to interact with the database
public interface PokemonRepository extends JpaRepository<Pokemon, Integer>
{
    /*
        @Repository     This annotation indicates that this interface is responsible on interacting with
                        the database.
        @Query          Annotation to define a custom query, specifying a SQL query
                        (nativeQuery = true indicates it's a native SQL query).
        @Param          Parameter annotation binding the method parameter to the SQL query parameter

        nativeQuery     It indicates that the query string provided in the value attribute of @Query
                        is written in native SQL dialect (e.g., MySQL, PostgreSQL) rather than JPQL
                        (Java Persistence Query Language) or HQL (Hibernate Query Language).
     */

    // Custom native query to find Pokémon by its name
    @Query(value = "SELECT * FROM gen1_pokedex_list WHERE Name = :name", nativeQuery = true)
    // Interface to find Pokemon by name
    List<Pokemon> findByName(@Param("name") String name);

    // Custom native query to get all Pokémon with the same type
    @Query(value = "SELECT * FROM gen1_pokedex_list WHERE Type1 = :type OR Type2 = :type", nativeQuery = true)
    // Interface to filter Pokemon by type
    List<Pokemon> findByType1OrType2(@Param("type") String type);
}
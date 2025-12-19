package com.project.pokedexprojectgroup5.Model;

// import for validation
import jakarta.validation.constraints.Min;
import jakarta.validation.constraints.NotNull;
import jakarta.validation.constraints.Size;

// Pokemon Data Transfer Object Class
public class PokemonDTO
{
    /*
        @NotNull Annotation indicates that the variable should not be empty
        @Min Annotation indicates the variable's minimum value
        @Size Annotation indicates the size of the String variable
     */

    // Attributes for the PokemonDTO class

    // Ensures the name is not null and provides a custom error message
    @NotNull(message = "Pokemon name is required")
    private String name;

    // Ensures the primary type is not null
    @NotNull(message = "Pokemon type is required")
    private PokemonType type1;

    // Secondary type can be null, so no validation is needed
    private PokemonType type2;

    // Ensures the health is at least 1
    @Min(1)
    private double health;

    // Ensures the attack is at least 1
    @Min(1)
    private double attack;

    // Ensures the defense is at least 1
    @Min(1)
    private double defense;

    // Ensures the height is non-negative
    @Min(0)
    private double height;

    // Ensures the weight is non-negative
    @Min(0)
    private double weight;

    // Ensures the signature move is not null
    @NotNull(message = "Signature move is required")
    private String signature_move;

    // Ensures the short description is not null
    @NotNull(message = "Short description is required")
    @Size(min = 1, max = 255, message = "Minimum of 5 characters, Maximum of 255 characters")
    private String short_description;

    // Ensures the image URL/path length is within the specified range
    @NotNull(message = "Image is required")
    @Size(min = 1, max = 255, message = "Minimum of 5 characters, Maximum of 255 characters")
    private String image;

    // Getters of each Attribute of the DTO class for getting the value of each attribute

    public String getName() {
        return name;
    }

    public PokemonType getType1() {
        return type1;
    }

    public PokemonType getType2() {
        return type2;
    }

    public double getHealth() {
        return health;
    }

    public double getAttack() {
        return attack;
    }

    public double getDefense() {
        return defense;
    }

    public double getHeight() {
        return height;
    }

    public double getWeight() {
        return weight;
    }

    public String getSignature_move() {
        return signature_move;
    }

    public String getShort_description() {
        return short_description;
    }

    public String getImage() {
        return image;
    }
}
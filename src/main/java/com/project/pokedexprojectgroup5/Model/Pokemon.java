package com.project.pokedexprojectgroup5.Model;

import jakarta.persistence.*;

@Entity
// Indicates that this class is an entity and will be mapped to a database table
@Table(name = "gen1_pokedex_list")
// Specifies the name of the database table to be used for mapping
public class Pokemon
{

    /*
        @Entity             indicates that the class is an entity
        @Table              Specifies the table where the entity will be stored
        @ID                 specifies the primary key of the entity
        @GeneratedValue     specifies the generation strategies for the values of primary keys
        .IDENTITY           specifies that the attribute is auto-increment
        @Column             specifies the column of the table
        name                indicates the name of the column
        nullable            indicates if the column data can be null or not
        columnDefinition    data type of the column
        unique              it ensures that the data input is unique [no duplicates]
        @Enumerated         Indicates that the Java enum type should be a string value in the database
     */

    @Id
    // Marks this field as the primary key
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    // Specifies that the primary key is auto-generated [Auto increment]
    private int id;

    // Maps this field to the 'Name' column
    @Column(name = "Name", nullable = false, columnDefinition = "VARCHAR(255)", unique = true)
    private String name;

    // Maps this field to the 'Type1' column
    @Enumerated(EnumType.STRING)
    @Column(name = "Type1", nullable = false, columnDefinition = "VARCHAR(50)")
    private PokemonType type1;

    // Maps this field to the 'Type2' column
    @Enumerated(EnumType.STRING)
    @Column(name = "Type2", columnDefinition = "VARCHAR(50)")
    private PokemonType type2;

    // Maps this field to the 'Health' column
    @Column(name = "Health", nullable = false)
    private double health;

    // Maps this field to the 'Attack' column
    @Column(name = "Attack", nullable = false)
    private double attack;

    // Maps this field to the 'Defense' column
    @Column(name = "Defense", nullable = false)
    private double defense;

    // Maps this field to the 'Height' column
    @Column(name = "Height", nullable = false)
    private double height;

    // Maps this field to the 'Weight' column
    @Column(name = "Weight", nullable = false)
    private double weight;

    // Maps this field to the 'Signature_Move' column
    @Column(name = "Signature_Move", nullable = false)
    private String signature_move;

    // Maps this field to the 'Short_Description' column
    @Column(name = "Short_Description", nullable = false)
    private String short_description;

    // Maps this field to the 'Image' column
    @Column(name = "Image", nullable = false)
    private String image;

    // empty constructor for the Pokémon class
    public Pokemon() {}

    // Getters for each attribute of Pokemon class
    public int getId() {
        return id;
    }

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

    // Setter for each attribute in the class
    public void setId(int id) {
        this.id = id;
    }

    public void setName(String name) {
        this.name = name;
    }

    public void setType1(PokemonType type1) {
        this.type1 = type1;
    }

    public void setType2(PokemonType type2) {
        this.type2 = type2;
    }

    public void setHealth(double health) {
        this.health = health;
    }

    public void setAttack(double attack) {
        this.attack = attack;
    }

    public void setDefense(double defense) {
        this.defense = defense;
    }

    public void setHeight(double height) {
        this.height = height;
    }

    public void setWeight(double weight) {
        this.weight = weight;
    }

    public void setSignature_move(String signature_move) {
        this.signature_move = signature_move;
    }

    public void setShort_description(String short_description) {
        this.short_description = short_description;
    }

    public void setImage(String image) {
        this.image = image;
    }
}
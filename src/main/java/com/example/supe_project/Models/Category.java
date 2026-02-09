package com.example.supe_project.Models;
import java.time.LocalDateTime;
import java.util.List;

public class Category {
    private Integer id;
    private String name;
    private String description;
    private LocalDateTime createdAt;
    private List<Gadget> gadgets;

    // Constructors
    public Category() {}

    public Category(String name, String description) {
        this.name = name;
        this.description = description;
    }

    // Getters and Setters
    public Integer getId() { return id; }
    public void setId(Integer id) { this.id = id; }

    public String getName() { return name; }
    public void setName(String name) { this.name = name; }

    public String getDescription() { return description; }
    public void setDescription(String description) { this.description = description; }

    public LocalDateTime getCreatedAt() { return createdAt; }
    public void setCreatedAt(LocalDateTime createdAt) { this.createdAt = createdAt; }

    public List<Gadget> getGadgets() { return gadgets; }
    public void setGadgets(List<Gadget> gadgets) { this.gadgets = gadgets; }

    @Override
    public String toString() {
        return "Category{" +
                "id=" + id +
                ", name='" + name + '\'' +
                '}';
    }
}
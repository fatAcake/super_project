package com.example.supe_project.Models;
import java.time.LocalDateTime;
import java.util.List;

public class Brand {
    private Integer id;
    private String name;
    private String country;
    private Integer foundedYear;
    private LocalDateTime createdAt;
    private List<Gadget> gadgets;

    // Constructors
    public Brand() {}

    public Brand(String name, String country, Integer foundedYear) {
        this.name = name;
        this.country = country;
        this.foundedYear = foundedYear;
    }

    // Getters and Setters
    public Integer getId() { return id; }
    public void setId(Integer id) { this.id = id; }

    public String getName() { return name; }
    public void setName(String name) { this.name = name; }

    public String getCountry() { return country; }
    public void setCountry(String country) { this.country = country; }

    public Integer getFoundedYear() { return foundedYear; }
    public void setFoundedYear(Integer foundedYear) { this.foundedYear = foundedYear; }

    public LocalDateTime getCreatedAt() { return createdAt; }
    public void setCreatedAt(LocalDateTime createdAt) { this.createdAt = createdAt; }

    public List<Gadget> getGadgets() { return gadgets; }
    public void setGadgets(List<Gadget> gadgets) { this.gadgets = gadgets; }

    @Override
    public String toString() {
        return "Brand{" +
                "id=" + id +
                ", name='" + name + '\'' +
                ", country='" + country + '\'' +
                '}';
    }
}
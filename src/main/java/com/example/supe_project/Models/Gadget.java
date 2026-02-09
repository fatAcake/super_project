package com.example.supe_project.Models;

import java.math.BigDecimal;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.util.List;



public class Gadget {
    private Integer id;
    private String name;
    private String model;
    private Category category;
    private Brand brand;
    private LocalDate releaseDate;
    private BigDecimal price;
    private String currency;
    private Integer stockQuantity;
    private Boolean isAvailable;
    private LocalDateTime createdAt;
    private LocalDateTime updatedAt;
    private List<Specification> specifications;
    private List<Image> images;
    private List<Review> reviews;

    // Constructors
    public Gadget() {}

    public Gadget(String name, String model, Category category, Brand brand,
                  LocalDate releaseDate, BigDecimal price, Integer stockQuantity) {
        this.name = name;
        this.model = model;
        this.category = category;
        this.brand = brand;
        this.releaseDate = releaseDate;
        this.price = price;
        this.currency = "USD";
        this.stockQuantity = stockQuantity;
        this.isAvailable = stockQuantity > 0;
    }

    // Getters and Setters
    public Integer getId() { return id; }
    public void setId(Integer id) { this.id = id; }

    public String getName() { return name; }
    public void setName(String name) { this.name = name; }

    public String getModel() { return model; }
    public void setModel(String model) { this.model = model; }

    public Category getCategory() { return category; }
    public void setCategory(Category category) { this.category = category; }

    public Brand getBrand() { return brand; }
    public void setBrand(Brand brand) { this.brand = brand; }

    public LocalDate getReleaseDate() { return releaseDate; }
    public void setReleaseDate(LocalDate releaseDate) { this.releaseDate = releaseDate; }

    public BigDecimal getPrice() { return price; }
    public void setPrice(BigDecimal price) { this.price = price; }

    public String getCurrency() { return currency; }
    public void setCurrency(String currency) { this.currency = currency; }

    public Integer getStockQuantity() { return stockQuantity; }
    public void setStockQuantity(Integer stockQuantity) {
        this.stockQuantity = stockQuantity;
        this.isAvailable = stockQuantity > 0;
    }

    public Boolean getIsAvailable() { return isAvailable; }
    public void setIsAvailable(Boolean isAvailable) { this.isAvailable = isAvailable; }

    public LocalDateTime getCreatedAt() { return createdAt; }
    public void setCreatedAt(LocalDateTime createdAt) { this.createdAt = createdAt; }

    public LocalDateTime getUpdatedAt() { return updatedAt; }
    public void setUpdatedAt(LocalDateTime updatedAt) { this.updatedAt = updatedAt; }

    public List<Specification> getSpecifications() { return specifications; }
    public void setSpecifications(List<Specification> specifications) {
        this.specifications = specifications;
    }

    public List<Image> getImages() { return images; }
    public void setImages(List<Image> images) { this.images = images; }

    public List<Review> getReviews() { return reviews; }
    public void setReviews(List<Review> reviews) { this.reviews = reviews; }

    // Helper methods
    public boolean isInStock() {
        return stockQuantity != null && stockQuantity > 0;
    }

    public void decrementStock(int quantity) {
        if (stockQuantity != null && stockQuantity >= quantity) {
            stockQuantity -= quantity;
            isAvailable = stockQuantity > 0;
        }
    }

    public void incrementStock(int quantity) {
        if (stockQuantity != null) {
            stockQuantity += quantity;
            isAvailable = true;
        }
    }

    @Override
    public String toString() {
        return "Gadget{" +
                "id=" + id +
                ", name='" + name + '\'' +
                ", model='" + model + '\'' +
                ", price=" + price +
                ", stock=" + stockQuantity +
                '}';
    }
}
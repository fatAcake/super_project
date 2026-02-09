package com.example.supe_project.Models;




public class Image {
    private Integer id;
    private Gadget gadget;
    private String imageUrl;
    private Boolean isPrimary;
    private Integer displayOrder;

    // Constructors
    public Image() {}

    public Image(Gadget gadget, String imageUrl, Boolean isPrimary, Integer displayOrder) {
        this.gadget = gadget;
        this.imageUrl = imageUrl;
        this.isPrimary = isPrimary;
        this.displayOrder = displayOrder;
    }

    // Getters and Setters
    public Integer getId() { return id; }
    public void setId(Integer id) { this.id = id; }

    public Gadget getGadget() { return gadget; }
    public void setGadget(Gadget gadget) { this.gadget = gadget; }

    public String getImageUrl() { return imageUrl; }
    public void setImageUrl(String imageUrl) { this.imageUrl = imageUrl; }

    public Boolean getIsPrimary() { return isPrimary; }
    public void setIsPrimary(Boolean isPrimary) { this.isPrimary = isPrimary; }

    public Integer getDisplayOrder() { return displayOrder; }
    public void setDisplayOrder(Integer displayOrder) { this.displayOrder = displayOrder; }

    @Override
    public String toString() {
        return "Image{" +
                "url='" + imageUrl + '\'' +
                ", primary=" + isPrimary +
                '}';
    }
}
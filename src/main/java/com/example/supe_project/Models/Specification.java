package com.example.supe_project.Models;

public class Specification {
    private Integer id;
    private Gadget gadget;
    private String specType;
    private String specName;
    private String specValue;

    // Constructors
    public Specification() {}

    public Specification(Gadget gadget, String specType, String specName, String specValue) {
        this.gadget = gadget;
        this.specType = specType;
        this.specName = specName;
        this.specValue = specValue;
    }

    // Getters and Setters
    public Integer getId() { return id; }
    public void setId(Integer id) { this.id = id; }

    public Gadget getGadget() { return gadget; }
    public void setGadget(Gadget gadget) { this.gadget = gadget; }

    public String getSpecType() { return specType; }
    public void setSpecType(String specType) { this.specType = specType; }

    public String getSpecName() { return specName; }
    public void setSpecName(String specName) { this.specName = specName; }

    public String getSpecValue() { return specValue; }
    public void setSpecValue(String specValue) { this.specValue = specValue; }

    @Override
    public String toString() {
        return "Specification{" +
                "type='" + specType + '\'' +
                ", name='" + specName + '\'' +
                ", value='" + specValue + '\'' +
                '}';
    }
}
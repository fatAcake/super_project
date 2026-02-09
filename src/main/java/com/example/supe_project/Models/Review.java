package com.example.supe_project.Models;

import java.time.LocalDateTime;

    public class Review {
        private Integer id;
        private Gadget gadget;
        private String userName;
        private Integer rating;
        private String comment;
        private LocalDateTime createdAt;

        // Constructors
        public Review() {}

        public Review(Gadget gadget, String userName, Integer rating, String comment) {
            this.gadget = gadget;
            this.userName = userName;
            this.rating = rating;
            this.comment = comment;
        }

        // Getters and Setters
        public Integer getId() { return id; }
        public void setId(Integer id) { this.id = id; }

        public Gadget getGadget() { return gadget; }
        public void setGadget(Gadget gadget) { this.gadget = gadget; }

        public String getUserName() { return userName; }
        public void setUserName(String userName) { this.userName = userName; }

        public Integer getRating() { return rating; }
        public void setRating(Integer rating) {
            if (rating != null && rating >= 1 && rating <= 5) {
                this.rating = rating;
            }
        }

        public String getComment() { return comment; }
        public void setComment(String comment) { this.comment = comment; }

        public LocalDateTime getCreatedAt() { return createdAt; }
        public void setCreatedAt(LocalDateTime createdAt) { this.createdAt = createdAt; }

        @Override
        public String toString() {
            return "Review{" +
                    "user='" + userName + '\'' +
                    ", rating=" + rating +
                    ", comment='" + comment + '\'' +
                    '}';
        }
    }


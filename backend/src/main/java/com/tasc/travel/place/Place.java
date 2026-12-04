package com.tasc.travel.place;

public record Place(
        Long id,
        String name,
        String city,
        double rating,
        String imageUrl,
        String category
) {}

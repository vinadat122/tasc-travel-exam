package com.tasc.travel.place;

import org.springframework.stereotype.Service;
import java.util.List;

@Service
public class PlaceService {
    public List<Place> getAllPlaces() {
        return List.of(
            new Place(1L, "Hội An", "Quảng Nam", 4.0,
                    "https://images.unsplash.com/photo-1559592413-7cec4d0cae2b?w=900&q=80", "Hotels"),
            new Place(2L, "Sài Gòn", "Hồ Chí Minh", 4.5,
                    "https://images.unsplash.com/photo-1583417319070-4a69db38a482?w=900&q=80", "Hotels"),
            new Place(3L, "Đà Nẵng", "Đà Nẵng", 4.8,
                    "https://images.unsplash.com/photo-1559592413-7cec4d0cae2b?w=900&q=80", "Hotels"),
            new Place(4L, "Hà Nội", "Hà Nội", 4.6,
                    "https://images.unsplash.com/photo-1528127269322-539801943592?w=900&q=80", "Hotels"),
            new Place(5L, "Đà Lạt", "Lâm Đồng", 4.7,
                    "https://images.unsplash.com/photo-1528127269322-539801943592?w=900&q=80", "Hotels"),
            new Place(6L, "Phú Quốc", "Kiên Giang", 4.9,
                    "https://images.unsplash.com/photo-1507521072027-98dc7a8a8a0f?w=900&q=80", "Hotels")
        );
    }
}

package com.example.roombook.controller;

import com.example.roombook.model.Reservation;
import com.example.roombook.model.Salle;
import org.springframework.web.bind.annotation.*;

import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.List;

@RestController
@RequestMapping("/api")
public class RoomBookController {

    private final List<Salle> salles = new ArrayList<>();
    private final List<Reservation> reservations = new ArrayList<>();

    public RoomBookController() {
        salles.add(new Salle("Salle A", 10));
        salles.add(new Salle("Salle B", 20));
        salles.add(new Salle("Salle C", 30));
    }

    @GetMapping("/salles")
    public List<Salle> getSalles() {
        return salles;
    }

    @GetMapping("/reservations")
    public List<Reservation> getReservations() {
        return reservations;
    }

    @PostMapping("/reservations")
    public Reservation createReservation(@RequestBody Reservation reservation) {
        reservations.add(reservation);
        return reservation;
    }

    @GetMapping("/health")
    public String health() {
        return "OK";
    }
}

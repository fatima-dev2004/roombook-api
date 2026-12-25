package com.example.roombook.model;

import org.junit.jupiter.api.Test;
import java.time.LocalDateTime;
import static org.junit.jupiter.api.Assertions.*;

class ReservationTest {

    @Test
    void testChevauchementPartiel() {
        Salle salle = new Salle("Salle A", 10);
        
        Reservation r1 = new Reservation(
            salle,
            LocalDateTime.of(2024, 1, 1, 10, 0),
            LocalDateTime.of(2024, 1, 1, 12, 0),
            "Alice"
        );
        
        Reservation r2 = new Reservation(
            salle,
            LocalDateTime.of(2024, 1, 1, 11, 0),
            LocalDateTime.of(2024, 1, 1, 13, 0),
            "Bob"
        );
        
        assertTrue(r1.chevauche(r2), "Les réservations devraient se chevaucher");
        assertTrue(r2.chevauche(r1), "Le chevauchement devrait être symétrique");
    }

    @Test
    void testPasDeChevauchement() {
        Salle salle = new Salle("Salle A", 10);
        
        Reservation r1 = new Reservation(
            salle,
            LocalDateTime.of(2024, 1, 1, 10, 0),
            LocalDateTime.of(2024, 1, 1, 12, 0),
            "Alice"
        );
        
        Reservation r2 = new Reservation(
            salle,
            LocalDateTime.of(2024, 1, 1, 12, 0),
            LocalDateTime.of(2024, 1, 1, 14, 0),
            "Bob"
        );
        
        assertFalse(r1.chevauche(r2), "Les réservations consécutives ne devraient pas se chevaucher");
    }

    @Test
    void testChevauchementSallesDifferentes() {
        Salle salleA = new Salle("Salle A", 10);
        Salle salleB = new Salle("Salle B", 20);
        
        Reservation r1 = new Reservation(
            salleA,
            LocalDateTime.of(2024, 1, 1, 10, 0),
            LocalDateTime.of(2024, 1, 1, 12, 0),
            "Alice"
        );
        
        Reservation r2 = new Reservation(
            salleB,
            LocalDateTime.of(2024, 1, 1, 11, 0),
            LocalDateTime.of(2024, 1, 1, 13, 0),
            "Bob"
        );
        
        assertFalse(r1.chevauche(r2), "Des réservations dans des salles différentes ne devraient pas se chevaucher");
    }

    @Test
    void testReservationIncluseDansUneAutre() {
        Salle salle = new Salle("Salle A", 10);
        
        Reservation r1 = new Reservation(
            salle,
            LocalDateTime.of(2024, 1, 1, 10, 0),
            LocalDateTime.of(2024, 1, 1, 14, 0),
            "Alice"
        );
        
        Reservation r2 = new Reservation(
            salle,
            LocalDateTime.of(2024, 1, 1, 11, 0),
            LocalDateTime.of(2024, 1, 1, 12, 0),
            "Bob"
        );
        
        assertTrue(r1.chevauche(r2), "Une réservation incluse dans une autre devrait être détectée");
        assertTrue(r2.chevauche(r1), "Le chevauchement devrait être symétrique");
    }
}

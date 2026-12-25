package com.example.roombook.model;

import org.junit.jupiter.api.Test;
import static org.junit.jupiter.api.Assertions.*;

class SalleTest {

    @Test
    void testEgaliteSalles() {
        Salle salle1 = new Salle("Salle A", 10);
        Salle salle2 = new Salle("Salle A", 20);
        
        assertEquals(salle1, salle2, "Deux salles avec le même nom devraient être égales");
    }

    @Test
    void testDifferencesSalles() {
        Salle salle1 = new Salle("Salle A", 10);
        Salle salle2 = new Salle("Salle B", 10);
        
        assertNotEquals(salle1, salle2, "Deux salles avec des noms différents ne devraient pas être égales");
    }

    @Test
    void testHashCode() {
        Salle salle1 = new Salle("Salle A", 10);
        Salle salle2 = new Salle("Salle A", 20);
        
        assertEquals(salle1.hashCode(), salle2.hashCode(), "Les salles égales devraient avoir le même hashCode");
    }

    @Test
    void testCapacite() {
        Salle salle = new Salle("Salle A", 25);
        
        assertEquals(25, salle.getCapacite());
        
        salle.setCapacite(30);
        assertEquals(30, salle.getCapacite());
    }
}

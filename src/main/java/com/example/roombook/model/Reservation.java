package com.example.roombook.model;

import java.time.LocalDateTime;

public class Reservation {
    private Salle salle;
    private LocalDateTime debut;
    private LocalDateTime fin;
    private String organisateur;

    public Reservation(Salle salle, LocalDateTime debut, LocalDateTime fin, String organisateur) {
        this.salle = salle;
        this.debut = debut;
        this.fin = fin;
        this.organisateur = organisateur;
    }

    public Salle getSalle() {
        return salle;
    }

    public void setSalle(Salle salle) {
        this.salle = salle;
    }

    public LocalDateTime getDebut() {
        return debut;
    }

    public void setDebut(LocalDateTime debut) {
        this.debut = debut;
    }

    public LocalDateTime getFin() {
        return fin;
    }

    public void setFin(LocalDateTime fin) {
        this.fin = fin;
    }

    public String getOrganisateur() {
        return organisateur;
    }

    public void setOrganisateur(String organisateur) {
        this.organisateur = organisateur;
    }

    /**
     * Vérifie si cette réservation chevauche une autre réservation
     */
    public boolean chevauche(Reservation autre) {
        return salle.equals(autre.salle) 
            && debut.isBefore(autre.fin) 
            && autre.debut.isBefore(fin);
    }
}

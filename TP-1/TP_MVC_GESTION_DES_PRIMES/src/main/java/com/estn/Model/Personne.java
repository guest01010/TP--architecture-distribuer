package com.estn.Model;

public class Personne {
    private String name;
    private String prenom;
    private int prime;
    public Personne() {}

    public Personne(String name, String prenom, int prime) {
        this.name = name;
        this.prenom = prenom;
        this.prime = prime;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public String getPrenom() {
        return prenom;
    }

    public void setPrenom(String prenom) {
        this.prenom = prenom;
    }

    public int getPrime() {
        return prime;
    }

    public void setPrime(int prime) {
        this.prime = prime;
    }
}

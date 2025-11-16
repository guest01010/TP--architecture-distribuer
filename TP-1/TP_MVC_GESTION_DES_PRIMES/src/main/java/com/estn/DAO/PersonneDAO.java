package com.estn.DAO;

import java.sql.*;
import java.time.LocalDate;
import java.time.Period;

import com.estn.Model.Personne;

public class PersonneDAO {

    private String url = "jdbc:mysql://localhost:3306/Personne";
    private String user = "root";
    private String pwd = "";

    public PersonneDAO() {
        try { Class.forName("com.mysql.jdbc.Driver"); }
        catch (ClassNotFoundException e) { e.printStackTrace(); }
    }

    public Personne getPersonneById(int id) {
        Personne P = new Personne();
        Date date = null;
        int Salaire = 0;

        try (Connection cn = DriverManager.getConnection(url, user, pwd);
             PreparedStatement ps = cn.prepareStatement("SELECT * FROM Personne WHERE id=?")) {

            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                P.setName(rs.getString("nom"));
                P.setPrenom(rs.getString("prenom"));
                date = rs.getDate("date_embauche");
                Salaire = rs.getInt("Salaire");
            }

  
                Period Pd = Period.between(LocalDate.parse(date.toString()), LocalDate.now());
                int Prime = Salaire + (Pd.getYears() * 500);
                P.setPrime(Prime);
        
        } catch (SQLException e) {
            e.printStackTrace();
        }

        return P;
    }
}
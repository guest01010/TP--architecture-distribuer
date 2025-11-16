package com.estn.Controller;

import com.estn.Model.Client;
import com.estn.Model.ClientDAO;
import java.sql.SQLException;
import java.util.List;

public class ClientController {
    private ClientDAO dao = new ClientDAO();

    public List<Client> getAllClients() throws SQLException {
        return dao.getAllClients();
    }

    public void addClient(String nom, String prenom, int age) throws SQLException {
        dao.addClient(new Client(nom, prenom, age));
    }

    public void updateClient(int id, String nom, String prenom, int age) throws SQLException {
        dao.updateClient(new Client(id, nom, prenom, age));
    }

    public void deleteClient(int id) throws SQLException {
        dao.deleteClient(id);
    }

    public Client getClient(int id) throws SQLException {
        return dao.getClientById(id);
    }

    public List<Client> searchClients(String keyword) throws SQLException {
        return dao.searchClients(keyword);
    }
}

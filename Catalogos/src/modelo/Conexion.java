/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package modelo;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;
import javax.swing.JOptionPane;

/**
 *
 * @author enriq
 */
public class Conexion {
    private Connection conex;
    private String url = "jdbc:postgresql://localhost:5432/comprasventasbsdt";
    private String usuary = "postgres";
    private String pass = "12345";
    
    public Connection conectar(){
        try{
            Class.forName("org.postgresql.Driver");
            conex=DriverManager.getConnection(url,usuary,pass);
            //JOptionPane.showMessageDialog(null, "conexion Exitosa");
        }catch(ClassNotFoundException e){
            JOptionPane.showMessageDialog(null, " Error: No se encontró el driver de PostgreSQL");
        }catch(SQLException e){
            JOptionPane.showMessageDialog(null, "Error en la conexion: "+e.getMessage());
        }
        return conex;
    }
    

}

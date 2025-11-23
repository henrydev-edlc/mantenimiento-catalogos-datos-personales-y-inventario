/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package modelo;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;
import javax.swing.JOptionPane;

/**
 *
 * @author enriq
 */
public class Consultas extends Conexion {

    public List<Metodos> Consultar(String comboSeleccionado) {
        Connection cn = conectar();
        PreparedStatement ps = null;
        ResultSet rs = null;
        List<Metodos> lista = new ArrayList<>();

        String sql = "SELECT NmFisicCat, NomPriKey, DesPriKey FROM cCatCatal WHERE DsCatCat = ?";
        try {
            ps = cn.prepareStatement(sql);
            ps.setString(1, comboSeleccionado);
            rs = ps.executeQuery();

            String catalogo = "";
            String clave = "";
            String descp = "";
            if (rs.next()) {
                catalogo = rs.getString("NmFisicCat");
                clave = rs.getString("NomPriKey");
                descp = rs.getString("DesPriKey");
            } else {
                throw new SQLException("Catálogo no encontrado para la descripción: " + comboSeleccionado);
            }

            // Validar nombres de tabla y columnas antes de usarlos
            if (catalogo.isEmpty() || clave.isEmpty() || descp.isEmpty()) {
                throw new SQLException("Información incompleta para generar consulta.");
            }

            String sql2 = "SELECT * FROM " + catalogo + " ORDER BY " + clave; // Ordenar por descripción
            ps = cn.prepareStatement(sql2);
            rs = ps.executeQuery();

            while (rs.next()) {
                Metodos m = new Metodos();
                m.setClave(rs.getInt(clave));
                m.setDescripcion(rs.getString(descp));
                lista.add(m);
            }

        } catch (SQLException e) {
            System.out.println("Error en la consulta: " + e.getMessage());
        } finally {
            try {
                if (cn != null) {
                    cn.close();
                }
            } catch (SQLException e) {
                System.err.println("Error al cerrar la conexión: " + e.getMessage());
            }
        }
        return lista;
    }

    public boolean registrar(Metodos m) {
        Connection cn = conectar();
        PreparedStatement ps = null;
        ResultSet rs = null;

        String sql = "SELECT NmFisicCat, NomPriKey, DesPriKey FROM cCatCatal WHERE DsCatCat=?";
        try {
            //System.out.println("Valor de Combo: " + m.getCombo()); // Verificar qué valor está siendo pasado
            ps = cn.prepareStatement(sql);
            ps.setString(1, m.getCombo());
            rs = ps.executeQuery();

            String catalogo = "";
            String clave = "";
            String descp = "";
            if (rs.next()) {
                catalogo = rs.getString("NmFisicCat");
                clave = rs.getString("NomPriKey");
                descp = rs.getString("DesPriKey");
            }

            if (catalogo.isEmpty() || clave.isEmpty() || descp.isEmpty()) {
                JOptionPane.showMessageDialog(null, "Valores de catálogo, clave o descripción no válidos.");
                return false;
            }

            // Verificación de la descripción existente
            String sql2 = "SELECT " + descp + " FROM " + catalogo + " WHERE " + descp + "=?";
            ps = cn.prepareStatement(sql2);
            ps.setString(1, m.getDescripcion());
            rs = ps.executeQuery();

            if (rs.next()) {
                JOptionPane.showMessageDialog(null, "Descripción Existente o repetida");
                return false;
            }

            String cvMax = "SELECT MAX(" + clave + ") AS max_cv FROM " + catalogo;
            ps = cn.prepareStatement(cvMax);
            rs = ps.executeQuery();

            int idnext = 0;
            if (rs.next()) {
                idnext = rs.getInt("max_cv");
            }

            idnext += 1;

            // Insertar el nuevo registro
            String sql3 = "INSERT INTO " + catalogo + " (" + clave + "," + descp + ") values(?,?)";
            ps = cn.prepareStatement(sql3);
            ps.setInt(1, idnext);
            ps.setString(2, m.getDescripcion());
            ps.execute();
            return true;

        } catch (Exception e) {
            e.printStackTrace(); // Para un mejor diagnóstico del error
            JOptionPane.showMessageDialog(null, "Error: " + e.getMessage());
            return false;
        } finally {
            try {
                if (rs != null) {
                    rs.close();
                }
                if (ps != null) {
                    ps.close();
                }
                if (cn != null) {
                    cn.close();
                }
            } catch (Exception e) {
                System.err.println(e);
            }
        }
    }

    public boolean modificar(Metodos m) {
        PreparedStatement ps = null;
        ResultSet rs = null;
        Connection cn = conectar();
        String sql = "SELECT NmFisicCat,NomPriKey,DesPriKey FROM cCatCatal WHERE DsCatCat=?";
        try {
            ps = cn.prepareStatement(sql);
            ps.setString(1, m.getCombo());
            //System.out.println(""+m.getCombo());
            rs = ps.executeQuery();

            String catalogo = "";
            String clave = "";
            String descp = "";
            if (rs.next()) {
                catalogo = rs.getString("NmFisicCat");
                clave = rs.getString("NomPriKey");
                descp = rs.getString("DesPriKey");
            }

            String sqlCheck = "SELECT 1 FROM " + catalogo + " WHERE " + descp + " = ? AND " + clave + "!=?";
            String sqlUpdate = "UPDATE " + catalogo + " SET " + descp + " = ? WHERE " + clave + " = ?";

            ps = cn.prepareStatement(sqlCheck);
            ps.setString(1, m.getDescripcion());
            ps.setInt(2, m.getClave());
            rs = ps.executeQuery();

            if (rs.next()) {
                JOptionPane.showMessageDialog(null, "Descripción existente o repetida");
                return false;
            }

            // Realizar la actualización si no existe
            ps = cn.prepareStatement(sqlUpdate);
            ps.setString(1, m.getDescripcion());
            ps.setInt(2, m.getClave());

            int rowsAffected = ps.executeUpdate();
            return rowsAffected > 0;

        } catch (SQLException e) {
            JOptionPane.showMessageDialog(null, "Error al modificar: " + e.getMessage());
            return false;
        } finally {
            try {
                if (rs != null) {
                    rs.close();
                }
                if (ps != null) {
                    ps.close();
                }
                if (cn != null) {
                    cn.close();
                }
            } catch (SQLException e) {
                System.err.println("Error al cerrar conexión: " + e.getMessage());
            }
        }
    }

    public boolean eliminar(Metodos m) {
        PreparedStatement ps = null;
        ResultSet rs = null;
        Connection cn = conectar();

        // Paso 1: Obtener la información del catálogo seleccionado
        String sqlCatalogo = "SELECT NmFisicCat, NomPriKey, DesPriKey FROM cCatCatal WHERE DsCatCat = ?";
        try {
            ps = cn.prepareStatement(sqlCatalogo);
            ps.setString(1, m.getCombo());
            rs = ps.executeQuery();

            String catalogo = "";
            String clave = "";
            String descp = "";
            if (rs.next()) {
                catalogo = rs.getString("NmFisicCat");
                clave = rs.getString("NomPriKey");
                descp = rs.getString("DesPriKey");
            } else {
                JOptionPane.showMessageDialog(null, "No se encontró el catálogo seleccionado.");
                return false;
            }

            // Paso 2: Verificar si la clave está siendo utilizada en las tablas correspondientes
            boolean verif = false;

            // Verificar si el catálogo pertenece a las tablas de personas (mdtperson)
            if (catalogo.equals("cnombre") || catalogo.equals("cgenero")
                    || catalogo.equals("cpuesto") || catalogo.equals("ctpperson") || catalogo.equals("caficion")) {

                // Verificar en mdtperson
                String sqlCheckUsoMDTPerson = "SELECT 1 FROM mdtperson WHERE " + clave + " = ? LIMIT 1";
                ps = cn.prepareStatement(sqlCheckUsoMDTPerson);
                ps.setInt(1, m.getClave());
                rs = ps.executeQuery();

                if (rs.next()) {
                    JOptionPane.showMessageDialog(null, "No se puede eliminar el registro porque está en uso");
                    return false;
                } else {
                    verif = true; // Sólo se cambia a true si no se encontró el registro en mdtperson
                }

            }

            // En el caso especial de apellidos, hay que revisar dos columnas (cvapepat, cvapemat)
            if (catalogo.equals("capellido")) {
                String sqlCheckUsoMDTPersonApellido = "SELECT 1 FROM mdtperson WHERE cvapepat = ? OR cvapemat = ? LIMIT 1";
                ps = cn.prepareStatement(sqlCheckUsoMDTPersonApellido);
                ps.setInt(1, m.getClave());
                ps.setInt(2, m.getClave());
                rs = ps.executeQuery();

                if (rs.next()) {
                    JOptionPane.showMessageDialog(null, "No se puede eliminar el registro porque está en uso");
                    return false;
                }
            }

            // Verificar si el catálogo pertenece a las tablas de dirección (mdireccion)
            if (verif == false && (catalogo.equals("ccolonia") || catalogo.equals("cmunicipio") || catalogo.equals("cciudad")) || catalogo.equals("ccalle")) {
                String sqlCheckUsoMDireccion = "SELECT 1 FROM mdireccion WHERE " + clave + " = ? LIMIT 1";
                ps = cn.prepareStatement(sqlCheckUsoMDireccion);
                ps.setInt(1, m.getClave());
                rs = ps.executeQuery();

                if (rs.next()) {
                    JOptionPane.showMessageDialog(null, "No se puede eliminar el registro porque está en uso");
                    return false;
                }
            }

            // Si pasa ambas verificaciones, puede continuar con la eliminación
            // Paso 4: Confirmación para eliminar el registro
            int confirm = JOptionPane.showConfirmDialog(null,
                    "¿Está seguro de que desea eliminar este registro?",
                    "Confirmar Eliminación", JOptionPane.YES_NO_OPTION);

            if (confirm != JOptionPane.YES_OPTION) {
                return false;
            }

            // Paso 5: Procedemos a eliminar el registro del catálogo
            String sqlDelete = "DELETE FROM " + catalogo + " WHERE " + clave + " = ? AND " + descp + " = ?";
            ps = cn.prepareStatement(sqlDelete);
            ps.setInt(1, m.getClave());           // Valor de la clave para la eliminación
            ps.setString(2, m.getDescripcion());  // Descripción a eliminar
            int filasAfectadas = ps.executeUpdate();

            return filasAfectadas > 0; // Si se eliminaron filas, retorna true

        } catch (SQLException e) {
            System.out.println("Error al eliminar: " + e.getMessage());
            return false;
        } finally {
            try {
                if (rs != null) {
                    rs.close();
                }
                if (ps != null) {
                    ps.close();
                }
                if (cn != null) {
                    cn.close();
                }
            } catch (SQLException e) {
                System.err.println("Error al cerrar conexión: " + e.getMessage());
            }
        }
    }

    public List<String> obtenerDescripcionesDeCatalogos() {
        PreparedStatement ps = null;
        ResultSet rs = null;
        Connection cn = conectar();

        List<String> descripciones = new ArrayList<>();
        try {
            String sql = "SELECT DsCatCat FROM cCatCatal ORDER BY CvCatCat"; // Ordenar si es necesario
            ps = cn.prepareStatement(sql);
            rs = ps.executeQuery();

            while (rs.next()) {
                descripciones.add(rs.getString("DsCatCat")); // Agregar cada descripción a la lista
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return descripciones;
    }

}

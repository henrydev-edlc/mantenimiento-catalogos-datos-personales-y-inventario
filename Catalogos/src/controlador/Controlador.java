/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package controlador;

import java.awt.event.ActionEvent;
import java.awt.event.ActionListener;
import java.util.ArrayList;
import java.util.List;
import javax.swing.JOptionPane;
import javax.swing.event.DocumentEvent;
import javax.swing.event.DocumentListener;
import javax.swing.table.DefaultTableModel;
import modelo.Metodos;
import modelo.Consultas;
import vista.Vista;

/**
 *
 * @author enriq
 */
public class Controlador implements ActionListener {

    private Metodos m;
    private Consultas cs;
    private Vista vis;

    public Controlador(Metodos m, Consultas cs, Vista vis) {
        this.m = m;
        this.cs = cs;
        this.vis = vis;
        this.vis.comboCtgo.addActionListener(this);
        this.vis.btn_borrar.addActionListener(this);
        this.vis.btn_nuevo.addActionListener(this);
        this.vis.btn_cancelar.addActionListener(this);
        this.vis.btn_salir.addActionListener(this);
        this.vis.btn_modificar.addActionListener(this);
        habilitarTextDescripConListener();
    }

    public void iniciar() {
        vis.setTitle("Catálogos");
        vis.setLocationRelativeTo(null);
        // Configurar estado inicial
        llenarComboBoxCatalogos(); // Llenar el combo box con las descripciones
        actualizarBotones(false);
        vis.txt_descrip.setEditable(false);
    }

    @Override
    public void actionPerformed(ActionEvent e) {
        if (e.getSource() == vis.comboCtgo) {
            int combo = vis.comboCtgo.getSelectedIndex();
            if (combo == 0) {
                actualizarBotones(false);
                limpiarTabla();
            } else {
                actualizarBotones(true);
                limpiarTabla();
                cargarTabla();
            }
        }

        int combo = vis.comboCtgo.getSelectedIndex();
        if (combo != 0) {
            if (e.getSource() == vis.btn_modificar) {
                modificarRegistro();
            } else if (e.getSource() == vis.btn_nuevo) {
                nuevoRegistro();
            } else if (e.getSource() == vis.btn_borrar) {
                eliminarRegistro();
            }
        }

        if (e.getSource() == vis.btn_cancelar) {
            clean();
            actualizarBotones(true);
            vis.btn_nuevo.setText("Nuevo");
            vis.btn_modificar.setText("Modificar");
            vis.txt_descrip.setEditable(false);
        }

        if (e.getSource() == vis.btn_salir) {
            vis.dispose();
        }
    }

    private void modificarRegistro() {
        if (vis.btn_modificar.getText().equals("Modificar")) {
            int selectedRow = vis.tabla.getSelectedRow();
            if (selectedRow == -1) {
                JOptionPane.showMessageDialog(null, "Seleccione un registro para modificar");
                return;
            }
            vis.btn_modificar.setText("Guardar");
            vis.btn_modificar.setEnabled(false); // Se habilita con el listener
            vis.txt_descrip.setEditable(true);
            vis.btn_nuevo.setEnabled(false);
            vis.btn_borrar.setEnabled(false);

            // Rellena el campo de texto
            String descripcionActual = (String) vis.tabla.getValueAt(selectedRow, 1);
            vis.txt_descrip.setText(descripcionActual);
            //c.setCv_catalogo((int) vis.tabla.getValueAt(selectedRow, 0));
            m.setClave((int) vis.tabla.getValueAt(selectedRow, 0));
        } else if (vis.btn_modificar.getText().equals("Guardar")) {
            if (vis.txt_descrip.getText().isEmpty()) {
                JOptionPane.showMessageDialog(null, "El campo de descripción está vacío");
                return;
            }
            String descripcion = vis.txt_descrip.getText();
            if (!descripcion.matches("[a-zA-Z0-9 áéíóúÁÉÍÓÚñÑ]*")) {
                JOptionPane.showMessageDialog(null, "No se aceptan caracteres especiales");
                vis.btn_modificar.setText("Modificar");
                vis.txt_descrip.setText(null);
                vis.txt_descrip.setEditable(false);
                vis.btn_nuevo.setEnabled(true);
                vis.btn_borrar.setEnabled(true);
                vis.btn_modificar.setEnabled(true);
                return;
            }

            // Verificar si el texto es solo números
            if (descripcion.matches("\\d+")) {
                JOptionPane.showMessageDialog(null, "La descripción no debe ser solo números.");
                return;
            }

            //c.setDs_catalogo(vis.txt_descrip.getText());
            m.setCombo(vis.comboCtgo.getSelectedItem().toString());
            m.setDescripcion(vis.txt_descrip.getText());
            if (cs.modificar(m)) {
                JOptionPane.showMessageDialog(null, "Registro modificado");
                cargarTabla();
                clean();
            } else {
                //JOptionPane.showMessageDialog(null, "No se pudo modificar el registro");
            }
            vis.btn_modificar.setText("Modificar");
            vis.txt_descrip.setText(null);
            vis.txt_descrip.setEditable(false);
            vis.btn_nuevo.setEnabled(true);
            vis.btn_borrar.setEnabled(true);
            vis.btn_modificar.setEnabled(true);
        }
    }

    private void nuevoRegistro() {
        String boton = vis.btn_nuevo.getText();
        if (boton.equals("Nuevo")) {
            vis.btn_nuevo.setText("Guardar");
            vis.txt_descrip.setEditable(true);
            vis.btn_modificar.setEnabled(false);
            vis.btn_borrar.setEnabled(false);
            vis.btn_nuevo.setEnabled(false); // Se habilita con el listener
        } else if (boton.equals("Guardar")) {
            if (vis.txt_descrip.getText().isEmpty()) {
                JOptionPane.showMessageDialog(null, "El campo de descripción está vacío. Por favor verifica.");
                return;
            }

            // Verificar si el texto contiene caracteres especiales no permitidos
            String descripcion = vis.txt_descrip.getText();
            if (!descripcion.matches("[a-zA-Z0-9 áéíóúÁÉÍÓÚñÑ]*")) {
                JOptionPane.showMessageDialog(null, "No se aceptan caracteres especiales");
                vis.btn_nuevo.setText("Nuevo");
                clean();
                vis.txt_descrip.setEditable(false);
                vis.btn_modificar.setEnabled(true);
                vis.btn_borrar.setEnabled(true);
                vis.btn_nuevo.setEnabled(true);
                return;
            }

            // Verificar si el texto es solo números
            if (descripcion.matches("\\d+")) {
                JOptionPane.showMessageDialog(null, "La descripción no debe ser solo números.");
                return;
            }

            //c.setDs_catalogo(vis.txt_descrip.getText());
            m.setCombo(vis.comboCtgo.getSelectedItem().toString());
            m.setDescripcion(vis.txt_descrip.getText());
            if (cs.registrar(m)) {
                JOptionPane.showMessageDialog(null, "Registro guardado");
                clean();
                cargarTabla();
            } else {
                //JOptionPane.showMessageDialog(null, "No se pudo guardar el registro");
            }
            // Restablecer estado inicial
            vis.btn_nuevo.setText("Nuevo");
            clean();
            vis.txt_descrip.setEditable(false);
            vis.btn_modificar.setEnabled(true);
            vis.btn_borrar.setEnabled(true);
            vis.btn_nuevo.setEnabled(true);
        }
    }

    private void eliminarRegistro() {
        int selectedRow = vis.tabla.getSelectedRow();
        if (selectedRow == -1) {
            JOptionPane.showMessageDialog(null, "Seleccione un registro para eliminar");
            return;
        }
        

        int clave = (int) vis.tabla.getValueAt(selectedRow, 0); // Columna 0: cvaficion
        String descp = (String) vis.tabla.getValueAt(selectedRow, 1); // Columna 1: dsaficion

        //c.setCv_catalogo(cvaficion);
        //c.setDs_catalogo(dsaficion);
        m.setCombo(vis.comboCtgo.getSelectedItem().toString());
        m.setClave(clave);
        m.setDescripcion(descp);

        if (cs.eliminar(m)) {
            clean();
            limpiarTabla();
            cargarTabla();
            JOptionPane.showMessageDialog(null, "Registro eliminado");
        } else {
            //JOptionPane.showMessageDialog(null, "No se pudo eliminar el registro");
        }
    }

    private void cargarTabla() {
        String comboSeleccionado = (String) vis.comboCtgo.getSelectedItem();

        if (comboSeleccionado == null || comboSeleccionado.equals("Seleccione un catálogo:")) {
            return;
        }

        List<Metodos> lista = cs.Consultar(comboSeleccionado);

        if (lista == null || lista.isEmpty()) {
            //JOptionPane.showMessageDialog(null, "Catalogo vacia");
            return;
        }

        DefaultTableModel modeloTabla = (DefaultTableModel) vis.tabla.getModel();
        modeloTabla.setRowCount(0);

        for (Metodos m : lista) {
            modeloTabla.addRow(new Object[]{m.getClave(), m.getDescripcion()});
        }
    }

    public void clean() {
        vis.txt_descrip.setText(null);
    }

    private void limpiarTabla() {
        DefaultTableModel modeloTabla = (DefaultTableModel) vis.tabla.getModel();
        modeloTabla.setRowCount(0); // Limpiar tabla
    }

    private void actualizarBotones(boolean estado) {
        vis.btn_borrar.setEnabled(estado);
        vis.btn_nuevo.setEnabled(estado);
        vis.btn_modificar.setEnabled(estado);
        vis.btn_cancelar.setEnabled(estado);
    }

    private void habilitarTextDescripConListener() {
        vis.txt_descrip.getDocument().addDocumentListener(new DocumentListener() {
            @Override
            public void insertUpdate(DocumentEvent e) {
                habilitarBotonGuardar();
            }

            @Override
            public void removeUpdate(DocumentEvent e) {
                habilitarBotonGuardar();
            }

            @Override
            public void changedUpdate(DocumentEvent e) {
                habilitarBotonGuardar();
            }

            private void habilitarBotonGuardar() {
                boolean textoPresente = !vis.txt_descrip.getText().isEmpty();
                if (vis.btn_nuevo.getText().equals("Guardar")) {
                    vis.btn_nuevo.setEnabled(textoPresente);
                }
                if (vis.btn_modificar.getText().equals("Guardar")) {
                    vis.btn_modificar.setEnabled(textoPresente);
                }
            }
        });
    }

    private void llenarComboBoxCatalogos() {
        List<String> descripciones = cs.obtenerDescripcionesDeCatalogos(); // Método para obtener las descripciones

        // No borrar el texto en la posición 0
        vis.comboCtgo.removeAllItems(); // Limpia solo si es necesario mantener la consistencia
        vis.comboCtgo.addItem("Seleccione un catálogo:"); // Agregar manualmente

        for (String descripcion : descripciones) {
            vis.comboCtgo.addItem(descripcion); // Llenar con descripciones a partir de la posición 1
        }
    }

}

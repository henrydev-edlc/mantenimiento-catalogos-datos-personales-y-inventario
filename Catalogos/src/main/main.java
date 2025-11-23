/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package main;

import controlador.Controlador;
import modelo.Metodos;
import modelo.Consultas;
import vista.Vista;

public class main {

    public static void main(String[] args) {
        Metodos met = new Metodos();    
        Consultas css = new Consultas();
        Vista vist = new Vista();

        Controlador control = new Controlador(met, css, vist);
        control.iniciar();
        vist.setVisible(true);
    }
    
}

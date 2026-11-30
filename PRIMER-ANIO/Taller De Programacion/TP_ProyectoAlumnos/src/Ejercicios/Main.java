/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Main.java to edit this template
 */
package Ejercicios;

/**
 *
 * @author Martiniano
 */
public class Main {

    /**
     * @param args the command line arguments
     */
    public static void main(String[] args) {
        Envio[] envios = new Envio[2];
        envios[0] = new EnvioEstandar("La Plata", 3);
        envios[1] = new EnvioExpress("Berisso", 2);
        for (int i = 0; i < envios.length; i++) {
            System.out.println(envios[i].calcularCosto());
        }
    }
    
}

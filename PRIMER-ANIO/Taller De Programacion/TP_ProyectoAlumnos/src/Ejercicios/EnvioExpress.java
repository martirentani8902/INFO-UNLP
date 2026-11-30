/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package Ejercicios;

/**
 *
 * @author Martiniano
 */
public class EnvioExpress extends Envio {
    
    public EnvioExpress(String destino, double peso){
        super(destino, peso);
    }
    
    public double calcularCosto() {
        double costo = 1800 + 350 * this.getPeso();
        return costo;
    }
}

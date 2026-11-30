/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package Ejercicios;

/**
 *
 * @author Martiniano
 */
public class EnvioEstandar extends Envio {
    
    public EnvioEstandar(String destino, double peso){
        super(destino, peso);
    }
    
    public double calcularCosto(){
        double costo = 1000 + (200 * this.getPeso());
        return costo;
    }
}

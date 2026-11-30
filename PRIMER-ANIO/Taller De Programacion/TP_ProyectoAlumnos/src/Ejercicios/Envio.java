/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Main.java to edit this template
 */
package Ejercicios;

/**
 *
 * @author Martiniano
 */
public abstract class Envio {
    private String destino;
    private double peso;
    
    public Envio(String destino, double peso){
        this.destino = destino;
        this.peso = peso;
    }
    
    public double getPeso(){
        return peso;
    }
    
    public abstract double calcularCosto();
    
    public String toString(){
        String aux = "Destino: " + destino + " Peso: " + peso;
        return aux;
    }

}

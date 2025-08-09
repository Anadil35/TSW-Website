package model;

import java.math.BigDecimal;

public class Ordine {
    private int idOrdine;
    private int idCliente;
    private String titolo;
    private String chiaveGioco;
    private int quantita;
    private double prezzo;


    public Ordine(int idOrdine, int idCliente, String titolo, String chiaveGioco, int quantita, double prezzo) {
        this.idOrdine = idOrdine;
        this.idCliente = idCliente;
        this.titolo = titolo;
        this.chiaveGioco = chiaveGioco;
        this.quantita = quantita;
        this.prezzo = prezzo;
    }

    public int getIdOrdine() {
        return idOrdine;
    }

    public void setIdOrdine(int idOrdine) {
        this.idOrdine = idOrdine;
    }  //operazione dell'amministratore

    public int getIdCliente() {
        return idCliente;
    }

    public void setIdCliente(int idCliente) {
        this.idCliente = idCliente;
    }  //operazione dell'amministratore

    public String getTitolo() {
        return titolo;
    }

    public void setTitolo(String titolo) {
        this.titolo = titolo;
    }  //operazione dell'amministratore

    public String getChiaveGioco() {
        return chiaveGioco;
    }

    public void setChiaveGioco(String chiaveGioco) {
        this.chiaveGioco = chiaveGioco;
    }  //operazione dell'amministratore

    public int getQuantita() {
        return quantita;
    }

    public void setQuantita(int quantita) {
        this.quantita = quantita;
    }  //operazione dell'amministratore

    public double getPrezzo() {
        return prezzo;
    }

    public void setPrezzo(double prezzo) {
        this.prezzo = prezzo;
    }  //operazione dell'amministratore
}

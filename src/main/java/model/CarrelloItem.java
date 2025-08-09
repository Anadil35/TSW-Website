package model;

public class CarrelloItem {
    private int idCliente;
    private int idVideogioco;
    private String titolo;
    private String chiaveGioco;
    private int quantita;
    private double prezzo;
    private String copertina;

    public CarrelloItem() {}

    public CarrelloItem(int idCliente,String titolo, String chiaveGioco, int quantita, double prezzo, String copertina) {
        this.idCliente = idCliente;
        this.titolo = titolo;
        this.chiaveGioco = chiaveGioco;
        this.quantita = quantita;
        this.prezzo = prezzo;
        this.copertina = copertina;
    }

    public int getIdCliente() {
        return idCliente;
    }

    public void setIdCliente(int idCliente) {
        this.idCliente = idCliente;
    }

    public String getTitolo() {
        return titolo;
    }

    public void setTitolo(String titolo) {
        this.titolo = titolo;
    }

    public String getChiaveGioco() {
        return chiaveGioco;
    }

    public void setChiaveGioco(String chiaveGioco) {
        this.chiaveGioco = chiaveGioco;
    }

    public int getQuantita() {
        return quantita;
    }

    public void setQuantita(int quantita) {
        this.quantita = quantita;
    }

    public int getIdVideogioco() {
        return idVideogioco;
    }

    public void setIdVideogioco(int idVideogioco) {
        this.idVideogioco = idVideogioco;
    }

    public double getPrezzo() {
        return prezzo;
    }

    public void setPrezzo(double prezzo) {
        this.prezzo = prezzo;
    }

    public String getCopertina() {
        return copertina;
    }

    public void setCopertina(String copertina) {
        this.copertina = copertina;
    }
}

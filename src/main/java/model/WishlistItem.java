package model;

public class WishlistItem {
    private int idCliente;
    private String titolo;
    public String chiaveGioco;

    public WishlistItem() {}

    public WishlistItem(int idCliente, String titolo, String chiaveGioco) {
        this.idCliente = idCliente;
        this.titolo = titolo;
        this.chiaveGioco = chiaveGioco;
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
}

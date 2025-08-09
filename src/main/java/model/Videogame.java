package model;


public class Videogame {
    private int id;
    private String titolo, genere, descrizione, chiaveGioco;
    private Double prezzo;
    private String produttore;
    private String copertina;


    public Videogame(int id, String titolo, String genere, String descrizione, Double prezzo, String chiaveGioco, String urlCopertina, String produttore ) {
        this.id = id;
        this.titolo = titolo;
        this.genere = genere;
        this.descrizione = descrizione;
        this.chiaveGioco = chiaveGioco;
        this.prezzo = prezzo;
        this.copertina = urlCopertina;
        this.produttore = produttore;
    }

    public Videogame() {
    }

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }  //operazione dell'amministratore

    public String getGenere() {
        return genere;
    }

    public void setGenere(String genere) {
        this.genere = genere;
    }  //operazione dell'amministratore

    public String getTitolo() {
        return titolo;
    }

    public void setTitolo(String titolo) {
        this.titolo = titolo;
    }  //operazione dell'amministratore

    public String getDescrizione() {
        return descrizione;
    }

    public void setDescrizione(String descrizione) {
        this.descrizione = descrizione;
    } //operazione dell'amministratore

    public String getChiaveGioco() {
        return chiaveGioco;
    }

    public void setChiaveGioco(String chiaveGioco) {
        this.chiaveGioco = chiaveGioco;
    }  //operazione dell'amministratore

    public double getPrezzo() {
        return prezzo;
    }

    public void setPrezzo(double prezzo) {
        this.prezzo = prezzo;
    }

    public String getProduttore() {
        return produttore;
    }

    public void setProduttore(String produttore) {
        this.produttore = produttore;
    }

    public String getCopertina() {
        return copertina;
    }

    public void setCopertina(String copertina) {
        this.copertina = copertina;
    }
}

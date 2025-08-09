package model;

public class Customer {
        private int idCliente;
        private String nome;
        private String cognome;
        private String indirizzo;
        private String email;
        private String password;

        public Customer() {
        }

        public Customer(int idCliente, String nome, String cognome, String indirizzo, String email, String password) {
            this.idCliente = idCliente;
            this.nome = nome;
            this.cognome = cognome;
            this.indirizzo = indirizzo;
            this.email = email;
            this.password = password;
        }

        public int getIdCliente() {
            return idCliente;
        }

        public void setIdCliente(int idCliente) {
            this.idCliente = idCliente;
        }

        public String getNome() {
            return nome;
        }

        public void setNome(String nome) {
            this.nome = nome;
        }

        public String getCognome() {
            return cognome;
        }

        public void setCognome(String cognome) {
            this.cognome = cognome;
        }

        public String getIndirizzo() {
            return indirizzo;
        }

        public void setIndirizzo(String indirizzo) {
            this.indirizzo = indirizzo;
        }

        public String getEmail() {
            return email;
        }

        public void setEmail(String email) {
            this.email = email;
        }

        public String getPassword() {
            return password;
        }

        public void setPassword(String password) {
            this.password = password;
        }
}

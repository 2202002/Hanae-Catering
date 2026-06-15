package modeli;

import java.math.BigDecimal;

public class Proizvod {
    private int proizvod_id;
    private String ime_proizvoda;
    private int kategorija_id;
    private String opis;
    private BigDecimal cena;
    private String slikaURL;  

    public Proizvod() {}

    public Proizvod(int proizvod_id, String ime_proizvoda, int kategorija_id, String opis, BigDecimal cena, String slikaURL) {
        this.proizvod_id = proizvod_id;
        this.ime_proizvoda = ime_proizvoda;
        this.kategorija_id = kategorija_id;
        this.opis = opis;
        this.cena = cena;
        this.slikaURL = slikaURL;
    }

   
    public int getProizvod_id() {
        return proizvod_id;
    }

    public void setProizvod_id(int proizvod_id) {
        this.proizvod_id = proizvod_id;
    }

    public String getIme_proizvoda() {
        return ime_proizvoda;
    }

    public void setIme_proizvoda(String ime_proizvoda) {
        this.ime_proizvoda = ime_proizvoda;
    }

    public int getKategorija_id() {
        return kategorija_id;
    }

    public void setKategorija_id(int kategorija_id) {
        this.kategorija_id = kategorija_id;
    }

    public String getOpis() {
        return opis;
    }

    public void setOpis(String opis) {
        this.opis = opis;
    }

    public BigDecimal getCena() {
        return cena;
    }

    public void setCena(BigDecimal cena) {
        this.cena = cena;
    }

    public String getSlikaURL() {
        return slikaURL;
    }

    public void setSlikaURL(String slikaURL) {
        this.slikaURL = slikaURL;
    }
}

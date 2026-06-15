package modeli;

import java.util.Date;

public class Narudzbina {
    private int narudzbina_id;
    private Korisnik korisnik;
    private Proizvod proizvod; 
    private Paket paket;       
    private String tip;        
    private Date datum;

    public Narudzbina() {}

    
    public Narudzbina(int narudzbina_id, Korisnik korisnik, Proizvod proizvod, Paket paket, String tip, Date datum) {
        this.narudzbina_id = narudzbina_id;
        this.korisnik = korisnik;
        this.proizvod = proizvod;
        this.paket = paket;
        this.tip = tip;
        this.datum = datum;
    }

    

    public int getNarudzbina_id() {
        return narudzbina_id;
    }

    public void setNarudzbina_id(int narudzbina_id) {
        this.narudzbina_id = narudzbina_id;
    }

    public Korisnik getKorisnik() {
        return korisnik;
    }

    public void setKorisnik(Korisnik korisnik) {
        this.korisnik = korisnik;
    }

    public Proizvod getProizvod() {
        return proizvod;
    }

    public void setProizvod(Proizvod proizvod) {
        this.proizvod = proizvod;
    }

    public Paket getPaket() {
        return paket;
    }

    public void setPaket(Paket paket) {
        this.paket = paket;
    }

    public String getTip() {
        return tip;
    }

    public void setTip(String tip) {
        this.tip = tip;
    }

    public Date getDatum() {
        return datum;
    }

    public void setDatum(Date datum) {
        this.datum = datum;
    }
}


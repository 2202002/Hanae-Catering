package database;

import modeli.Korisnik;
import modeli.Proizvod;
import modeli.Role;

import java.math.BigDecimal;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import modeli.Kategorija;
import modeli.Narudzbina;
import modeli.Paket;

public class DBUtil {

   
    public static Korisnik getKorisnikByUsername(String username) throws Exception {
        String sql = "SELECT u.*, r.role_id, r.naziv_role FROM korisnik u JOIN role r ON u.role_id = r.role_id WHERE u.username = ?";
        try (Connection conn = DBKonekcija.getKonekcija();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, username);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    Role role = new Role(rs.getInt("role_id"), rs.getString("naziv_role"));

                    Korisnik k = new Korisnik();
                    k.setKorisnik_id(rs.getInt("korisnik_id"));
                    k.setUsername(rs.getString("username"));
                    k.setSifra(rs.getString("sifra"));
                    k.setIme(rs.getString("ime"));
                    k.setPrezime(rs.getString("prezime"));
                    k.setEmail(rs.getString("email"));
                    k.setRole(role);

                    System.out.println("Korisnik: " + k.getUsername() + ", Role ID: " + role.getRole_id() + ", Role naziv: " + role.getNaziv_role());
                    return k;
                }
            }
        }
        return null;
    }

    
    public static List<Proizvod> getProizvodiByKategorija(int kategorijaId) throws SQLException {
        String sql = "SELECT * FROM proizvod WHERE kategorija_id = ?";
        List<Proizvod> lista = new ArrayList<>();

        try (Connection conn = DBKonekcija.getKonekcija();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, kategorijaId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    Proizvod p = new Proizvod();
                    p.setProizvod_id(rs.getInt("proizvod_id"));
                    p.setIme_proizvoda(rs.getString("ime_proizvoda"));
                    p.setKategorija_id(rs.getInt("kategorija_id"));
                    p.setOpis(rs.getString("opis"));
                    p.setCena(rs.getBigDecimal("cena"));
                    p.setSlikaURL(rs.getString("slikaURL"));
                    lista.add(p);
                }
            }
        }
        return lista;
    }

    
    public static boolean updateCenaProizvoda(int proizvodId, BigDecimal novaCena) {
        String sql = "UPDATE proizvod SET cena = ? WHERE proizvod_id = ?";

        try (Connection conn = DBKonekcija.getKonekcija();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setBigDecimal(1, novaCena);
            ps.setInt(2, proizvodId);

            int rowsUpdated = ps.executeUpdate();
            return rowsUpdated > 0;

        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    
    public static boolean insertKorisnik(Korisnik k) throws Exception {
        String sql = "INSERT INTO korisnik (ime, prezime, email, username, sifra, role_id) VALUES (?, ?, ?, ?, ?, ?)";

        try (Connection conn = DBKonekcija.getKonekcija();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, k.getIme());
            ps.setString(2, k.getPrezime());
            ps.setString(3, k.getEmail());
            ps.setString(4, k.getUsername());
            ps.setString(5, k.getSifra());
            ps.setInt(6, k.getRole().getRole_id());

            int rows = ps.executeUpdate();
            return rows > 0;
        }
    }
    
  public static List<Paket> getSviPaketi() throws Exception {
    List<Paket> paketi = new ArrayList<>();
    String sql = "SELECT p.*, k.ime_kategorije FROM paket p JOIN kategorija k ON p.kategorija_id = k.kategorija_id";

    try (Connection conn = DBKonekcija.getKonekcija();
         PreparedStatement ps = conn.prepareStatement(sql);
         ResultSet rs = ps.executeQuery()) {

        while (rs.next()) {
            Kategorija kat = new Kategorija(rs.getInt("kategorija_id"), rs.getString("ime_kategorije"));
            Paket p = new Paket(
                rs.getInt("paket_id"),
                rs.getString("ime_paketa"),
                kat,
                rs.getString("opis_paketa"),
                rs.getBigDecimal("iznos"),
                rs.getInt("broj_osoba"),
                rs.getString("slikaURL")   
            );
            paketi.add(p);
        }
    }
    return paketi;
}

  public static boolean sacuvajNarudzbinu(int korisnikId, int proizvodId) throws SQLException {
    String sql = "INSERT INTO narudzbine (korisnik_id, proizvod_id, datum) VALUES (?, ?, NOW())";

    try (Connection conn = DBKonekcija.getKonekcija();
         PreparedStatement ps = conn.prepareStatement(sql)) {

        ps.setInt(1, korisnikId);
        ps.setInt(2, proizvodId);

        int rows = ps.executeUpdate();
        return rows > 0;
    }
}
  
  public static boolean sacuvajNarudzbinu(Narudzbina n) throws SQLException {
    String sql = "INSERT INTO narudzbine (korisnik_id, proizvod_id, paket_id, tip, datum) VALUES (?, ?, ?, ?, NOW())";

    try (Connection conn = DBKonekcija.getKonekcija();
         PreparedStatement ps = conn.prepareStatement(sql)) {

        ps.setInt(1, n.getKorisnik().getKorisnik_id());

        if (n.getProizvod() != null) {
            ps.setInt(2, n.getProizvod().getProizvod_id());
        } else {
            ps.setNull(2, Types.INTEGER);
        }

        if (n.getPaket() != null) {
            ps.setInt(3, n.getPaket().getPaket_id());
        } else {
            ps.setNull(3, Types.INTEGER);
        }

        ps.setString(4, n.getTip());

        int rows = ps.executeUpdate();
        return rows > 0;
    }
}
  
  
   public static List<Narudzbina> getSveNarudzbine() throws SQLException {
        String sql = "SELECT n.narudzbina_id, n.tip, n.datum, "
                   + "k.korisnik_id, k.username, k.ime, k.prezime, k.email, k.role_id, "
                   + "p.proizvod_id, p.ime_proizvoda, p.kategorija_id AS p_kategorija_id, p.opis AS p_opis, p.cena AS p_cena, p.slikaURL AS p_slikaURL, "
                   + "pk.paket_id, pk.ime_paketa, pk.kategorija_id AS pk_kategorija_id, pk.opis_paketa, pk.iznos, pk.broj_osoba, pk.slikaURL AS pk_slikaURL, "
                   + "r.role_id, r.naziv_role "
                   + "FROM narudzbine n "
                   + "JOIN korisnik k ON n.korisnik_id = k.korisnik_id "
                   + "JOIN role r ON k.role_id = r.role_id "
                   + "LEFT JOIN proizvod p ON n.proizvod_id = p.proizvod_id "
                   + "LEFT JOIN paket pk ON n.paket_id = pk.paket_id "
                   + "ORDER BY n.datum DESC";

        List<Narudzbina> lista = new ArrayList<>();

        try (Connection conn = DBKonekcija.getKonekcija();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                Narudzbina n = new Narudzbina();

                
                n.setNarudzbina_id(rs.getInt("narudzbina_id"));
                n.setTip(rs.getString("tip"));
                n.setDatum(rs.getTimestamp("datum"));

               
                Role role = new Role(rs.getInt("role_id"), rs.getString("naziv_role"));
                Korisnik k = new Korisnik();
                k.setKorisnik_id(rs.getInt("korisnik_id"));
                k.setUsername(rs.getString("username"));
                k.setIme(rs.getString("ime"));
                k.setPrezime(rs.getString("prezime"));
                k.setEmail(rs.getString("email"));
                k.setRole(role);
                n.setKorisnik(k);

                
                int proizvodId = rs.getInt("proizvod_id");
                if (!rs.wasNull()) {
                    Proizvod p = new Proizvod();
                    p.setProizvod_id(proizvodId);
                    p.setIme_proizvoda(rs.getString("ime_proizvoda"));
                    p.setKategorija_id(rs.getInt("p_kategorija_id"));
                    p.setOpis(rs.getString("p_opis"));
                    p.setCena(rs.getBigDecimal("p_cena"));
                    p.setSlikaURL(rs.getString("p_slikaURL"));
                    n.setProizvod(p);
                }

                
                int paketId = rs.getInt("paket_id");
                if (!rs.wasNull()) {
                    Kategorija kat = new Kategorija(rs.getInt("pk_kategorija_id"), null);
                    Paket pk = new Paket();
                    pk.setPaket_id(paketId);
                    pk.setIme_paketa(rs.getString("ime_paketa"));
                    pk.setKategorija(kat);
                    pk.setOpis_paketa(rs.getString("opis_paketa"));
                    pk.setIznos(rs.getBigDecimal("iznos"));
                    pk.setBroj_osoba(rs.getInt("broj_osoba"));
                    pk.setSlikaURL(rs.getString("pk_slikaURL"));
                    n.setPaket(pk);
                }

                lista.add(n);
            }
        }

        return lista;
    }
   
   public static boolean insertPaket(Paket paket) throws SQLException {
    String sql = "INSERT INTO paket (ime_paketa, kategorija_id, opis_paketa, iznos, broj_osoba, slikaURL) VALUES (?, ?, ?, ?, ?, ?)";

    try (Connection conn = DBKonekcija.getKonekcija();
         PreparedStatement ps = conn.prepareStatement(sql)) {

        ps.setString(1, paket.getIme_paketa());
        ps.setInt(2, paket.getKategorija().getKategorija_id());
        ps.setString(3, paket.getOpis_paketa());
        ps.setBigDecimal(4, paket.getIznos());
        ps.setInt(5, paket.getBroj_osoba());
        ps.setString(6, paket.getSlikaURL());

        int rows = ps.executeUpdate();
        return rows > 0;
    }
}

public static boolean deletePaket(int paketId) throws SQLException {
    String sql = "DELETE FROM paket WHERE paket_id = ?";

    try (Connection conn = DBKonekcija.getKonekcija();
         PreparedStatement ps = conn.prepareStatement(sql)) {

        ps.setInt(1, paketId);
        int rows = ps.executeUpdate();
        return rows > 0;
    }
}

public static Proizvod getProizvodById(int proizvodId) throws Exception {
    String sql = "SELECT * FROM proizvod WHERE proizvod_id = ?";
    try (Connection conn = DBKonekcija.getKonekcija();
         PreparedStatement ps = conn.prepareStatement(sql)) {
        ps.setInt(1, proizvodId);
        try (ResultSet rs = ps.executeQuery()) {
            if (rs.next()) {
                Proizvod p = new Proizvod();
                p.setProizvod_id(rs.getInt("proizvod_id"));
                p.setIme_proizvoda(rs.getString("ime_proizvoda"));
                p.setKategorija_id(rs.getInt("kategorija_id"));
                p.setOpis(rs.getString("opis"));
                p.setCena(rs.getBigDecimal("cena"));
                p.setSlikaURL(rs.getString("slikaURL"));
                return p;
            }
        }
    }
    return null;
}



  
}

package hukum_2410010640;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLIntegrityConstraintViolationException;
import java.sql.Statement;

public class DataHakim {

    public static void tampil() {
        String sql = "SELECT * FROM hakim";

        try (Connection conn = ConfigDB.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {

            System.out.println("ID | NIP | Nama | Tempat Lahir | Tgl Lahir | Alamat | No Telp");
            while (rs.next()) {
                System.out.println(
                    rs.getInt("id_hakim") + " | " +
                    rs.getString("nip") + " | " +
                    rs.getString("nama") + " | " +
                    rs.getString("tmp_lahir") + " | " +
                    rs.getDate("tgl_lahir") + " | " +
                    rs.getString("alamat") + " | " +
                    rs.getString("no_telpon"));
            }

        } catch (Exception e) {
            System.out.println("Gagal menampilkan data: " + e.getMessage());
        }
    }

    public static void simpan(int id, String nip, String nama, String tmpLahir,
                              String tglLahir, String alamat, String noTelp) {
        String sql = "INSERT INTO hakim (id_hakim, nip, nama, tmp_lahir, tgl_lahir, alamat, no_telpon) "
                   + "VALUES (?, ?, ?, ?, ?, ?, ?)";

        try (Connection conn = ConfigDB.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, id);
            ps.setString(2, nip);
            ps.setString(3, nama);
            ps.setString(4, tmpLahir);
            ps.setString(5, tglLahir);
            ps.setString(6, alamat);
            ps.setString(7, noTelp);

            ps.executeUpdate();
            System.out.println("Data berhasil disimpan");

        } catch (SQLIntegrityConstraintViolationException e) {
            System.out.println("Gagal: id " + id + " sudah ada (duplicate key)");
        } catch (Exception e) {
            System.out.println("Gagal menyimpan: " + e.getMessage());
        }
    }

    public static void simpanStatement(int id, String nip, String nama, String tmpLahir,
                                       String tglLahir, String alamat, String noTelp) {
        String sql = "INSERT INTO hakim (id_hakim, nip, nama, tmp_lahir, tgl_lahir, alamat, no_telpon) VALUES ("
                + id + ", '" + nip + "', '" + nama + "', '" + tmpLahir + "', '"
                + tglLahir + "', '" + alamat + "', '" + noTelp + "')";

        try (Connection conn = ConfigDB.getConnection();
             Statement stmt = conn.createStatement()) {

            stmt.executeUpdate(sql);
            System.out.println("Data berhasil disimpan (Statement)");

        } catch (SQLIntegrityConstraintViolationException e) {
            System.out.println("Gagal: id " + id + " sudah ada (duplicate key)");
        } catch (Exception e) {
            System.out.println("Gagal menyimpan: " + e.getMessage());
        }
    }

    public static void ubah(int id, String nip, String nama, String tmpLahir,
                            String tglLahir, String alamat, String noTelp) {
        String sql = "UPDATE hakim SET nip = ?, nama = ?, tmp_lahir = ?, tgl_lahir = ?, "
                   + "alamat = ?, no_telpon = ? WHERE id_hakim = ?";

        try (Connection conn = ConfigDB.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, nip);
            ps.setString(2, nama);
            ps.setString(3, tmpLahir);
            ps.setString(4, tglLahir);
            ps.setString(5, alamat);
            ps.setString(6, noTelp);
            ps.setInt(7, id);

            int baris = ps.executeUpdate();
            System.out.println(baris > 0 ? "Data berhasil diubah" : "Id " + id + " tidak ditemukan");

        } catch (Exception e) {
            System.out.println("Gagal mengubah: " + e.getMessage());
        }
    }

    public static void hapus(int id) {
        String sql = "DELETE FROM hakim WHERE id_hakim = ?";

        try (Connection conn = ConfigDB.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, id);

            int baris = ps.executeUpdate();
            System.out.println(baris > 0 ? "Data berhasil dihapus" : "Id " + id + " tidak ditemukan");

        } catch (Exception e) {
            System.out.println("Gagal menghapus: " + e.getMessage());
        }
    }
}
package hukum_2410010640;

import java.awt.BorderLayout;
import java.awt.GridLayout;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.SQLIntegrityConstraintViolationException;
import java.sql.Statement;
import javax.swing.JButton;
import javax.swing.JFrame;
import javax.swing.JLabel;
import javax.swing.JOptionPane;
import javax.swing.JPanel;
import javax.swing.JTextField;

public class FormHakim extends JFrame {

    private final JTextField txtId = new JTextField();
    private final JTextField txtNip = new JTextField();
    private final JTextField txtNama = new JTextField();
    private final JTextField txtTmpLahir = new JTextField();
    private final JTextField txtTglLahir = new JTextField();
    private final JTextField txtAlamat = new JTextField();
    private final JTextField txtNoTelp = new JTextField();

    public FormHakim() {
        setTitle("Form Hakim");
        setDefaultCloseOperation(JFrame.EXIT_ON_CLOSE);
        setSize(460, 420);
        setLocationRelativeTo(null);

        JPanel panelForm = new JPanel(new GridLayout(7, 2, 5, 5));
        panelForm.add(new JLabel("ID Hakim"));
        panelForm.add(txtId);
        panelForm.add(new JLabel("NIP"));
        panelForm.add(txtNip);
        panelForm.add(new JLabel("Nama"));
        panelForm.add(txtNama);
        panelForm.add(new JLabel("Tempat Lahir"));
        panelForm.add(txtTmpLahir);
        panelForm.add(new JLabel("Tgl Lahir (yyyy-mm-dd)"));
        panelForm.add(txtTglLahir);
        panelForm.add(new JLabel("Alamat"));
        panelForm.add(txtAlamat);
        panelForm.add(new JLabel("No Telpon"));
        panelForm.add(txtNoTelp);

        JButton btnPreparedManual = new JButton("Simpan Prepared Statement Manual");
        JButton btnStatementManual = new JButton("Simpan Statement Manual");
        JButton btnPreparedDataHakim = new JButton("Simpan Prepared dari DataHakim");
        JButton btnStatementDataHakim = new JButton("Simpan Statement dari DataHakim");

        btnPreparedManual.addActionListener(e -> simpanPreparedManual());
        btnStatementManual.addActionListener(e -> simpanStatementManual());
        btnPreparedDataHakim.addActionListener(e -> simpanPreparedDataHakim());
        btnStatementDataHakim.addActionListener(e -> simpanStatementDataHakim());

        JPanel panelTombol = new JPanel(new GridLayout(2, 2, 5, 5));
        panelTombol.add(btnPreparedManual);
        panelTombol.add(btnStatementManual);
        panelTombol.add(btnPreparedDataHakim);
        panelTombol.add(btnStatementDataHakim);

        setLayout(new BorderLayout(10, 10));
        add(panelForm, BorderLayout.CENTER);
        add(panelTombol, BorderLayout.SOUTH);
    }

    private int ambilId() {
        return Integer.parseInt(txtId.getText().trim());
    }

    private void simpanPreparedManual() {
        String sql = "INSERT INTO hakim (id_hakim, nip, nama, tmp_lahir, tgl_lahir, alamat, no_telpon) "
                   + "VALUES (?, ?, ?, ?, ?, ?, ?)";

        try (Connection conn = DriverManager.getConnection(
                    "jdbc:mysql://localhost:3307/hukum_2410010640", "root", "");
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, ambilId());
            ps.setString(2, txtNip.getText().trim());
            ps.setString(3, txtNama.getText().trim());
            ps.setString(4, txtTmpLahir.getText().trim());
            ps.setString(5, txtTglLahir.getText().trim());
            ps.setString(6, txtAlamat.getText().trim());
            ps.setString(7, txtNoTelp.getText().trim());

            ps.executeUpdate();
            JOptionPane.showMessageDialog(this, "Data berhasil disimpan (Prepared Manual)");

        } catch (NumberFormatException e) {
            JOptionPane.showMessageDialog(this, "ID harus berupa angka");
        } catch (SQLIntegrityConstraintViolationException e) {
            JOptionPane.showMessageDialog(this, "ID sudah ada (duplicate key)");
        } catch (Exception e) {
            JOptionPane.showMessageDialog(this, "Gagal menyimpan: " + e.getMessage());
        }
    }

    private void simpanStatementManual() {
        String sql = "INSERT INTO hakim (id_hakim, nip, nama, tmp_lahir, tgl_lahir, alamat, no_telpon) VALUES ("
                + ambilId() + ", '" + txtNip.getText().trim() + "', '" + txtNama.getText().trim() + "', '"
                + txtTmpLahir.getText().trim() + "', '" + txtTglLahir.getText().trim() + "', '"
                + txtAlamat.getText().trim() + "', '" + txtNoTelp.getText().trim() + "')";

        try (Connection conn = DriverManager.getConnection(
                    "jdbc:mysql://localhost:3307/hukum_2410010640", "root", "");
             Statement stmt = conn.createStatement()) {

            stmt.executeUpdate(sql);
            JOptionPane.showMessageDialog(this, "Data berhasil disimpan (Statement Manual)");

        } catch (NumberFormatException e) {
            JOptionPane.showMessageDialog(this, "ID harus berupa angka");
        } catch (SQLIntegrityConstraintViolationException e) {
            JOptionPane.showMessageDialog(this, "ID sudah ada (duplicate key)");
        } catch (Exception e) {
            JOptionPane.showMessageDialog(this, "Gagal menyimpan: " + e.getMessage());
        }
    }

    private void simpanPreparedDataHakim() {
        try {
            DataHakim.simpan(ambilId(), txtNip.getText().trim(), txtNama.getText().trim(),
                    txtTmpLahir.getText().trim(), txtTglLahir.getText().trim(),
                    txtAlamat.getText().trim(), txtNoTelp.getText().trim());
            JOptionPane.showMessageDialog(this, "Proses selesai, lihat hasilnya di panel Output");
        } catch (NumberFormatException e) {
            JOptionPane.showMessageDialog(this, "ID harus berupa angka");
        }
    }

    private void simpanStatementDataHakim() {
        try {
            DataHakim.simpanStatement(ambilId(), txtNip.getText().trim(), txtNama.getText().trim(),
                    txtTmpLahir.getText().trim(), txtTglLahir.getText().trim(),
                    txtAlamat.getText().trim(), txtNoTelp.getText().trim());
            JOptionPane.showMessageDialog(this, "Proses selesai, lihat hasilnya di panel Output");
        } catch (NumberFormatException e) {
            JOptionPane.showMessageDialog(this, "ID harus berupa angka");
        }
    }
}
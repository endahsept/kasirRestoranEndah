/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package kasirP;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;
import javax.swing.JOptionPane;

public class koneksi {

    private static Connection mysqlconfig;

    public static Connection getConnection() {
        try {
            String url = "jdbc:postgresql://localhost:5432/dbRestoran"; // URL Database
            String user = "postgres"; // User Database
            String pass = "1234"; // Password Database
            
            DriverManager.registerDriver(new org.postgresql.Driver());
            mysqlconfig = DriverManager.getConnection(url, user, pass);
            // JOptionPane.showMessageDialog(null, "Koneksi Berhasil!"); // Ini bisa dihapus setelah testing
        } catch (SQLException e) {
            System.err.println("Koneksi gagal " + e.getMessage());
            JOptionPane.showMessageDialog(null, "Koneksi database gagal: " + e.getMessage(), "Error Koneksi", JOptionPane.ERROR_MESSAGE);
            // Hindari System.exit(0) di sini jika aplikasi masih perlu berjalan meskipun koneksi awal gagal
        }
        return mysqlconfig;
    }
}

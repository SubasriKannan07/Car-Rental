
package com.carrental.dao;

import java.sql.*;
import java.util.*;
import com.carrental.model.Rental;
import com.carrental.util.DBUtil;

public class RentalDAO {

    public void addRental(Rental r) throws Exception {

        Connection con = DBUtil.getConnection();

        String sql = "INSERT INTO CAR_RENTAL " +
            "(CAR_MODEL, DAYS, RATE_PER_DAY, DRIVER, TOTAL_AMOUNT) " +
            "VALUES (?, ?, ?, ?, ?)";

        PreparedStatement ps = con.prepareStatement(sql);

        ps.setString(1, r.getCarModel());
        ps.setInt(2, r.getDays());
        ps.setDouble(3, r.getRatePerDay());
        ps.setString(4, r.getDriver());
        ps.setDouble(5, r.getTotalAmount());

        ps.executeUpdate();

        ps.close();
        con.close();
    }

    public List<Rental> getAllRentals() throws Exception {

        List<Rental> list = new ArrayList<>();

        Connection con = DBUtil.getConnection();

        String sql = "SELECT * FROM CAR_RENTAL ORDER BY RENTAL_ID";

        PreparedStatement ps = con.prepareStatement(sql);

        ResultSet rs = ps.executeQuery();

        while (rs.next()) {

            Rental r = new Rental();

            r.setRentalId(rs.getInt("RENTAL_ID"));
            r.setCarModel(rs.getString("CAR_MODEL"));
            r.setDays(rs.getInt("DAYS"));
            r.setRatePerDay(rs.getDouble("RATE_PER_DAY"));
            r.setDriver(rs.getString("DRIVER"));
            r.setTotalAmount(rs.getDouble("TOTAL_AMOUNT"));

            list.add(r);
        }

        rs.close();
        ps.close();
        con.close();

        return list;
    }
}

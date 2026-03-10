package lk.ijse.project.printify.controller;

import javafx.event.ActionEvent;
import javafx.fxml.FXML;
import lk.ijse.project.printify.db.DBConnection;
import net.sf.jasperreports.engine.*;
import net.sf.jasperreports.engine.util.JRLoader;
import net.sf.jasperreports.view.JasperViewer;

import java.sql.Connection;

public class ReportPageController {

    @FXML
    void onActionCustomer(ActionEvent event) {
        generateReport("/report/Customer.jrxml");
    }

    @FXML
    void onActionEmployee(ActionEvent event) {
        generateReport("/report/EmployeeReport.jrxml");
    }

    @FXML
    void onActionSupplier(ActionEvent event) {
        generateReport("/report/SupplierReport.jrxml");
    }

    private void generateReport(String reportPath) {

        try {
            JasperReport jasperReport =
                    (JasperReport) JRLoader.loadObject(
                            getClass().getResourceAsStream(reportPath));


            Connection connection = DBConnection.getInstance().getConnection();

            JasperPrint jasperPrint =
                    JasperFillManager.fillReport(
                            jasperReport,
                            null,
                            connection
                    );

            JasperViewer.viewReport(jasperPrint, false);

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}

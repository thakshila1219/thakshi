module lk.ijse.project.printify {
    requires javafx.controls;
    requires javafx.fxml;
    requires static lombok;
    requires java.sql;


    opens lk.ijse.project.printify.controller to javafx.fxml;
    opens lk.ijse.project.printify.dto to javafx.base;
    opens lk.ijse.project.printify.dto.tm to javafx.base;
    exports lk.ijse.project.printify;
}
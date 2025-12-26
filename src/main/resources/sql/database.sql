DROP DATABASE IF EXISTS tshirt_printing_system;
CREATE DATABASE tshirt_printing_system;
USE tshirt_printing_system;


CREATE TABLE Employee (
                          emp_id       VARCHAR(4) PRIMARY KEY,
                          name         VARCHAR(100) NOT NULL,
                          nic          VARCHAR(12) NOT NULL UNIQUE,
                          job_role     VARCHAR(50) NOT NULL,
                          email        VARCHAR(100) NOT NULL UNIQUE,
                          contact_num   VARCHAR(10) NOT NULL,
                          address      VARCHAR(255) NOT NULL
);
INSERT INTO Employee (emp_id,name, nic, job_role, email, contact_num, address)
VALUES
    ('E001','Nimal Perera', '200012345678', 'Manager', 'nimal@gmail.com', '0771234567', 'Colombo'),
    ('E002','Kasuni Silva', '200112345679', 'Cashier', 'kasuni@gmail.com', '0719876543', 'Gampaha'),
    ('E003','Ravindu Kumara', '200212345670', 'Stock Keeper', 'ravindu@gmail.com', '0744567890', 'Kandy'),
    ('E004','Tharushi Wijesinghe', '200312345671', 'Sales Assistant', 'tharushi@gmail.com', '0756789123', 'Matara');



CREATE TABLE User (
                      user_id      VARCHAR(4) PRIMARY KEY,
                      user_name    VARCHAR(50) NOT NULL UNIQUE,
                      password     VARCHAR(50) NOT NULL,
                      email        VARCHAR(100) NOT NULL UNIQUE
                  ,
                      role        VARCHAR(100) NOT NULL ,
                      emp_id       VARCHAR(4) NOT NULL UNIQUE,
                      FOREIGN KEY (emp_id) REFERENCES Employee(emp_id)
);

INSERT INTO User (user_id,user_name, password, email, role, emp_id)
VALUES
    ('U001','admin', 'admin123', 'nimal@gmail.com', 'Admin', 'E001'),
    ('U002','kasuni_user', 'kasuni123', 'kasuni@gmail.com', 'Receptionist', 'E002'),
    ('U003','ravindu_user', 'ravi123', 'ravindu@gmail.com', 'Receptionist', 'E003'),
    ('U004','tharu_user', 'tharu123', 'tharu@gmail.com', 'Manager', 'E004');


CREATE TABLE Customer (
                          cus_id        VARCHAR(4) PRIMARY KEY,
                          cus_name      VARCHAR(100) NOT NULL,
                          email         VARCHAR(100) NOT NULL ,
                          contact_num   VARCHAR(10) NOT NULL,
                          address       VARCHAR(255) NOT NULL,
                          register_date    VARCHAR(10) NOT NULL
);


CREATE TABLE Supplier (
                          supplier_id   VARCHAR(4) PRIMARY KEY,
                          name          VARCHAR(100) NOT NULL,
                          email         VARCHAR(100) NULL UNIQUE,
                          contact_num   VARCHAR(10) NOT NULL UNIQUE,
                          address       VARCHAR(255) NOT NULL
);


CREATE TABLE Item (
                      item_id     VARCHAR(4) PRIMARY KEY,
                      item_name    VARCHAR(100) NOT NULL UNIQUE,
                      unit_price   DECIMAL(10,2) NOT NULL,
                      item_color    VARCHAR(50) NOT NULL ,
                      quantity     INT NOT NULL
);
INSERT INTO Item (item_id, item_name, unit_price, item_color, quantity) VALUES
                                                                            ('I001','Men T-Shirt', 1200.00, 'Black', 10),
                                                                            ('I002','Ladies Frock', 3500.00, 'Red', 10),
                                                                            ('I003','Kids T-Shirt', 1500.00, 'Blue', 10),
                                                                            ('I004','Jeans Pant', 4990.00, 'Dark Blue', 10),
                                                                            ('I005','Hoodie', 1990.00, 'Grey', 10);


CREATE TABLE Orders (
                        order_id      VARCHAR(4) PRIMARY KEY,
                        order_date    DATE NOT NULL,
                        time          TIME NULL,
                        total_amount  DECIMAL(10,2) NOT NULL,
                        cus_id        VARCHAR(4) NOT NULL,
                        user_id       VARCHAR(4) NOT NULL,
                        FOREIGN KEY (cus_id) REFERENCES Customer(cus_id),
                        FOREIGN KEY (user_id) REFERENCES User(user_id)
);


CREATE TABLE Payment (
                         payment_id   VARCHAR(4) PRIMARY KEY,
                         payment_method ENUM('Cash','Card','Online'),
                         payment_date   DATETIME NOT NULL,
                         total_amount  DECIMAL(10,2) NOT NULL,
                         status ENUM('Success','Failed','Pending'),
                         order_id     VARCHAR(4) NOT NULL ,
                         FOREIGN KEY (order_id) REFERENCES Orders(order_id)
);


CREATE TABLE Order_Details (
                               order_id     VARCHAR(4) NOT NULL,
                               item_id      VARCHAR(4) NOT NULL,
                               quantity     VARCHAR(4) NOT NULL,
                               unit_price   DECIMAL(10,2) NOT NULL ,
                               PRIMARY KEY (order_id, item_id),
                               FOREIGN KEY (order_id) REFERENCES Orders(order_id),
                               FOREIGN KEY (item_id) REFERENCES Item(item_id)
);
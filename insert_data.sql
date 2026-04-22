INSERT INTO Users VALUES
(1, 'Aman', 'aman@email.com', '9999999999', 'Delhi'),
(2, 'Rahul', 'rahul@email.com', '8888888888', 'Mumbai');

INSERT INTO Restaurants VALUES
(1, 'Pizza Hub', 'Delhi', 4.5),
(2, 'Burger King', 'Mumbai', 4.2);

INSERT INTO Menu VALUES
(1, 1, 'Pizza', 250),
(2, 2, 'Burger', 150);

INSERT INTO Orders VALUES
(1, 1, 1, '2024-04-01', 500),
(2, 2, 2, '2024-04-02', 300);

INSERT INTO Order_Items VALUES
(1, 1, 1, 2),
(2, 2, 2, 2);
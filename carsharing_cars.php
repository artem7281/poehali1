<?php

require "../../config/db.php";

echo json_encode(

$pdo
->query(
"SELECT * FROM carsharing_cars"
)
->fetchAll()

);
<?php

require "../../config/db.php";

if($_SERVER["REQUEST_METHOD"]=="GET"){

echo json_encode(

$pdo
->query(
"SELECT * FROM trips"
)
->fetchAll()

);

exit;

}

$data=
json_decode(
file_get_contents(
"php://input"
),
true
);

$stmt=
$pdo
->prepare(

"INSERT INTO trips
(
user_id,
transport_type,
start_address,
end_address,
trip_date,
price
)

VALUES
(?,?,?,?,?,?)"

);

$stmt->execute([

$data["user_id"],
$data["transport"],
$data["start"],
$data["end"],
date("Y-m-d"),
$data["price"]

]);

echo json_encode([

"saved"=>true

]);
<?php

require "../../config/db.php";
require "../../config/response.php";

$data=json_decode(
file_get_contents("php://input"),
true
);

$stmt=$pdo->prepare(

"INSERT INTO users
(phone_number,full_name,email,registration_date)

VALUES
(?,?,?,CURDATE())"

);

$stmt->execute([

$data["phone"],
$data["name"],
$data["email"]

]);

answer([

"success"=>true

]);
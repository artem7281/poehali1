<?php

require "../../config/db.php";
require "../../config/response.php";

$data=json_decode(
file_get_contents("php://input"),
true
);

$stmt=$pdo->prepare(

"SELECT * FROM users
WHERE phone_number=?"

);

$stmt->execute([

$data["phone"]

]);

$user=
$stmt->fetch(
PDO::FETCH_ASSOC
);

if(!$user){

answer([

"error"=>"Пользователь не найден"

],404);

}

answer($user);
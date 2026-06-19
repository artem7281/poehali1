<?php

header("Content-Type: application/json; charset=UTF-8");

require "../../config/db.php";

try{

if($_SERVER["REQUEST_METHOD"]==="GET"){

$sql="

SELECT
pc.*,
u.full_name

FROM payment_cards pc

LEFT JOIN users u
ON u.id=pc.user_id

ORDER BY pc.id

";

$stmt=$pdo->query($sql);

echo json_encode(
$stmt->fetchAll(PDO::FETCH_ASSOC),
JSON_UNESCAPED_UNICODE
);

exit;

}


$data=json_decode(
file_get_contents("php://input"),
true
);


if(!$data){

echo json_encode([
"error"=>"Нет данных"
]);

exit;

}


$stmt=$pdo->prepare(

"

INSERT INTO payment_cards

(
user_id,
card_number,
expiry_month,
expiry_year,
is_active
)

VALUES
(
?,?,?,?,1
)

"

);


$stmt->execute([

$data["user"],
$data["number"],
$data["month"],
$data["year"]

]);

echo json_encode([

"ok"=>true

]);

}
catch(PDOException $e){

echo json_encode([

"error"=>$e->getMessage()

]);

}
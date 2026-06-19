<?php

header("Content-Type: application/json; charset=UTF-8");

require "../../config/db.php";

try {

$sql = "

SELECT
u.id,
u.phone_number,
u.full_name,
u.email,
u.registration_date,
u.city_id,
c.name AS city

FROM users u

LEFT JOIN cities c
ON u.city_id = c.id

ORDER BY u.id

";

$stmt = $pdo->prepare($sql);

$stmt->execute();

$users = $stmt->fetchAll(PDO::FETCH_ASSOC);

echo json_encode(
    $users,
    JSON_UNESCAPED_UNICODE
);

}
catch(PDOException $e){

http_response_code(500);

echo json_encode([
"error"=>$e->getMessage()
]);

}
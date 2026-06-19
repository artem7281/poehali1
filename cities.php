<?php

header("Content-Type: application/json; charset=UTF-8");

require "../../config/db.php";

try{

$sql="

SELECT *

FROM cities

ORDER BY id

";

$stmt=$pdo->prepare($sql);

$stmt->execute();

echo json_encode(
$stmt->fetchAll(PDO::FETCH_ASSOC),
JSON_UNESCAPED_UNICODE
);

}
catch(PDOException $e){

echo json_encode([
"error"=>$e->getMessage()
]);

}
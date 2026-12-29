<?php

$host = "localhost";
$user = "u506280443_danjoa";
$pass = "O!hU0lnkd7";
$database = "u506280443_danjoabd";
$charset = 'utf8mb4';


$dsn = "mysql:host=$host;dbname=$database;charset=$charset";

$options = [
    PDO::ATTR_ERRMODE            => PDO::ERRMODE_EXCEPTION,
    PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC,
    PDO::ATTR_EMULATE_PREPARES   => false,
];

$pdo = new PDO($dsn, $user, $pass, $options);

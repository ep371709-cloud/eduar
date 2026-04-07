<?php
$matriz = [
    [1,2,3],
    [4,5,6],
    [7,8,9]
];

$suma = 0;

for ($i=0;$i<3;$i++){
    $suma += $matriz[$i][$i];
}

echo $suma;
?>
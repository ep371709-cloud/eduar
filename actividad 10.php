<?php
$palabras = ["hola","adios","hola"];
$frecuencia = [];

foreach ($palabras as $p) {
    if (isset($frecuencia[$p])) {
        $frecuencia[$p]++;
    } else {
        $frecuencia[$p] = 1;
    }
}

print_r($frecuencia);
?>
<?php
$alumnos = ["Juan"=>70, "Ana"=>50];

foreach ($alumnos as $nombre => $nota) {
    if ($nota >= 60) {
        echo "$nombre aprobado\n";
    } else {
        echo "$nombre reprobado\n";
    }
}
?>
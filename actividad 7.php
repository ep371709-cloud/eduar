<?php
$nums = [-1,2,-3,4];
$positivos = [];

foreach ($nums as $n) {
    if ($n > 0) {
        $positivos[] = $n;
    }
}

print_r($positivos);
?>
<?php
$nums = [5,2,9,1];
$min = $nums[0];
$max = $nums[0];

foreach ($nums as $n) {
    if ($n < $min) $min = $n;
    if ($n > $max) $max = $n;
}

echo "Min: $min Max: $max";
?>
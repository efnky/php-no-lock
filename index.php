<?php
require __DIR__ . '/vendor/autoload.php';
use Ramsey\Uuid\Uuid;
echo "php-no-lock up " . Uuid::uuid4()->toString() . "\n";

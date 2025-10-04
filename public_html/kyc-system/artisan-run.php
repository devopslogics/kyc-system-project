<?php
ini_set('display_errors', 1);
ini_set('display_startup_errors', 1);
error_reporting(E_ALL);

$target = '/home/eraxondemo/kyc-system/storage/app/public';
$link = '/home/eraxondemo/public_html/kyc-system/storage';

if (file_exists($link)) {
    echo "Link already exists: $link";
} else {
    if (symlink($target, $link)) {
        echo "Symlink created successfully!";
    } else {
        echo "Failed to create symlink. Possibly disabled by host.";
    }
}

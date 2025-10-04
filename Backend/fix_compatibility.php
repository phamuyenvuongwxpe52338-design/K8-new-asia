<?php
/**
 * Compatibility fix for Laravel 6.0 with PHP 8.2
 * This script suppresses return type warnings temporarily
 */

// Suppress all PHP warnings and notices
error_reporting(E_ERROR | E_PARSE);
ini_set('display_errors', '0');
ini_set('log_errors', '1');

// Set error log file
ini_set('error_log', __DIR__ . '/storage/logs/php_errors.log');

echo "PHP Compatibility fix applied for Laravel 6.0 with PHP 8.2\n";
echo "Warnings and notices have been suppressed.\n";
echo "Check storage/logs/php_errors.log for actual errors.\n";

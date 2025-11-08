<?php
/* 
File:prjDBF.php
Purpose: Display product data from MySQL database
Course: CSC235 - Project: Display Data
Author: Bryce Beeskow (Beeskowb@csp.edu)
Date Created: 11/5/2025
Revisions: 
    11/5/2025 - Initial creation
    11/6/2025   - 
*/
// Credentials for localhost
define('DBF_NAME', 'prjDBF');
define('DBF_USER', 'root');
define('DBF_PASSWORD', 'mysql');

// Connect to the database
$db = new mysqli('localhost', DBF_USER, DBF_PASSWORD, DBF_NAME);

if ($db->connect_error) {
  die("Connection failed: " . $db->connect_error);
}

// Determine which table to show
$table = isset($_GET['table']) ? $_GET['table'] : 'product';

// Fetch data
$result = $db->query("SELECT * FROM $table");
?>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Project Display Data</title>
<link rel="stylesheet" href="style.css">
</head>
<body>
<h1>Database Display Project</h1>

<form method="get">
  <label>Select Table:</label>
  <select name="table" onchange="this.form.submit()">
    <?php
    $tables = ['product', 'department', 'manufacturer'];
    foreach ($tables as $t) {
      $selected = ($t == $table) ? 'selected' : '';
      echo "<option value='$t' $selected>$t</option>";
    }
    ?>
  </select>
</form>

<table border="1">
  <tr>
  <?php
  // Display column names
  while ($fieldinfo = $result->fetch_field()) {
    echo "<th>{$fieldinfo->name}</th>";
  }
  echo "</tr>";

  // Display rows
  while ($row = $result->fetch_assoc()) {
    echo "<tr>";
    foreach ($row as $value) {
      echo "<td>$value</td>";
    }
    echo "</tr>";
  }
  ?>
</table>

<p>
<b>Development Steps:</b>
<ol>
  <li>Designed the database in 1NF using prjDBFDesign.png.</li>
  <li>Created tables in phpMyAdmin with primary and foreign keys.</li>
  <li>Inserted sample data based on provided product table.</li>
  <li>Developed PHP script to connect and display table data dynamically.</li>
  <li>Added dropdown menu to switch between tables.</li>
  <li>Tested locally and published to server.</li>
</ol>
</p>

<img src="graphic/prjDBFDesign.png" alt="DB Design" style="max-width:100%;border:1px solid #ccc;padding:8px;">

</body>
</html>
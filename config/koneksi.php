<?php

$conn = oci_connect(
  "administrasi_music",
  "PassMusic123",
  "localhost:1521/xepdb1"
);

if (!$conn) {

  $e = oci_error();

  die($e['message']);
}

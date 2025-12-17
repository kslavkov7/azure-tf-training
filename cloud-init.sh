#!/bin/bash

apt-get update -y
apt-get install -y nginx

cat <<EOF > /var/www/html/index.html
<html>
  <head>
    <title>Azure Terraform VM</title>
  </head>
  <body>
    <h1>Hello from Kiril S </h1>
    <p>This VM was created with Terraform and Azure!</p>
  </body>
</html>
EOF

systemctl enable nginx
systemctl restart nginx

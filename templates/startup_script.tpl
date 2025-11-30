#! /bin/bash
# Install and configure Nginx using the amazon-linux-extras repository

# 1. Install Nginx
sudo amazon-linux-extras install -y nginx1

# 2. Enable and start Nginx service (using systemctl for robust execution)
sudo systemctl enable nginx
sudo systemctl start nginx

# 3. Wait for the service to be stable (optional but safe)
sleep 10

# 4. Remove default index.html and create the custom page
sudo rm -f /usr/share/nginx/html/index.html
sudo cat > /usr/share/nginx/html/index.html << 'WEBSITE'
<html>
<head>
    <title>Taco Team - ${environment} Server</title>
</head>
<body style="background-color:#1F778D">
    <p style="text-align: center; padding-top: 15%;">
        <span style="color:#FFFFFF;">
            <span style="font-size:100px; font-family: 'Times New Roman', serif;">Welcome to the ${environment} website! Have a &#127790;</span>
        </span>
    </p>
</body>
</html>
WEBSITE

# 5. Ensure file permissions are correct
sudo chmod 644 /usr/share/nginx/html/index.html

# 6. Restart Nginx to pick up the new index.html
sudo systemctl restart nginx
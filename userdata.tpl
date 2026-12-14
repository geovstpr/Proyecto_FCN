#cloud-config
package_update: true
packages:
  - python3-venv
  - python3-pip
  - iptables-persistent
write_files:
  - path: /opt/app/app.py
    encoding: b64
    content: ${app_py_b64}
  - path: /opt/app/templates/index.html
    encoding: b64
    content: ${index_b64}
  - path: /opt/app/requirements.txt
    encoding: b64
    content: ${req_b64}
  - path: /etc/flaskapp.env
    permissions: '0600'
    content: |
      DB_HOST=${db_host}
      DB_USER=${db_user}
      DB_PASSWORD=${db_password}
      DB_NAME=nombresdb
  - path: /etc/systemd/system/flaskapp.service
    content: |
      [Unit]
      Description=App Flask
      After=network-online.target

      [Service]
      WorkingDirectory=/opt/app
      EnvironmentFile=/etc/flaskapp.env
      ExecStart=/opt/app/venv/bin/gunicorn -w 2 -b 0.0.0.0:80 app:app
      AmbientCapabilities=CAP_NET_BIND_SERVICE
      User=ubuntu
      Restart=always

      [Install]
      WantedBy=multi-user.target
runcmd:
  - python3 -m venv /opt/app/venv
  - /opt/app/venv/bin/pip install -r /opt/app/requirements.txt
  - iptables -I INPUT 1 -p tcp --dport 80 -j ACCEPT
  - netfilter-persistent save
  - systemctl daemon-reload
  - systemctl enable --now flaskapp
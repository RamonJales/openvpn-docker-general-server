# 🔒 Corporate VPN (OpenVPN + Docker)

This project implements a containerized OpenVPN server to provide secure access to the internal network (specifically to the Database) for remote employees.

The infrastructure is based on **Docker**, ensuring isolation, easy replication, and simplified backup.

---

## 📋 Prerequisites

1.  **Docker** and **Docker Compose** installed on the server.
2.  **UDP Port 1194** open in the Firewall (AWS Security Group, UFW, etc).
3.  `root` or `sudo` permissions on the server.

---

## ⚙️ Initial Setup

Before running, it is necessary to configure the environment variables. In the `.env.example` file, configure with your data.

---

## 🚀 Installation (Step by Step)

1.  **Give execution permission to scripts:**
    ```bash
    chmod +x *.sh
    ```

2.  **Initialize settings and certificates:**
    This command will generate the Certificate Authority (CA).
    ```bash
    ./init_vpn.sh
    ```
    > ⚠️ **Warning:** You will be asked for a **Passphrase (password)** for the CA. Choose a strong password and store it in a password vault (LastPass, 1Password, Bitwarden). You will need it to create new users.

3.  **Start the service:**
    ```bash
    docker compose up -d
    ```

---

## 👥 User Management

Use automated scripts to avoid manual errors.

### Create a new user
Generates a certificate and a `.ovpn` configuration file.

```bash
./create_user.sh firstname.lastname
```

* **Output:** A file `firstname.lastname.ovpn` will be created in the project root.
* **Action:** Send this file to the employee via a secure channel.

### Revoke a user

Removes access immediately (e.g., employee termination).

```bash
./revoke_user.sh firstname.lastname
```

---

## 💻 Instructions for End User (Client)

To connect to the VPN:

1.  **Download the OpenVPN Connect client:**
    * [Windows / macOS](https://openvpn.net/client/)
    * Linux: `sudo apt install openvpn`

2.  **Import the received `.ovpn` file.**

3.  **Connect.**

4.  **Access the database using the Internal IP** (from the `TARGET_SUBNET` network), not the public IP.

---

## ⚠️ Backup and Security (For Admin)

* **SENSITIVE DATA:** The `openvpn-data/` folder contains the server's private keys. It should never be committed to Git (already in `.gitignore`).

* **BACKUP:** Configure a routine backup of the `openvpn-data/` folder to a secure location (S3, Azure Blob, etc). If you lose this folder, you will have to reconfigure the VPN and resend files to all users.

* **LOGS:** To monitor access in real time:
    ```bash
    docker compose logs -f
    ```

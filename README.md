🚀 Network-Wide Ad Blocker (Pi-hole)
This project transforms a Raspberry Pi into a network-level DNS sinkhole. By intercepting DNS queries for known ad and tracking domains, it prevents unwanted content from ever reaching your devices, improving both privacy and network performance.

🉑 Overview
Traditional ad blockers are browser-based and only work on the specific device they are installed on. This project implements a DNS Sinkhole, which intercepts DNS queries for known ad-serving domains and blocks them at the network level.

📋 Steps
Prerequisites

1. OS Preparation & Static IP

2. Installation

3. Terminal Configuration Steps

4. Deployment

5. Maintenance Commands

🛠 Prerequisites 

Raspberry Pi (Any model with networking) (Raspberry Pi Zero 2w recomended)

MicroSD Card (8GB+ recommended)

Raspberry Pi Imager installed on your primary computer

⚙️ 1. OS Preparation & Static IP 

   Step 1: Flash the OS
   Use Raspberry Pi Imager to flash Raspberry Pi OS (64-bit or Lite) onto your SD card. Before flashing, use the "Edit Settings" (cog icon) to:

   Step2: Set a hostname (e.g., pi.hole)

   Step3: Enable SSH

   Step4. Set a username and password



🛜 2. Connect and Update
  Insert the SD card, boot the Pi, and find its IP address from your router. Connect via SSH:
  ```bash
  ssh username@your-pi-ip-address
  ```

 Once logged in, ensure the system is fully up to date:
 ```bash
 sudo apt update && sudo apt upgrade -y
 ```
 3. Set a Static IP
The ad blocker must have a permanent address so devices don't lose connection. Edit the configuration file:
```bash
sudo nano /etc/dhcpcd.conf
```
Add the following (adjusting for your network range):
```bash
interface eth0
static ip_address=192.168.1.50/24
static routers=192.168.1.1
static domain_name_servers=1.1.1.1
```
🚀 Installation 
Run the automated installer script:
```bash
curl -sSL https://install.pi-hole.net | bash
```
🛠 Terminal Configuration Steps
During the installation, a blue Text User Interface (TUI) will appear. Follow these specific steps:

1. Static IP Warning: Select Yes to confirm you have set a static IP.

2. Upstream DNS: Choose your preferred provider (e.g., Google or Cloudflare). This is where the Pi will go to find "real" websites.

3. Blocklists: Ensure the default StevenBlack's Unified Hosts List is selected.

4. Protocols: Select both IPv4 and IPv6.

5. Web Interface: Select Yes to install the Web Admin Dashboard.

6. Web Server: Select Yes to install lighttpd.

7. Logging: Select On (recommended for troubleshooting).

8. Privacy Mode: Select 0 Show everything (to see which devices are requesting what).

Important: Once the process finishes, copy the Admin Password displayed in the final terminal summary.

📡 Deployment 
To enable the blocker for your entire house, you must point your network to the Pi's IP address.

Method A: Router-Level (Recommended)
1. Log into your Router Admin page.

2. Locate DHCP/DNS Settings.

3. Set the Primary DNS to your Pi's static IP (e.g., 192.168.1.50).

4. Leave the Secondary DNS blank.

Method B: Device-Level (For Testing)
If you don't want to change the whole network, change the DNS settings on a single device:

1. Windows: Network & Internet Settings > Ethernet/Wi-Fi > Edit IP Settings > Manual DNS.

2. iPhone: Wi-Fi > [Your Network] > Configure DNS > Manual.

🛠 Maintenance & Useful Commands 
Change Admin Password
If you lost your password or want to set a custom one:
```bash
pihole -a -p
```
Update the Software
Run this periodically to get the latest features and security patches:
```bash
pihole -up
```
Update Blocklists (Gravity)
Refresh the local database of blocked ad domains:
```bash
pihole -g
```

View Real-time Logs
To see DNS queries as they happen in your terminal:
```bash
pihole -c
```

Disable Blocking Temporarily
To turn off blocking for 5 minutes (useful for testing):
```bash
pihole disable 5m
```
Note: Access the web dashboard at http://your-pi-ip/admin to view visual charts and manage your Whitelist/Blacklist.






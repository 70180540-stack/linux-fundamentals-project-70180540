# Muhammad Waseem — Robotics & Artificial Intelligence Portfolio

A responsive, modern personal engineering portfolio showcasing projects, coursework, and research in **Humanoid Robotics**, **Autonomous Navigation**, **Computer Vision**, and **Containerized Linux Deployment**.

**Live Deployment:** `http://3.107.98.5`

---

## Key Features

- **Modern Technical UI/UX:** Built with semantic HTML5, responsive CSS Grid/Flexbox, custom SVG robotic schematics, and a cohesive Deep Navy (`#0B1120`), Electric Cyan (`#38BDF8`), and Indigo (`#818CF8`) design system.
- **Interactive 2D LiDAR Simulation:** Real-time HTML5 Canvas sandbox demonstrating 360° raycast obstacle detection and potential-field waypoint navigation.
- **Filterable Engineering Showcase:** Interactive project filtering across *Autonomous Navigation*, *Computer Vision*, and *Robotics Software*, alongside a featured spotlight on *Humanoid Robot Development & Control*.
- **Containerized Production Infrastructure:** Packaged with a lightweight `nginx:alpine` Docker image, automated Bash deployment scripts, health checks, and scheduled backups on Ubuntu Linux (AWS EC2).

---

## Project Structure

```text
linux-fundamentals-project-70180540/
├── site/
│   ├── index.html          # Main responsive portfolio & interactive LiDAR demo
│   ├── style.css           # Design system, layout grids, and responsive rules
│   ├── health.txt          # Container health-check endpoint
│   └── images/
│       └── profile.jpg     # Portrait image asset
├── scripts/
│   ├── deploy.sh           # Automated permission hardening, Docker build & rollout
│   ├── backup.sh           # Timestamped archive & 7-day retention rotation
│   └── healthcheck.sh      # Automated HTTP 200 monitoring & self-healing restart
├── Dockerfile              # Hardened Nginx Alpine container definition
├── .dockerignore           # Build context exclusions
└── README.md               # Project documentation
```

---

## Quick Start & Deployment (Ubuntu / EC2)

### 1. Clone the Repository
```bash
git clone https://github.com
cd linux-fundamentals-project-70180540
```

### 2. Deploy via Docker
Ensure Docker is installed and port `80` is available, then run the automated deployment script:
```bash
chmod +x scripts/deploy.sh scripts/backup.sh scripts/healthcheck.sh
./scripts/deploy.sh
```

### 3. Verify Health Status
```bash
curl -i http://localhost/health.txt
docker ps
```

---

## Automation & Linux Hardening

- **Container Healthcheck:** Docker monitors `http://localhost/health.txt` every 30 seconds and automatically restarts the container on failure (`--restart unless-stopped`).
- **Scheduled Backups (`scripts/backup.sh`):** Creates compressed `.tar.gz` archives of `site/`, `scripts/`, and `Dockerfile` in `/var/backups/robotics-portfolio` while pruning backups older than the 7 most recent snapshots.
- **Network Security:** Configured with UFW firewall rules allowing only SSH (`22/tcp`) and HTTP (`80/tcp`).

---

## Author

**Muhammad Waseem**  
BS Robotics & Artificial Intelligence — *The University of Lahore*  
Department of Intelligent Systems, Mechatronics, Robotics, and Automation Engineering

# How to Install Docker on Windows Server

A simple, step-by-step guide for installing Docker on Windows Server 2022.

---

## Overview

Docker containers are lightweight, isolated environments bundling applications with all required dependencies. They run directly on the host OS without needing a full virtual machine, making them faster and more efficient than traditional virtualization.

---

## Prerequisites

- **Operating System**: Windows Server 2022
- **Requirements**:
  - Hyper‑V virtualization enabled
  - PowerShell with administrative privileges

---

## Installation Steps

### 1. Install Docker

Run the following commands in **elevated PowerShell**:

```powershell
Install-Module -Name DockerMsftProvider -Repository PSGallery -Force
# When prompted, confirm NuGet installation (Y)

Install-Package -Name docker -ProviderName DockerMsftProvider

Restart-Computer
```

Once your server restarts, Docker is ready to use.

---

## 2. Create a Simple Web Application Container for Testing

In PowerShell:

```powershell
cd \
mkdir Containers
cd Containers
New-Item dockerfile
notepad dockerfile
```

When editing the `dockerfile`, include:

```dockerfile
FROM mcr.microsoft.com/windows/servercore/iis
RUN powershell
COPY index.html C:/inetpub/wwwroot
```

Then create `index.html`:

```powershell
New-Item index.html
notepad index.html
```

Fill it with simple HTML, e.g.:

```html
<h1>Welcome to Web Application Endpoint</h1>
<p>Hosted on:</p>
<h2>container #1</h2>
```

---

## 3. Build and Run the Container

```powershell
docker build -t webserver .
docker images # Confirm the image exists
docker run --name container1 -d -p 80:80 webserver
```

- `-d`: run in detached mode
- `-p 80:80`: map host port 80 to container port 80

---

## 4. Test the Container

Open a browser and navigate to `http://localhost` on the server. You should see the `index.html` you created. Alternatively, access it from another machine on the network using the server’s IP or name.

---

## Use-Cases for Containers

- Microservices: each service runs independently in its own container
- Development & Testing: spin up environments quickly and consistently
- Streamlined Deployments: portable, repeatable application packaging

---

## Summary

| Step | Description                               |
| ---- | ----------------------------------------- |
| 1    | Install Docker with DockerMsftProvider    |
| 2    | Create Dockerfile and simple HTML page    |
| 3    | Build the container image                 |
| 4    | Run and test the containerized web server |

---

## References

- **Contact**: suonvicheak991@gmail.com | +855 89 73 84 60  
  **Role**: DevOps Engineer

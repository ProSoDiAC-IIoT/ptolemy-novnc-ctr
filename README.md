# Ptolemy II (Browser-based via noVNC)

This project provides a containerized version of Ptolemy II with full GUI access via a browser (noVNC).

## ✨ Features

- Full Ptolemy II GUI (Vergil)
- No local X11 required
- Works with Docker and Podman
- Accessible via browser

---

## 🏗️ Build

```bash
docker build -t ptolemy-novnc:dev . 
```

---

## ▶️ Run (under Docker)

```bash
docker run --rm -p 6080:6080 ptolemy-novnc:dev 
```

---

## 🌐 Access

Open your browser at:

http://localhost:6080/vnc.html

---

## 🧪 Test

Once inside:

1. Launch menu → Ptolemy (if not auto-started)
2. Open a demo model:
   - ptolemy/domains/sdf/demo/Butterfly.xml
3. Click "Run"

---

## 🐳 Run (under Podman, as alternative to Docker)

```bash
podman run --rm -p 6080:6080 ptolemy-novnc:dev 
```

---

## 🛠️ Notes

- Uses Xvfb + fluxbox + x11vnc + noVNC
- Based on Java 8 runtime
- GUI latency depends on browser/network

---

## 📦 Upstream

- https://github.com/icyphy/ptII

---

## 📜 License

This container packages and redistributes Ptolemy II.

* The licensing terms of Ptolemy II are defined by its upstream project.
* This repository does not modify or relicense Ptolemy II.
* Users must comply with the original license terms when using the software.

👉 See the upstream license for full details:
https://github.com/icyphy/ptII/blob/master/copyright.txt

---

## 🧾 Container / Wrapper Code

The Dockerfile and scripts in this repository are provided under:

* MIT License


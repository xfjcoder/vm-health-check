# vm-health-check
A DevOps learning project

# VM Health Checker - Usage

## Run Basic Health Check
```bash
./scripts/vm_health_checker.sh

## Run Health Check with Explain
./scripts/health_check.sh explain

## Basic Check Sample Out
CPU: 23% [OK], MEM: 67% [OK], DISK: 81% [Warning]

## Explain Check sample Out
===== VM Health Report =====
CPU Usage: 23% (OK)
Memory Usage: 67% (OK)
Disk Usage: 81% (Warning)
  - Low disk space may prevent logs or apps from writing data.
============================


---

### 6️⃣ Commit & Push Changes  
```bash
git add .
git commit -m "Initial project setup with health_check script and docs"
git push origin main


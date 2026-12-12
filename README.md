# Linux System Report

A Bash script that collects system information and saves it to a timestamped text file.

## What it reports
- Date, current user and hostname
- OS, kernel and uptime
- Disk space and memory usage
- Top processes by memory usage
- `ERROR` lines from `logs/application.log`

## How to run
```bash
git clone https://github.com/sri-saraneswar/linux-system-report.git
cd linux-system-report
bash report.sh
```
The report is saved in the `reports/` folder.

## What I learned
Variables, `if` conditions, output redirection and `set -u`.

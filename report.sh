#!/bin/bash
set -u

mkdir -p reports

REPORT_FILE="reports/system_reports_$(date +%Y%m%d_%H%M%S).txt"

{
	echo "============================================="
	echo "  LINUX SYSTEM INFORMATION REPORT "
	echo "============================================="
	echo "1.REPORT DATE"
	date
	echo

	echo "2.CURRENT USER"
	whoami
	echo

	echo "3.HOST NAME"
	hostname
	echo

	echo "4.OPERATING SYSTEM AND KERNEL"
	uname -a
	echo

	echo "5.SYSTEM UPTIME"
	uptime
	echo

	echo "6.DISK SPACE"
	df -h
	echo

	echo "7.MEMORY INFORMATION"
	if command -v free >/dev/null 2>&1;then
		free -h
	else
		echo " the free command is unavailble on this system"
	fi
	echo

	echo "8.TOP PROCESSES BY OPRATING SYSTEM"
	ps aux --sort=-%mem | head -n 6
	echo

	echo "9.ERROR FROM APPLICATION LOG"
	if [ -f "logs/application.log" ];then
		if grep -n "ERROR" logs/application.log;then
			echo
			echo "error search completed"
		else
			echo "no error message were found"
		fi
	else
		echo "log file not found: logs/application.log"
	fi
	echo "======================================================"
	echo "              END OF REPORT                           "

	echo "======================================================"
} > "$REPORT_FILE" 2>&1

echo "system report generated successfully"
echo "report location :$REPORT_FILE"



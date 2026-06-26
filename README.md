# 🛡️ PortSleuth — Bash Port Scanner & Suspicious Service Notifier

**PortSleuth** is a lightweight Bash-based security utility designed to help Linux administrators identify open TCP ports and detect unexpected or potentially suspicious network services.

Built as a practical Linux administration project, PortSleuth demonstrates the use of Bash scripting to automate routine security checks, improve system visibility, and support proactive server monitoring.

---

## ✨ Features

* 🔍 Scans active TCP listening ports
* 🛡️ Detects unexpected or unauthorized services
* ⚙️ Supports a customizable list of approved ports
* 📝 Generates timestamped audit logs
* 🗂️ Automatically removes log files older than seven days
* ⏰ Suitable for scheduled execution using `cron`
* 💻 Lightweight with no external dependencies beyond standard Linux utilities

---

## 📂 Project Structure

```text
portsleuth/
├── portsleuth.sh
├── logs/
└── README.md
```

---

## 🚀 Installation

Clone the repository:

```bash
git clone https://github.com/Kachinonye/portsleuth.git
cd portsleuth
```

Make the script executable:

```bash
chmod +x portsleuth.sh
```

Run PortSleuth:

```bash
./portsleuth.sh
```

---

## ⚙️ Configure Allowed Ports

Modify the list of expected ports inside the script to match your environment:

```bash
ALLOWED_PORTS=(22 80 443)
```

Example:

* **22** – SSH
* **80** – HTTP
* **443** – HTTPS

Any additional listening ports will be reported for further investigation.

---

## 📄 Log Output

PortSleuth stores scan results in the **logs/** directory with timestamps, making it easier to review historical activity and support basic auditing.

Old log files are automatically cleaned up after seven days to reduce clutter.

---

## 💼 Skills Demonstrated

This project showcases practical skills in:

* Linux System Administration
* Bash Shell Scripting
* Network Port Inspection
* Security Monitoring
* Process Automation
* Log Management
* Cron Job Automation
* Technical Documentation

---

## 🎯 Use Cases

PortSleuth is useful for:

* Linux System Administrators
* Junior DevOps Engineers
* Security Enthusiasts
* Students learning Linux administration
* Home lab environments
* Small server deployments

---

## 🔮 Future Enhancements

Planned improvements include:

* UDP port scanning
* Email alert notifications
* HTML reporting
* Configurable settings file
* JSON log export
* Service name resolution
* Whitelist and blacklist support
* Multi-host scanning

---

## 👨‍💻 Author

**Kachinonye Nmezi**

Junior Linux Administrator | Bash Scripting & Automation Specialist

GitHub: https://github.com/Kachinonye

---

## 📜 License

This project is licensed under the MIT License.

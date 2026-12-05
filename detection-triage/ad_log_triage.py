import csv
from datetime import datetime

# Target Windows Event IDs to monitor for adversarial activity
SUSPICIOUS_EVENTS = {
    "4625": "Failed Logon (Possible Password Spraying / Brute Force)",
    "4769": "Kerberos Service Ticket Request (Check for RC4 / Kerberoasting)",
    "4724": "Password Reset Attempt (Possible GenericAll ACL Abuse)",
    "4697": "New Service Installed (Possible PsExec Lateral Movement)"
}

def analyze_logs(csv_file_path):
    alerts = []

    with open(csv_file_path, mode="r", encoding="utf-8") as file:
        reader = csv.DictReader(file)
        for row in reader:
            event_id = row.get("EventID", "").strip()
            timestamp_str = row.get("TimeCreated", "").strip()
            account = row.get("TargetUserName", "Unknown").strip()
            enc_type = row.get("TicketEncryptionType", "").strip()

            if event_id in SUSPICIOUS_EVENTS:
                # Filter Event 4769 to RC4 (0x17), commonly associated with Kerberoasting
                if event_id == "4769" and enc_type != "0x17":
                    continue

                alerts.append({
                    "time": datetime.strptime(timestamp_str, "%Y-%m-%d %H:%M:%S"),
                    "event_id": event_id,
                    "description": SUSPICIOUS_EVENTS[event_id],
                    "account": account
                })

    if not alerts:
        print("Koi suspicious activity nahi mili.")
        return

# Sort alerts chronologically to compute detection window
    alerts.sort(key=lambda x: x["time"])
    first_attack_time = alerts[0]["time"]
    detection_time = alerts[-1]["time"]
    mttd_minutes = (detection_time - first_attack_time).total_seconds() / 60

    print(f"Total Alerts Found: {len(alerts)}")
    print(f"First Activity: {first_attack_time} | Last Detected: {detection_time}")
    print(f"Calculated Detection Window (MTTD): {mttd_minutes:.2f} minutes\n")

    for alert in alerts:
        print(f"[{alert['time']}] Event {alert['event_id']} -> {alert['description']} (User: {alert['account']})")

if __name__ == "__main__":
    analyze_logs("sample_security_logs.csv")

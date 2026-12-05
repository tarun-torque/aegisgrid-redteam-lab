# AegisGrid — Segmented Red Team & Adversarial Emulation Lab

> **Disclaimer:** Built and executed strictly within an isolated, offline VMware virtual lab environment for authorized security research, adversarial emulation, and defensive detection engineering.

## 1. Overview & Architecture
**AegisGrid** simulates an end-to-end enterprise red team engagement across segmented network zones rather than a flat single-host setup. It combines **Check Point Gaia/VSX** perimeter segmentation, **C2 redirector OpSec**, **Active Directory privilege escalation & lateral movement**, and **Purple Team log correlation**.

```text
[ External Attack Zone ]          [ Perimeter / DMZ ]          [ Internal Corporate AD Zone ]
 Kali + Covenant C2  --->  Ubuntu Apache Redirector  --->  Check Point Gaia/VSX  --->  DC01 (Domain Controller)
                                                                                   --->  APP01 (Member Server)
                                                                                   --->  WS01 (Windows Endpoint)
                                                                                   --->  LNX01 (Ubuntu Host)

# Hiring manager presentation
Describe this accurately as a guided lab, not a production incident.

**Opening:** I built a Linux DFIR exercise using a disposable Ubuntu VM and PowerShell SSH. I wanted to practice the complete incident lifecycle, from establishing a normal baseline to post-incident reporting.

**Detection:** I analyzed 2,000 synthetic authentication events using grep, awk, sort and uniq. One source generated 35 failures and one success in 17m30s. I investigated the target account privileges and separately generated a harmless Python listener and mock configuration changes. I did not assume causation.

**Challenge:** I initially reported containment successful, but repeated ps and ss checks showed the process still listening. I identified the process, preserved evidence, performed SIGTERM and independently verified that the process and listener were absent while SSH remained available.

**Recovery:** I validated the trusted backup, restored the configuration, compared seven current-state snapshots and reportedly tested SSH end-to-end. I developed Bash automation for six monitoring rules, eight acceptance tests and a twelve-check closure audit. I tested an integrity deviation and restored the configuration.

**Business outcome:** This was a simulated high-priority scenario, not a demonstrated production breach. I documented six residual risks and ten open actions. The main lessons were evidence-driven validation, clock synchronization, custody, protected storage and monitoring.

**Closing:** My next goal is to perform a blind DFIR capstone and add Windows, memory and network forensics.

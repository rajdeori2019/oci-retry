# oci-retry

Keeps trying to create one free Oracle Cloud Always Free ARM server (VM.Standard.A1.Flex)
until Oracle has capacity, then opens an issue and switches itself off.

- Runs every 30 minutes; each run tries about once a minute for ~28 minutes.
- Alternates 2 OCPU / 12 GB and 1 OCPU / 6 GB (both inside the Always Free allowance).
- All account details come from repository secrets: OCI_KEY, OCI_TENANCY, OCI_USER, OCI_FINGERPRINT, OCI_SSH_PUB.

`cloud-init.sh` runs once on the new server's first boot: timezone, 4 GB swap, updates, Python,
ffmpeg, fonts, fail2ban, auto security updates, and the Cloudflare Tunnel client. No app code or keys.

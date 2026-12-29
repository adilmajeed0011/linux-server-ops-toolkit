# Runbook: nginx is down

## Symptoms
- Website not loading (connection refused)
- Health check script reports: nginx is NOT running

## Diagnose
1. Check service state: `sudo systemctl status nginx`
2. Check the listening port: `sudo ss -tlnp | grep :80`
3. Read recent logs: `sudo journalctl -u nginx -n 20`

## Fix
1. Start the service: `sudo systemctl start nginx`
2. Verify: `systemctl is-active nginx` (expected: active)
3. Open the site in a browser and confirm it loads

## Prevention
- Run `scripts/check_nginx.sh` on a schedule
- Keep disk usage below 80% (`df -h`)

## Escalate
If nginx fails to start, attach the journalctl output to the ticket.

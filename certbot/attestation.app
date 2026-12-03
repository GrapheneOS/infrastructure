certbot certonly --webroot --webroot-path /srv/certbot --max-log-backups 0 --no-eff-email \
    --key-type ecdsa --elliptic-curve=secp384r1 --reuse-key --required-profile shortlived \
    --deploy-hook "systemctl reload nginx" \
    --cert-name attestation.app \
    -d attestation.app \
    -d www.attestation.app

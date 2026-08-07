FROM jlesage/firefox:latest

USER root

# Tools needed:
# - nss-tools: provides certutil for Firefox NSS DB
# - ca-certificates: system trust store tools (update-ca-certificates)
RUN apk add --no-cache nss-tools ca-certificates

# Copy startup script
COPY import-mitm-cert.sh /usr/local/bin/import-mitm-cert.sh
RUN chmod +x /usr/local/bin/import-mitm-cert.sh

# Run cert import at container startup, then launch original startup
ENTRYPOINT ["/bin/sh", "-c", "/usr/local/bin/import-mitm-cert.sh && exec /init"]
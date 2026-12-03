vault policy write ssh-test-client - <<'EOF'
path "ssh-test/sign/linux-test" {
  capabilities = ["create", "update"]
}
EOF

vault token create \
  -policy=ssh-test-client \
  -ttl=30m \
  -explicit-max-ttl=30m \
  -renewable=false

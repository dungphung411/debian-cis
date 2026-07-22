#!/bin/bash
# Change some variables

LOCAL_DIR="./"

FILES=(
  "sshd_login_grace_time.cfg"
  "sshd_idle_timeout.cfg"
  "configure_ssh_max_startups.cfg"
  "find_world_writable_file.cfg"
  "journald_compress.cfg"
  "journald_logs.cfg"
  "journald_write_persistent.cfg"
  "disable_ip_forwarding.cfg"
  "disable_nfs_rpc.cfg"
  "disable_ftp.cfg"
  "disable_http_proxy.cfg"
  "disable_http_server.cfg"
  "disable_imap_pop.cfg"
  "disable_nis.cfg"
  "disable_print_server.cfg"
  "disable_rsync.cfg"
  "disable_samba.cfg"
  "disable_snmp_server.cfg"
  "disable_wireless.cfg"
  "etc_issue_net_perms.cfg"
  "etc_issue_perms.cfg"
  "tmp_partition.cfg"
  "tmp_noexec.cfg"
  "run_shm_noexec.cfg"
)

OLD="status=audit"
NEW="status=enabled"

for fname in "${FILES[@]}"; do
  f="${LOCAL_DIR}/${fname}"

  if [ -f "$f" ]; then
    # Thay đúng dòng status=audit thành status=enabled
    sed -i "s/^${OLD}$/${NEW}/" "$f"
    echo "Updated: $f"
  else
    echo "File not found: $f" >&2
  fi
done
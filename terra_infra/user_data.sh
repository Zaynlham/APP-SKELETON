#!/bin/bash
set -euxo pipefail
dnf update -y
dnf install -y docker amazon-cloudwatch-agent
systemctl enable --now docker

cat > /opt/aws/amazon-cloudwatch-agent/etc/amazon-cloudwatch-agent.json <<'CWCONFIG'
{
  "agent": { "metrics_collection_interval": 60, "run_as_user": "root" },
  "logs": {
    "logs_collected": {
      "files": {
        "collect_list": [
          {
            "file_path": "/var/log/messages",
            "log_group_name": "/app-skeleton/dev/app",
            "log_stream_name": "{instance_id}/messages"
          },
          {
            "file_path": "/var/log/cloud-init-output.log",
            "log_group_name": "/app-skeleton/dev/app",
            "log_stream_name": "{instance_id}/cloud-init"
          },
          {
            "file_path": "/var/lib/docker/containers/*/*.log",
            "log_group_name": "/app-skeleton/dev/app",
            "log_stream_name": "{instance_id}/docker"
          }
        ]
      }
    }
  }
}
CWCONFIG

systemctl enable amazon-cloudwatch-agent
/opt/aws/amazon-cloudwatch-agent/bin/amazon-cloudwatch-agent-ctl \
  -a fetch-config -m ec2 \
  -c file:/opt/aws/amazon-cloudwatch-agent/etc/amazon-cloudwatch-agent.json -s

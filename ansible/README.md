# Ansible Kubernetes Deployment

This directory contains a simple Ansible playbook for deploying the Online Boutique frontend to Kubernetes.

## Prerequisites

- `ansible` installed.
- `kubectl` configured and able to access the target Kubernetes cluster.
- `community.kubernetes` Ansible collection installed.

## Install dependencies

```bash
ansible-galaxy collection install community.kubernetes
```

## Files

- `hosts.ini` - inventory file pointing to the local system.
- `deploy_frontend.yml` - playbook that applies the Kubernetes deployment manifest and waits for rollout.
- `README.md` - this document.

## Run the playbook

```bash
cd ansible
ansible-playbook -i hosts.ini deploy_frontend.yml
```

## Notes

- The playbook reads the Kubernetes manifest from `../k8s/deployment.yaml`.
- If you are using a remote control node, update `hosts.ini` and the connection settings accordingly.

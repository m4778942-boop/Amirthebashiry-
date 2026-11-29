# Cloud desktop on GitHub

This repo starts a temporary Linux desktop on a GitHub-hosted runner.
You reach it with Tailscale and RustDesk. Nothing runs on your laptop.

## Secrets (required)

In the repo go to Settings → Secrets and variables → Actions and set:

| Name | Value |
|---|---|
| `TAILSCALE_AUTH_KEY` | A reusable Tailscale auth key |
| `RUSTDESK_PASSWORD` | The RustDesk permanent password |

Do not put those values in files. This repository is public, so anything committed is visible to the internet.

If an auth key was ever committed, revoke it in the [Tailscale admin console](https://login.tailscale.com/admin/settings/keys) and create a new one. Old commits still contain the old key.

## Start the cloud PC

Open this shortcut and click **Run workflow**:

https://github.com/m4778942-boop/Amirthebashiry-/actions/workflows/cloud-desktop.yml

Then open the running job log. It prints:

- Tailscale hostname: `gh-cloud-pc`
- Tailscale IPv4
- RustDesk ID

On your phone install Tailscale (same account) and RustDesk. Connect to that ID with `RUSTDESK_PASSWORD`.

## Limits

GitHub does not offer a Windows 10 runner and standard runners have no GPU.
The desktop is Ubuntu, about 2 CPU and 7 GB RAM, and dies when the job ends (max about 6 hours).
It is fine for a browser and light apps. It is not a cloud gaming PC.

Making the repository private is strongly recommended.

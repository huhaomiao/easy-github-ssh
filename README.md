# 🚀 Easy GitHub SSH Deploy Key Wizard

[🇨🇳 中文版文档 / Chinese Documentation](README_zh.md)

Say goodbye to the tedious process of `ssh-keygen` and manual `vim ~/.ssh/config`!
This is an automated Bash script designed for both lazy folks and geeks. With just one line of command, it automatically generates a dedicated GitHub Deploy Key on your Linux server and completely automates all underlying SSH configurations.

## ✨ Features
- 🔑 Automatically generates a passwordless key using the most secure `ed25519` encryption algorithm.
- 📝 Automatically creates and sets the correct permissions for `~/.ssh/config` along with an isolated alias for your repository.
- 🤖 Automatically bypasses the `StrictHostKeyChecking` fingerprint prompt for the first connection.
- 💡 Interactive guide throughout the process—just copy, paste, and press Enter.

## 📦 How to use?

In any new server terminal, run the following single-line command (make sure to replace the URL with your actual forked or uploaded raw address):

```bash
bash <(curl -s https://raw.githubusercontent.com/<YOUR_GITHUB_USERNAME>/github-ssh-wizard/main/install.sh)
```

### Execution Flow

1. Enter your project identifier (e.g., `my-project`).
2. A green string of your public key will light up on the screen—copy it.
3. Paste the public key into your repository's GitHub -> Settings -> Deploy Keys.
4. Press Enter. The script will test the connection and celebrate your success!

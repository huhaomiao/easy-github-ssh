# 🚀 Easy GitHub SSH Deploy Key Wizard

[🇺🇸 English Documentation / 英文版文档](README.md)

告别繁琐的 `ssh-keygen` 和 `vim ~/.ssh/config`！
这是一个专为懒人和极客准备的自动化 Bash 脚本。只需一行命令，自动在 Linux 服务器上生成 GitHub 专用部署密钥（Deploy Key），并全自动完成所有底层配置。

## ✨ 特性
- 🔑 自动采用最安全的 `ed25519` 加密算法生成无密码密钥
- 📝 自动创建并正确设置 `~/.ssh/config` 权限与多仓库隔离别名
- 🤖 自动屏蔽首次连接的 `StrictHostKeyChecking` 指纹询问弹窗
- 💡 交互式引导，全程只需复制粘贴加回车

## 📦 如何使用？

在任何新服务器的终端中，运行以下单行命令（确保将命令中的 URL 替换为您 Fork 或自行上传的真实地址）：

```bash
bash <(curl -s https://raw.githubusercontent.com/<YOUR_GITHUB_USERNAME>/github-ssh-wizard/main/install.sh)
```

### 运行流程图

1. 输入你的项目简写（例如 `my-project`）。
2. 屏幕上会亮起一串绿色的公钥，复制它。
3. 把公钥贴到 GitHub 的 Deploy Keys 里。
4. 按下回车，脚本会测试连接，并撒花宣告成功！

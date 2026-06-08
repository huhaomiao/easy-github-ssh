#!/bin/bash
set -e

# 颜色定义
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color
BOLD='\033[1m'

echo -e "${BLUE}${BOLD}=========================================${NC}"
echo -e "${BLUE}${BOLD}   🚀 Easy GitHub SSH Deploy Key Wizard  ${NC}"
echo -e "${BLUE}${BOLD}=========================================${NC}"
echo ""

# 1. 询问标识符
echo -e "${YELLOW}请输入此密钥的项目标识名 / Please enter project identifier for this key (如/e.g. smart-qc, 不能包含空格/no spaces):${NC}"
read -p "> " PROJECT_NAME

if [ -z "$PROJECT_NAME" ]; then
    echo "项目名不能为空！退出。 / Project name cannot be empty! Exiting."
    exit 1
fi

KEY_PATH="$HOME/.ssh/id_ed25519_${PROJECT_NAME}"

# 2. 生成密钥
if [ -f "$KEY_PATH" ]; then
    echo -e "${YELLOW}⚠️ 发现已存在密钥 / Found existing key: $KEY_PATH, 跳过生成步骤 / skipping generation.${NC}"
else
    echo -e "${GREEN}正在生成 ed25519 SSH 密钥对 / Generating ed25519 SSH key pair...${NC}"
    ssh-keygen -t ed25519 -f "$KEY_PATH" -N "" -q
fi

# 3. 打印公钥
echo ""
echo -e "${BLUE}=================== 您的公钥 / Your Public Key ===================${NC}"
cat "${KEY_PATH}.pub"
echo -e "${BLUE}==================================================================${NC}"
echo ""

# 4. 交互式暂停
echo -e "${YELLOW}👉 第一步 (Step 1): 请用鼠标完整复制上方的公钥内容 / Please copy the entire public key content above.${NC}"
echo -e "${YELLOW}👉 第二步 (Step 2): 前往项目的 GitHub -> Settings -> Deploy keys 页面将其添加 / Go to your project's GitHub -> Settings -> Deploy keys page and add it.${NC}"
echo -e "${YELLOW}👉 第三步 (Step 3): 【配置完成后，请按回车键继续 / After adding, press Enter to continue...】${NC}"
read -r 

# 5. 配置 ~/.ssh/config
echo -e "${GREEN}正在配置 SSH Config / Configuring SSH Config...${NC}"
mkdir -p ~/.ssh
touch ~/.ssh/config

# 检查是否已经配置过，防止重复追加
if ! grep -q "IdentityFile ${KEY_PATH}" ~/.ssh/config; then
cat << EOF >> ~/.ssh/config

# Added by GitHub SSH Wizard for $PROJECT_NAME
Host github.com-$PROJECT_NAME
    HostName github.com
    User git
    IdentityFile ${KEY_PATH}
    IdentitiesOnly yes
EOF
    echo -e "${GREEN}✅ SSH Config 注入成功！ / SSH Config injected successfully! (别名/Alias: github.com-${PROJECT_NAME})${NC}"
else
    echo -e "${YELLOW}⚠️ 发现配置已存在，跳过注入 / Configuration exists, skipping injection.${NC}"
fi

chmod 600 ~/.ssh/config

# 6. 测试连接
echo -e "${GREEN}正在测试连接 / Testing connection... (自动忽略首次指纹告警 / auto-accepting first fingerprint warning)${NC}"
set +e
ssh -o StrictHostKeyChecking=accept-new -T "git@github.com-$PROJECT_NAME" 2>&1 | grep -q "successfully authenticated"
AUTH_SUCCESS=$?
set -e

echo ""
if [ $AUTH_SUCCESS -eq 0 ]; then
    echo -e "${GREEN}${BOLD}🎉 恭喜！连接 GitHub 鉴权成功！一切就绪！ / Congratulations! GitHub authentication successful! All set!${NC}"
    echo ""
    echo -e "接下来您可以使用以下命令克隆代码库 / Next, you can clone your repository using the following command"
    echo -e "(注意主机名换成了我们配置的别名 / Note the hostname uses our configured alias):"
    echo -e "${BLUE}git clone git@github.com-${PROJECT_NAME}:<YOUR_GITHUB_USERNAME>/<YOUR_REPO_NAME>.git${NC}"
else
    echo -e "${YELLOW}⚠️ 似乎尚未成功鉴权 / Authentication seems to have failed, 请检查公钥是否正确添加至 GitHub / please check if the public key was added correctly to GitHub.${NC}"
fi
echo ""

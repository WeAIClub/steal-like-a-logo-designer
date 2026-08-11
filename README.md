# steal-like-a-logo-designer

> Steal logo design tricks from Douyin videos and craft custom logos tailored to your brand.
> 从抖音设计视频偷师 logo 手法，用 AI 为你的品牌量身生成专属 logo。

一个给 AI Agent 用的 Skill：收集抖音上的高质量 logo 设计视频，把其中的设计手法"偷"出来，结合你的品牌背景，生成属于你自己的 logo。

## 🎯 核心思路 · Core Idea

抖音上有大量设计公司发布的高质量 logo 设计视频 —— 视频里讲清楚了品牌背景、设计思路和最终 logo 形态。这些素材是绝佳的"设计师思路样本"。

This skill lets an AI agent **learn from those videos** and apply the same design logic to your own brand.

## 🛠️ 工作流 · Workflow

两条主流程（经测试，效果最佳的两种）：

### 方法一（推荐 / Best）

```
下载抖音 logo 设计视频
        ↓
剪映抽帧（保留关键设计步骤）
        ↓
输入品牌名称与背景
        ↓
        Agent 生成结构化图像提示词
        ↓
当前图像生成工具产出 logo
```

### 方法二（次选 / Good）

```
下载抖音视频
        ↓
Gemini 抽取设计手法 → JSON
        ↓
输入 JSON + 品牌名称与背景
        ↓
        Agent 生成结构化图像提示词
        ↓
当前图像生成工具产出 logo
```

## 📦 Skill 内容 · What's Inside

- `SKILL.md` —— 给 AI Agent 读取的主指令文件
- `agents/openai.yaml` —— Codex 的展示名称和默认调用语
- `scripts/setup_new_mac.sh` —— 安装 Codex / Claude Code 软链

## 🚀 安装与使用 · Install & Usage

```bash
mkdir -p ~/Documents/Projects
git clone https://github.com/WeAIClub/steal-like-a-logo-designer ~/Documents/Projects/steal-like-a-logo-designer
bash ~/Documents/Projects/steal-like-a-logo-designer/scripts/setup_new_mac.sh
```

脚本会让 Codex 的 `~/.agents/skills/` 和 Claude Code 的 `~/.claude/skills/` 指向同一份 checkout。重启 Agent 后告诉它：

> 用 steal-like-a-logo-designer 帮我设计一个 logo，品牌叫 XXX，背景是……

Agent 会读取 `SKILL.md` 按流程执行。

此 Skill 不含密钥或私密数据，新 Mac 无需隔空投送其他文件。

## 📜 License

MIT

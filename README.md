# WriteWise Essay Coach

一个面向四六级、考研英语和雅思写作的英语作文练习工具，包含可直接使用的响应式网页，以及可复用的 Codex Skill。

[在线体验](https://laishangen.github.io/writewise-essay-coach/) · [Codex Skill](.agents/skills/writewise-essay-coach) · [本地运行](#本地运行)

![WriteWise 网页预览](docs/assets/writewise-preview.png)

## 项目亮点

- 支持四级、六级、考研英语、IELTS Task 1 和 IELTS Task 2 五种独立写作标准。
- 不同模式拥有独立的字数范围、评分维度、修改优先级、结构建议和润色策略。
- 错误标注直接显示在可编辑作文中：红色表示语法/单词错误，橙色表示中式英语，蓝色表示标准优化项。
- 点击高亮内容可查看修改原因，并直接在原文中应用修改。
- 双层评价：先列语法与中式英语错误，再单独诊断用词（精准度、搭配、语域、重复、简洁、具体性）和用句（多样性、信息流、句长节奏、强调、衔接、学术化）。
- 提分路径按真实收益排序，每条给出改前原句、改后句子、影响的评分项、提分原因和可迁移规则。
- 评分依据对齐官方档次描述：四六级总体印象五档、考研 B 节五档、IELTS 四项 Band 7/8/9 描述。
- 草稿顶部支持自定义标题，点击星标可收藏到独立作文集，并显示标题与保存日期。
- 润色对比始终使用点击“检查作文”时保存的首版原文。
- 可自动生成针对当前文章的评分、修改建议和提升建议，不截断唯一的语法问题。
- 切换写作模式不会自动重新分析，必须由用户主动点击“检查作文”。

## 写作标准

| 模式 | 篇幅 | 评分 |
| --- | --- | --- |
| 四级 CET-4 | 120–180 词 | 15 分制 |
| 六级 CET-6 | 150–200 词 | 15 分制 |
| 考研英语大作文 | 160–200 词 | 20 分制 |
| IELTS Task 1 | 至少 150 词 | Band 1–9 |
| IELTS Task 2 | 至少 250 词 | Band 1–9 |

雅思两项任务均按四项标准评估：

- Task 1：任务完成度、连贯与衔接、词汇资源、语法范围与准确性。
- Task 2：任务回应、连贯与衔接、词汇资源、语法范围与准确性。

## 在线版本说明

在线网页默认使用浏览器本地规则初筛，不会调用 AI 后端，也不会消耗网站所有者的模型 Token。

本地规则不能完全替代模型对文章语义和上下文的深度理解。需要完整的 AI 逐句分析时，请使用仓库中的 Codex Skill。

如果希望直接在网页中调用 Agent 深度批改，可以启动仓库附带的本地桥接服务。它只监听 `127.0.0.1`，复用当前电脑已经配置好的 Codex CLI 模型，不需要在网页中填写 API Key：

```text
双击 start-agent.bat
```

或在 PowerShell 中运行：

```powershell
node server/agent-bridge.js
```

然后打开：

```text
http://127.0.0.1:4180/
```

这个模式会把你输入的文章发送给当前 Codex CLI 所配置的模型提供方，例如 DeepSeek，并消耗你在该提供方账户中的额度。服务不会把文章上传到本项目作者的服务器。

## 为什么不需要 API Key

Skill 是交给 Agent 读取的评分与改写规范，不包含模型，也不自行执行推理。用户在 Codex、Claude Code、Cursor、Copilot、Gemini 或其他支持项目指令/自定义 Skill 的 Agent 中调用它时，模型调用由该 Agent 自己的账户额度承担。

因此这个仓库：

- 不包含托管式 AI 后端，也不需要访客向网页填写 API Key
- 本地 Agent 模式直接复用运行者自己的 Codex CLI 配置
- GitHub Pages 公开版只提供无需联网模型调用的静态规则初筛
- 访问者调用模型时消耗的是访问者自己的账户额度

## 跨 Agent 使用

Skill 位于：

```text
.agents/skills/writewise-essay-coach
```

页面还提供常见 Agent 的入口：

```text
AGENTS.md
CLAUDE.md
GEMINI.md
.github/copilot-instructions.md
.cursor/rules/writewise-essay-coach.mdc
.windsurfrules
```

在 Codex 中调用：

```text
$writewise-essay-coach
```

其他 Agent 可以在 GitHub 中下载或克隆整个仓库，作为项目打开后读取对应入口；也可以在支持自定义 Skill 的产品中导入 `.agents/skills/writewise-essay-coach`。

把该目录复制到 Codex 个人 Skills 目录：

```text
%USERPROFILE%\.agents\skills\
```

使用 Skill 时，模型调用消耗的是使用者当前 Agent 自己的额度。这个项目不会承担他人的模型费用。

## 本地运行

仅运行静态网页：

```powershell
python -m http.server 4173 --directory docs
```

打开 `http://127.0.0.1:4173/`。网页使用本地规则初筛，不需要 API Key；完整的上下文分析、用词用句诊断和高分升级由 Agent 加载 Skill 后完成。

运行网页 + 本地 Agent：

```powershell
node server/agent-bridge.js
```

打开 `http://127.0.0.1:4180/`。点击“检查作文”后，桥接服务会启动 `codex exec`，加载 `.agents/skills/writewise-essay-coach/SKILL.md`，并根据当前 Codex 配置调用模型。`codex login status` 显示未登录，不一定表示不可用；只要 `config.toml` 中配置了可用的自定义模型提供方，就可以正常运行。

## Skill 批改输出内容

Agent 调用 Skill 后应输出六部分：

1. `errors` 逐句错误修正（语法、拼写、词形、中式英语）
2. `diagnostics` 用词用句诊断（精准度、搭配、语域、重复、简洁、具体性 / 句式多样性、信息流、节奏、强调、衔接、学术化）
3. `upgrade_plan` 高分升级路径（按提分收益排序，含改前/改后/原因/可迁移规则）
4. `polished` 保留原意的完整润色稿
5. `score` 按当前考试标准的评分与依据
6. `suggestions` 结合原文的具体建议

## 技术栈

- HTML5
- CSS3
- 原生 JavaScript
- Codex Skill
- GitHub Pages

## 仓库结构

```text
writewise-essay-coach/
├─ docs/                         # 静态网站与预览截图
├─ server/agent-bridge.js        # 仅本机使用的 Codex Agent 桥接服务
├─ start-agent.bat               # Windows 一键启动本地 Agent
├─ .agents/skills/
│  └─ writewise-essay-coach/     # Codex Skill
├─ AGENTS.md                     # 通用 Agent 入口
├─ CLAUDE.md                     # Claude Code 入口
├─ GEMINI.md                     # Gemini CLI 入口
├─ .github/copilot-instructions.md
├─ .cursor/rules/
├─ .windsurfrules
├─ README.md
└─ .gitignore
```

## 更新网站

网站由 `main` 分支的 `/docs` 目录发布。修改 `docs/` 后提交并推送：

```powershell
git add docs
git commit -m "Update website"
git push
```

GitHub Pages 会自动更新。

## 使用声明

- 评分和修改建议仅用于英语写作练习参考，不代表官方考试成绩。
- 在线静态版可能漏检需要深层语义判断的问题。
- 请勿将本工具用于代写、抄袭或规避学校及考试规则。
- 仓库不包含 API Key、模型代理或付费推理服务；AI 分析由使用者自己的 Agent 提供。

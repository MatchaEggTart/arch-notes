#!/usr/bin/env bash
# 一次性安装所有 skill 到 ~/.agents/skills（全局）
# -g 全局安装；-y 跳过交互确认

# ---- 技能发现 / 管理 ----
# find-skills：在 agent 会话里搜索、发现、安装 skills
npx skills add https://github.com/vercel-labs/skills --skill find-skills -g -y

# ---- 编码规范 ----
# karpathy-guidelines：减少常见 LLM 编码错误的行为准则（写/改代码时避免过度设计、做外科手术式修改）
npx skills add https://github.com/forrestchang/andrej-karpathy-skills -g -y

# ---- 规划 / 需求 ----
# grill-me：写代码前反复盘问你的方案，逼你想清楚需求和边界，防止过早动手，！！！问问题用
npx skills add https://github.com/mattpocock/skills --skill grill-me -g -y
npx skills add https://github.com/mattpocock/skills --skill grilling -g -y

# 结合领域驱动设计、能对着你的代码库盘问，！！！写代码用
npx skills add https://github.com/mattpocock/skills --skill grill-with-docs -g -y
npx skills add https://github.com/mattpocock/skills --skill domain-modeling -g -y

# ---- 研究 / 数学 ----
# research：开后台 agent 对着一手来源（官方文档、源码、规范）做调研，结论逐条带引用，写进一个 md 文件
# !!! 通用调研 skill，不是数学专用；本地 study skill 的 RESOURCES.md 流程依赖它
npx skills add https://github.com/mattpocock/skills --skill research -g -y

# ===== 依赖：python-sympy =====
# sympy skill 本身只是 prompt，真正算数要靠系统 python 的 sympy 包（Arch 走 pacman，不要全局 pip）
sudo pacman -S --needed python-sympy

# sympy：符号计算（极限、求导、积分、级数展开、解方程、符号线代、LaTeX 输出），用来验算手推结果
npx skills add https://github.com/k-dense-ai/scientific-agent-skills --skill sympy -g -y
# !!! 安装时会报 "PromptScript does not support global skill installation"，那是副产品格式的告警，
# !!! skill 本体已复制到 ~/.agents/skills，不影响使用

# ---- 前端 ----
# frontend-design：生成有设计感、拒绝「AI 味」的前端界面（排版/配色/动效）
npx skills add https://github.com/anthropics/skills --skill frontend-design -g -y

# ---- 测试 / 造 skill ----
# skill-creator：教你一步步编写、测试、迭代改进自己的 skill
npx skills add https://github.com/anthropics/skills --skill skill-creator -g -y

# ---- Obra Superpowers（只装核心 5 个，跳过 subagent/worktree 那批）----
# using-superpowers：Superpowers 的入口/引导 skill，串联整套工作流
npx skills add https://github.com/obra/superpowers --skill using-superpowers -g -y
# brainstorming：写代码前结构化对话，把模糊想法变成明确的设计和规格
npx skills add https://github.com/obra/superpowers --skill brainstorming -g -y
# writing-plans：把实现拆成小步、可评审的计划
npx skills add https://github.com/obra/superpowers --skill writing-plans -g -y
# test-driven-development：强制 TDD 红-绿-重构循环（先写测试，再看它失败）
npx skills add https://github.com/obra/superpowers --skill test-driven-development -g -y
# verification-before-completion：任务标记「完成」前必须验证，禁止想当然
npx skills add https://github.com/obra/superpowers --skill verification-before-completion -g -y

# 全套规范、但太大，现在不装
# npx skills add https://github.com/obra/superpowers -g -y

# webapp-testing：用 Playwright 自动化测试本地 Web 应用（含 server 生命周期管理脚本）!!! 太冗余了
# npx skills add https://github.com/anthropics/skills --skill webapp-testing -g -y

# vercel-react-best-practices：React/Next.js 性能最佳实践（约 70 条规则：bundle、重渲染、数据获取） !!! 可能下架了
# npx skills add https://github.com/vercel-labs/agent-skills --skill vercel-react-best-practices -g -y

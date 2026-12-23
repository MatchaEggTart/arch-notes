# fzf-tab：把 zsh 的 Tab 补全菜单换成 fzf 模糊搜索（需要先装 fzf）
# 官方仓库没有，AUR 有 fzf-tab；这里用 oh-my-zsh 自定义插件方式
git clone https://github.com/Aloxaf/fzf-tab ~/.oh-my-zsh/custom/plugins/fzf-tab
# .zshrc 的 plugins=(...) 中加上 fzf-tab：
#   plugins=(git fzf zsh-autosuggestions fzf-tab zsh-syntax-highlighting)
# 注意：fzf-tab 放在其他补全插件之后，zsh-syntax-highlighting 保持在最后。

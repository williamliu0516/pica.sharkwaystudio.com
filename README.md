# pica.sharkwaystudio.com

PICA 期末作品页，GitHub Pages 托管在 https://pica.sharkwaystudio.com/ 。纯静态，没有构建步骤，直接改 `index.html` 和 `assets/`，推送后 Pages 自动更新。

本地预览：`python3 -m http.server 8000`，打开 http://localhost:8000

来历：2026-12-07 从 yanchenguo.com 仓库的 `pica-final-project/` 搬过来，那边已经撤下。`assets/css`、`assets/js` 是当时的副本，跟 yanchenguo.com 不再同步。

## 为什么是子域名

sharkwaystudio.com 只做了 App 备案（Zool，鲁ICP备2026065615号-1A），没有网站备案。
主域名 `@` 和 `feedback` 必须继续解析到阿里云 ECS，否则备案可能被取消接入，所以主域名不能指向这里。
这个页面只用子域名 `pica`：阿里云云解析里一条 CNAME `pica` → `williamliu0516.github.io`。

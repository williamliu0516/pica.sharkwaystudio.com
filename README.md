# pica.sharkwaystudio.com

PICA 期末作品页，GitHub Pages 托管在 https://pica.sharkwaystudio.com/ 。

内容是 `yanchenguo.com` 仓库里 `pica-final-project/` 的副本，不要直接改这里的 `index.html`：
在 yanchenguo.com 里改好后跑

```sh
scripts/sync-pica.sh      # 复制页面和它用到的 css / js / 图片 / 视频，并检查引用的文件都在
```

再提交、推送。

## 为什么是子域名

sharkwaystudio.com 只做了 App 备案（Zool，鲁ICP备2026065615号-1A），没有网站备案。
主域名 `@` 和 `feedback` 必须继续解析到阿里云 ECS，否则备案可能被取消接入，所以主域名不能指向这里。
这个页面只用子域名 `pica`：阿里云云解析里一条 CNAME `pica` → `williamliu0516.github.io`。

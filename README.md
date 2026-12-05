# 算法学习专栏（每日镜像）

这是 [leebha.com](https://leebha.com/algorithm.html) 上「算法学习专栏」的每日自动镜像仓库。

- 在线阅读：<https://leebha.com/algorithm.html>（正式站，唯一内容源）
- 按期浏览：`figs/1.html` … `figs/N.html`
- 总课表：[timetable.html](timetable.html)
- 进度文件：[algorithm-progress.json](algorithm-progress.json)

## 更新方式

本仓库不做人工编辑。每天凌晨课程生成并发布到 leebha.com 之后，由云主机上的
`sync.sh` 把站点产物（首页、逐期页面、总课表、进度文件）整份同步过来并提交一次。
每期一个 commit，commit message 记录当期期数。

## 目录

```
index.html                 算法专栏首页（= leebha.com/algorithm.html）
figs/1.html … figs/N.html  逐期课程页面，单文件、内联样式，无外部依赖
timetable.html             总课表（分阶段锚点）
algorithm-progress.json    课程进度数据
sync.sh                    同步脚本（由定时任务调用）
```

## 说明

页面是构建产物，不是源材料；改动请到生成侧（`build_site.py` / `build_fig_*.py`）修改后重新生成，
直接改本仓库的文件会在下一次同步时被覆盖。
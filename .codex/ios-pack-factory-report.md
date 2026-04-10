# iOS Pack Factory Report

## 项目结果
- 项目名：`Hush`
- 显示名：`Hush`
- Bundle ID：`沿用模板，不改`
- 输出目录：`/Users/liuyifu/Documents/work/Hush`
- 模板目录：`/Users/liuyifu/Documents/work/AAAmoban`
- 文本替换文件数：`72`
- 路径重命名次数：`4`
- Associated Domain：`applinks:hush.weboxapp.cn`

## Pod 状态
- 初期整理完成后执行 `pod install` 失败，返回码：`1`

## FeatureHub 功能命中
- 模板内置功能，直接沿用 `AAAmoban`：`我的（客服/设置）`
- 1. `助眠助手（番茄时钟+专注币）` / `StoryLab/Controller/助眠助手（番茄时钟+专注币）` / 文件数=6
- 2. `助眠助手（番茄时钟+专注币）` / `StoryLab/View/助眠助手（番茄时钟+专注币）` / 文件数=4

## 模块并入结果
- 已直接并入 `2` 组模块，复制文件 `10` 个，并已同步到 `project.pbxproj`
- 1. `助眠助手（番茄时钟+专注币）` / `StoryLab/Controller/助眠助手（番茄时钟+专注币）` -> `/Users/liuyifu/Documents/work/Hush/Hush/Controller/助眠助手（番茄时钟+专注币）` / 文件数=6
- 2. `助眠助手（番茄时钟+专注币）` / `StoryLab/View/助眠助手（番茄时钟+专注币）` -> `/Users/liuyifu/Documents/work/Hush/Hush/View/助眠助手（番茄时钟+专注币）` / 文件数=4

## MainViewController 自动接入
- 本次没有可自动接入的 tab 配置，保留模板默认内容
- 这些功能还没有 tab preset，暂未自动接入：`我的（客服/设置）, 助眠助手（番茄时钟+专注币）`

## 首功能广告迁移
- 未执行：未找到可承接广告逻辑的首个业务功能

## 资源自动补齐
- 本阶段默认关闭，资源自动补齐逻辑已保留，后续阶段再打开

## 关键词兜底候选
- 1. `FeatureHub` / `FeatureHub/StoryLab/Controller/助眠助手（番茄时钟+专注币）` / score=332 / 关键词=专注币, 助眠助手, 番茄时钟
- 2. `FeatureHub` / `FeatureHub/StoryLab/View/助眠助手（番茄时钟+专注币）` / score=216 / 关键词=专注币, 助眠助手, 番茄时钟
- 3. `FeatureHub` / `FeatureHub/StoryLab/View/助眠助手` / score=108 / 关键词=助眠助手
- 4. `FeatureHub` / `FeatureHub/StoryLab/Controller/助眠助手` / score=36 / 关键词=助眠助手
- 5. `Stack` / `Stack/Stack/Controller/Focus` / score=4 / 关键词=专注币
- 6. `Stack` / `Stack/Stack/Controller/Home` / score=4 / 关键词=专注币
- 7. `Atmosphere` / `Atmosphere/Atmosphere/Controller/Tomato` / score=2 / 关键词=番茄时钟
- 8. `PaceMate` / `PaceMate/PaceMate/Controller/Main` / score=2 / 关键词=助眠助手
- 9. `Tictactoe` / `Tictactoe/Tictactoe/Controller/Main` / score=2 / 关键词=助眠助手
- 10. `EchoNest` / `EchoNest/EchoNest/Controller/Home` / score=1 / 关键词=专注币

## 剩余人工步骤
- 去飞书确认下一个包的功能边界和交付说明
- 去蓝湖核对页面、状态和交互细节
- 业务模块已经默认并入新工程；如果有漏项，再从关键词候选里补
- 需要增减 tab 时，只改 `MainViewController.m` 里的 `addChildViewControllers`
- 自动补资源只解决引用能反查到的文件，视觉稿细调和缺口资源还要再过一遍
- 按设计图继续调整 UI 和交互
- 本地跑一遍工程和核心页面
- 初始化或检查 git remote，再提交和推送
- 截图里的“慎用”不是功能，不接入工程
- 助眠助手使用带番茄时钟和专注币的完整模块

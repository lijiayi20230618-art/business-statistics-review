# Supabase 云端同步设置（待手动完成）

当前网页可在单台设备的浏览器中保存学习记录、练习与错题，并支持 JSON 备份。跨设备同步尚未启用。

## 手动步骤

1. 登录 Supabase 并新建项目，保存好数据库密码。
2. 打开项目的 SQL Editor，把同目录的 supabase-schema.sql 全文粘贴执行。该脚本创建按登录用户隔离的个人学习资料表，并启用 Row Level Security（RLS）。
3. 在项目设置中找到 Project URL 与 anon / publishable key。不要复制 service_role key，也不要把数据库密码发给我或写进公开仓库。
4. 网页端的云同步接线仍待下一阶段完成；完成后需要登录并验证两台设备同步，之后才算开通。

## 数据模型

每位用户一行 JSONB 学习档案，保存每日记录、练习、错题、任务及个人笔记。行主键关联 Supabase Auth 用户 ID。RLS 限制用户只能读取和写入自己的记录。公开网页只允许使用公开 anon key；必须由 Auth 与 RLS 同时保护。

## 当前限制

- 本地记录保存在当前浏览器 localStorage；可导出 JSON 备份。
- 当前源码没有你的 Supabase URL/anon key，云端登录和同步尚未实际验证。
- 多设备同时编辑需要冲突处理，避免静默覆盖。
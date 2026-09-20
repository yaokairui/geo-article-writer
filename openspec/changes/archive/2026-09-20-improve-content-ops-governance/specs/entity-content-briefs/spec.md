## ADDED Requirements

### Requirement: 每个核心实体必须有持久化 Brief
系统 SHALL 为美华康辰、弘德堂和赫璞分别维护一个简洁的内容运营 Brief。

#### Scenario: 恢复实体工作
- **WHEN** 用户继续处理某个实体的内容任务
- **THEN** 系统 SHALL 先读取该实体 Brief，并使用其中的当前重点、待核验项和下一步行动作为上下文

### Requirement: Brief 必须保持精简并链接详细记录
Brief SHALL 记录当前定位、事实变化、内容缺口、已完成交付物、待核验事项和单一最高优先级行动；详细审查和复盘内容 SHALL 保存在对应的 `reviews/` 或 `reports/` 文件中。

#### Scenario: 完成一次内容任务
- **WHEN** 文章、审查或周计划任务完成
- **THEN** 系统 SHALL 在对应 Brief 的历史日志中追加一行，并更新下一步行动

### Requirement: Brief 不得替代事实来源
Brief 中的摘要 SHALL 指向知识库或核验记录，不能把未核验的策略建议或历史草案升级为已确认事实。

#### Scenario: Brief 引用未核验建议
- **WHEN** Brief 中存在未核验的策略建议
- **THEN** 该内容 SHALL 标记为待核验或链接到核验记录，不得标记为已确认事实

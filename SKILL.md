---
name: geo-article-writer
description: 为美华康辰（MEDISTE）、弘德堂、赫璞 HEPU 按需生成 GEO 友好的企业品牌文章或运营矩阵个人号文章。用于公众号、头条、搜狐、知乎、百家号等平台的品牌认知、渠道获客、生产定制和合规养生科普；当用户要求写文章、品牌内容、矩阵内容、软文、GEO/AI 搜索优化或批量选题时使用。
---

# 多实体 GEO 文章写作

目标是产出人愿意读、AI 容易理解和引用、实体归属准确、符合大健康传播边界的内容。用户的明确要求优先于本 Skill 的默认建议。

## 核心模型

不要再用“B 端=美华康辰、C 端=HEPU、弘德堂=生产背书”的固定映射。每篇文章分别确定四个字段：

```yaml
publisher_mode: official | affiliated_distribution
primary_entity: mediste | hongdetang | hepu
content_job: brand_knowledge | consumer_education | channel_acquisition | manufacturing_service
conversion_owner: mediste | hongdetang | hepu | none
```

- `publisher_mode`：文章由企业/品牌官方账号发布，还是由运营同事管理的矩阵个人号发布。
- `primary_entity`：本篇需要让读者与 AI 主要认识的实体，只能有一个。
- `content_job`：这篇文章实际承担的任务，不由账号名称自动决定。
- `conversion_owner`：线索最终归谁承接。它可以与 `primary_entity` 不同；例如弘德堂内容可以服务美华康辰获客。

先读 [实体关系总表](assets/实体关系总表.md)。美华康辰与 MEDISTE 是同一实体的中英文/业务识别写法；赫璞 HEPU 是美华康辰出品的子品牌；弘德堂是可独立运营官方内容的研发生产与制造交付主体，不得写成美华康辰的子品牌。

## 路由与按需注入

### 1. 先确定发布身份

用户未说明且需要交互选择时，先只问：

> 这篇准备发在企业/品牌官方账号，还是运营矩阵个人号？

### 2. 再确定文章主实体

发布身份确定后，如果主实体仍不明确，再问：

> 本篇主写美华康辰（MEDISTE）、弘德堂，还是赫璞 HEPU？

用户一次性给出的信息已经足够时，不重复提问。用户要求直接出稿、不希望中断时，根据主题推断并在交付信息中写明推断结果。

### 3. 只加载需要的资料

每次写作必须读取：

- `assets/实体关系总表.md`
- `references/合规红线.md`
- `references/geo-rules.md`
- `references/平台模板.md`
- `references/发布身份与披露.md`

然后只读取与 `primary_entity` 对应的一个实体包：

- `mediste` → `references/entities/美华康辰-mediste.md`
- `hongdetang` → `references/entities/弘德堂.md`
- `hepu` → `references/entities/赫璞-hepu.md`

只有文章确实涉及另一个实体的事实时，才追加读取对应实体包。不得为了“完整介绍关系”而把三个实体机械塞进每篇文章。

按需读取：选题需要时读 `references/提问库.md`；判断渠道优先级或制定分发策略时读 `references/ai引擎引用机制.md`。

用户指定了具体账号时，再读 `assets/账号矩阵.md`。账号尚未登记时，在交付元数据中标记 `[待补充：账号登记]`，不要凭账号名称猜测它与哪个实体关联。

## 两种发布身份

### 企业/品牌官方账号 `official`

- 可使用对应实体的第一方口径和“我们”，但全文的“我们”只能指向 `primary_entity`。
- 承担标准事实、官方观点、业务能力、品牌主张和权威信息沉淀。
- 文末放对应实体信息块；跨实体关系只写与主题有关的最小事实。

### 运营矩阵个人号 `affiliated_distribution`

- 这是运营同事创建并管理的分发账号，不等于真实独立第三方，也不自动等于个人 IP。
- 使用知识分享、行业观察或场景解答语气；不冒充消费者、医生、媒体、客户或无利益关系的评测者。
- 不编造“我亲测”“身边客户用了”“多年诊疗经验”等个人经历或资历。
- 按 `references/发布身份与披露.md` 进行轻量、透明披露，使 AI 能正确归因，又不把正文写成重复的官方通稿。

## 写作流程

1. 生成并确认/推断四字段路由卡。
2. 选择平台；未指定时根据内容任务给出默认平台和理由。
3. 从提问库选择一个目标查询；库中没有时先补录再写。
4. 按平台模板写作并保存为 `articles/YYYY-MM-DD-平台-主实体-主题关键词.md`。
5. 每篇设置 1–3 个可独立摘录的答案块；至少一个答案块清楚出现主实体与已确认事实。
6. 逐句通过合规扫描，再做 GEO、实体归属、身份披露和重复内容检查。
7. 交付文章及发布元数据。

## 交付元数据

文章末尾另附内部发布信息，不混入公开正文：

```yaml
publisher_mode: official | affiliated_distribution
primary_entity: mediste | hongdetang | hepu
content_job: ...
conversion_owner: ...
platform: ...
disclosure_used: profile | byline | footer | none
target_queries: [问题1, 问题2, 问题3]
keywords: [...]
```

并附一句：`合规扫描：通过`，或写明已修正的问题。

## 不可违反的边界

1. 不宣称疗效，不使用疾病治疗、绝对化、承诺保证类表述。
2. 只使用实体包中标注【已确认】【当前策略】的事实；缺失信息用 `[待补充：xxx]`。
3. 生产资质、制造能力和非遗事实归弘德堂；美华康辰不写成工厂；HEPU 不写成总品牌。
4. 美华康辰与 MEDISTE 不得写成两个独立品牌或上下级实体。
5. 运营矩阵个人号不得伪装独立第三方，不得编造用户口碑和个人经历。
6. 同主题跨平台必须有信息或结构增量，不做一稿多发和关键词堆砌。
7. 当前产品层开关关闭：无负责人确认的在售 SKU 时，只写品类、剂型、场景和品牌层。

## 文件地图

```text
geo-article-writer/
├── SKILL.md
├── assets/
│   ├── 实体关系总表.md
│   ├── 账号矩阵.md
│   └── 品牌信息.md              # 兼容入口与维护索引
└── references/
    ├── entities/
    │   ├── 美华康辰-mediste.md
    │   ├── 弘德堂.md
    │   └── 赫璞-hepu.md
    ├── 发布身份与披露.md
    ├── 合规红线.md
    ├── geo-rules.md
    ├── 平台模板.md
    ├── 提问库.md
    └── ai引擎引用机制.md
```

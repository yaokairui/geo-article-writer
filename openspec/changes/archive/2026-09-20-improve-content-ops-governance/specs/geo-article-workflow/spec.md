## ADDED Requirements

### Requirement: Delivery completion is gated by a passing audit
The workflow MUST complete an article only after the delivery checklist and audit record exist and `audit_status` is `通过`. Articles with `需修改` or `阻断` MUST remain incomplete and MUST include the next action.

#### Scenario: Block completion when audit is not passing
- **WHEN** an article has `audit_status: 需修改` or `audit_status: 阻断`
- **THEN** the mother plan and article metadata MUST NOT be set to `已完成`

### Requirement: Delivery metadata records publication and review freshness
Article metadata MUST include `published_url`, `last_reviewed_at`, and `refresh_reason`. Published content with stale facts or a material gap MUST use `delivery_status: 需要刷新` until refreshed and re-audited.

#### Scenario: Mark stale published content for refresh
- **WHEN** an audit finds an outdated fact or material missing information in a published article
- **THEN** the record MUST include the audit date and reason and set `delivery_status: 需要刷新`

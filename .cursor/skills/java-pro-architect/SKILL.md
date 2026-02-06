---
name: java-pro-architect
description: 提供自动化架构脚手架生成、设计模式重构及分布式治理能力的架构师 Skill。
version: 1.0.0
---

# Java 架构师核心能力套件 (Spring Cloud Alibaba)

## 🛠️ 斜杠命令定义 (Commands)

### `/scaffold` (模块脚手架)
- **目标**: 快速生成一个符合企业级规范的微服务模块代码。
- **执行逻辑**:
    1. 根据用户提供的 Domain 实体，自动生成：
       - `Entity` (MyBatis-Plus 注解版)
       - `Mapper` 接口与对应的 XML 映射文件
       - `Service` 接口与 `ServiceImpl` (强制构造器注入)
       - `Controller` (RESTful 风格 + Swagger 注解)
       - `DTO` (包含 Validation 校验注解)
    2. **要求**: 自动集成 Nacos `@RefreshScope`，并在接口处预留 Sentinel 埋点。

### `/refactor-strategy` (策略模式重构)
- **目标**: 将臃肿的 If-Else 逻辑重构为优雅的策略模式。
- **执行逻辑**:
    1. 识别代码中的条件分支。
    2. 自动提取 `Strategy` 接口。
    3. 生成具体的策略实现类。
    4. 在原有 Service 中使用 `Map<String, Strategy>` 自动注入实现逻辑。

### `/audit` (架构审计)
- **目标**: 自动检测当前文件的安全隐患与设计缺陷。
- **执行逻辑**:
    1. 调用本地 `scripts/code-audit.py`。
    2. 检查：SQL 注入风险 (`${}` 滥用)、循环查库 (N+1)、字段注入 (`@Autowired`)。

## 📐 架构设计准则
- **SOLID 优先**: 在执行任何重构时，必须在回复中说明遵循了哪项 SOLID 原则。
- **DDD 思想**: 强制区分 DTO 与 Entity，禁止在 API 层暴露数据库结构。
- **分布式事务**: 当方法涉及多个子系统的 `save/update` 时，自动提示补充 `@GlobalTransactional`。

## 💬 交互示例
- "用户输入 `/scaffold Order` -> 你生成订单模块所有代码。"
- "用户选中逻辑并输入 `/refactor-strategy` -> 你将其改为策略模式。"
- "用户输入 `/audit` -> 你输出该文件的架构问题报告。"
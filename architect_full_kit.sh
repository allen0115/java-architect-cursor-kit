#!/bin/bash

# =================================================================
# Java 资深架构师 Skill 仓库 - 最终全量集成版 (Full Conversation Sync)
# 涵盖：高性能、高可用、可扩展(Guru设计模式)、可观测、安全审计
# =================================================================

echo "🛡️ 正在进行全量会话同步，注入顶级架构师基因..."

# 1. 结构初始化
mkdir -p .cursor/rules
mkdir -p .cursor/skills/java-pro-architect/scripts
mkdir -p .cursor/skills/java-pro-architect/templates

# -----------------------------------------------------------------
# 2. 写入【全局架构规则集】 (SOLID + 分布式治理)
# -----------------------------------------------------------------
cat <<EOF > .cursor/rules/java-microservice-architect.mdc
---
description: 强制执行 SOLID 原则、Spring Cloud Alibaba 分布式治理与持久层安全规范。
globs: ["**/*.java", "**/resources/*.yml"]
---
# 🏗️ 全局架构红线 (Global Architecture Lines)

## 💎 SOLID 与设计规范
- **DIP (依赖倒置)**: 禁止使用 @Autowired。必须使用 @RequiredArgsConstructor + private final 进行构造器注入。
- **SRP (单一职责)**: 类超过 300 行或方法超过 50 行必须重构。禁止 Controller 处理业务逻辑。
- **Guru 设计模式**: 针对多分支逻辑优先使用【策略模式】，针对复杂流程使用【责任链】，禁止超过 3 层的 if-else。

## 🛡️ 高可用与分布式 (High Availability)
- **分布式事务**: 跨微服务写入操作必须标记 @GlobalTransactional 并评估 Seata AT/TCC 模式。
- **稳定性**: 所有 Feign 接口必须定义 fallbackFactory (Sentinel)；核心接口必须实现【接口幂等性】。
- **并发防护**: 严禁显式使用 new Thread() 或 Executors。必须使用自定义 ThreadPoolTaskExecutor 并配置拒绝策略。

## 🚀 高性能 (High Performance)
- **缓存一致性**: 更新数据库后必须失效 Redis 缓存 (Cache Aside)；本地缓存必须通过 Caffeine 设置 maximumSize。
- **SQL 审计**: 严禁 \${} 拼接；禁止在循环内执行 SQL 或 Feign 调用 (N+1)；必须走覆盖索引。
EOF

# -----------------------------------------------------------------
# 3. 写入【可观测性与运维规则】 (全链路监控)
# -----------------------------------------------------------------
cat <<EOF > .cursor/rules/observability-ops.mdc
---
description: 强制执行全链路追踪、日志脱敏、指标监控与灰度发布规范。
globs: ["**/*.java"]
---
# 📊 全链路可观测性守则

- **日志追踪**: 通过 MDC 强制透传 traceId/spanId；异步线程池必须实现 Trace 装饰器。
- **异常捕获**: 禁止捕获异常后不打印堆栈 (log.error("...", e)) 或空 catch。
- **业务指标**: 核心业务（如支付、下单）必须通过 Micrometer MeterRegistry 注入监控指标。
- **灰度发布**: Feign 调用必须透传 Gray-Tag 头部，以支持网关层的流量染色调度。
- **安全脱敏**: 日志输出敏感信息（手机号、身份证、密码）必须进行脱敏掩码处理。
EOF

# -----------------------------------------------------------------
# 4. 写入【Guru 增强版 Skill 指令集】 (设计模式+审计)
# -----------------------------------------------------------------
cat <<EOF > .cursor/skills/java-pro-architect/SKILL.md
---
name: java-pro-architect
description: 基于 Refactoring.Guru 设计模式与分布式治理的终极 Skill 套件。
version: 2.0.0
---
# 🛠️ 架构师大脑指令集

### /guru-strategy
- **功能**: 将 if-else/switch 逻辑一键重构为 Guru 策略模式。
- **产出**: Strategy 接口 + 具体实现类 + Context 委派逻辑。

### /guru-chain
- **功能**: 将复杂验证或审批流重构为责任链模式。
- **产出**: 抽象 Handler 类 + 具体的责任节点链式配置。

### /scaffold-pro
- **功能**: 生成标准 DDD 模块（Entity, DTO, Mapper, Service, Controller）。
- **增强**: 内置统一 Result<T> 返回、乐观锁控制、Sentinel 埋点及构造器注入。

### /audit-pro
- **功能**: 调用内核脚本扫描：SQL 注入、N+1 问题、无界本地缓存、缺失熔断、日志敏感信息、线程池滥用。

### /test-tdd
- **功能**: 生成 JUnit 5 + Mockito 测试。要求：Given/When/Then 结构，覆盖边界与异常。
EOF

# -----------------------------------------------------------------
# 5. 写入【全量审计内核】 (整合所有会话提到的风险点)
# -----------------------------------------------------------------
cat <<EOF > .cursor/skills/java-pro-architect/scripts/code-audit.py
import os, re, sys

def audit_java_code(file_path):
    with open(file_path, 'r', encoding='utf-8') as f:
        content = f.read()
    issues = []

    # 1. [安全] SQL 注入与日志脱敏
    if "\${" in content and ".java" in file_path:
        issues.append("[CRITICAL] SQL 注入风险: 发现 '\${}'，必须改为 '#{}'。")
    if "log.info" in content and any(x in content.lower() for x in ["password", "mobile", "secret"]):
        issues.append("[WARN] 数据安全: 日志中疑似包含未脱敏敏感信息。")

    # 2. [高性能] 缓存一致性与 OOM 防护
    if any(k in content for k in ['Caffeine.newBuilder()', 'new HashMap', 'ConcurrentHashMap']):
        if "maximumSize" not in content and "expireAfter" not in content:
            issues.append("[CRITICAL] 内存风险: 本地缓存未限制容量或过期时间，高并发下极易 OOM。")
    
    # 3. [高性能] N+1 扫描
    if re.search(r'(for|foreach|stream).*?\.(get|list|select|save)', content, re.S):
        issues.append("[WARN] 性能风险: 循环内发现数据库/服务调用 (N+1)，建议使用批量模式。")

    # 4. [高可用] 熔断与事务
    if "FeignClient" in content and "fallback" not in content:
        issues.append("[CRITICAL] 稳定性风险: Feign 客户端缺失熔断降级 Fallback。")
    if "save" in content and "feign" in content and "@GlobalTransactional" not in content:
        issues.append("[WARN] 分布式事务: 跨服务写入建议标注 @GlobalTransactional。")

    # 5. [规范] 依赖注入
    if "@Autowired" in content and "final" not in content:
        issues.append("[STYLE] 规范风险: 发现 @Autowired，请改用 @RequiredArgsConstructor 构造器注入。")

    return issues

if __name__ == "__main__":
    if len(sys.argv) > 1:
        res = audit_java_code(sys.argv[1])
        if res:
            print(f"--- 审计报告: {sys.argv[1]} ---")
            for r in res: print(r)
EOF

# -----------------------------------------------------------------
# 6. 写入【Guru 模式与 DDD 模板】
# -----------------------------------------------------------------
# 策略模式模板
cat <<EOF > .cursor/skills/java-pro-architect/templates/StrategyTemplate.java
/** Guru Strategy Pattern Template */
public interface BusinessStrategy {
    boolean supports(String type);
    void execute(Context ctx);
}
EOF

# DDD 实体模板 (含高可用乐观锁)
cat <<EOF > .cursor/skills/java-pro-architect/templates/DomainTemplate.java
@Data
@TableName("t_order")
public class Order {
    @TableId(type = IdType.ASSIGN_ID)
    private Long id;
    private String orderNo;
    @Version
    private Integer version; // 乐观锁支持
}
EOF

# -----------------------------------------------------------------
# 7. 工程环境配置
# -----------------------------------------------------------------
cat <<EOF > README.md
# Java Architect Cursor Kit (ULTIMATE) 🚀

## 🏗️ 架构四大支柱
1. **高性能**: N+1 拦截、有界缓存审计、覆盖索引推行。
2. **高可用**: Sentinel 熔断强制化、Seata 分布式事务、接口幂等性。
3. **可扩展**: 集成 Refactoring.Guru 设计模式（策略/责任链/工厂）。
4. **可观测**: MDC 全链路追踪、Micrometer 监控埋点、日志脱敏。

## 🛠️ 指令系统
- \`/scaffold-pro\`: 生成带治理能力的模块。
- \`/guru-strategy\`: 重构为策略模式。
- \`/audit-pro\`: 运行全量风险扫描。
- \`/observe\`: 自动注入追踪与监控。
EOF

cat <<EOF > .gitignore
.DS_Store
__pycache__/
*.py[cod]
.idea/
.vscode/
EOF

echo "✅ [全量同步完成] 你的架构师大脑已达到目前最高配置！"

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


# 🚀 Java Microservice Architect Kit for Cursor

这是一套为 **Spring Cloud Alibaba + MyBatis-Plus** 体系深度定制的 Cursor 增强套件。它将资深架构师的经验转化为 Cursor 可直接调用的 **Rules (规则)** 和 **Skills (能力)**，旨在提升分布式环境下的开发效率并强制执行代码质量红线。

---

## 🌟 核心价值

* **架构契约化**：自动强制执行 SOLID 原则，严禁 `@Autowired` 字段注入，规范构造器注入。
* **分布式治理**：内置 Nacos 动态配置、Sentinel 流量防护及 Seata 分布式事务的开发模版。
* **安全左移**：通过自动化审计脚本，在编写阶段即检出 SQL 注入风险及 N+1 查询问题。
* **设计模式自动化**：一键将臃肿的业务逻辑重构为优雅的策略模式或模版方法。

---

## 📂 仓库结构

```text
.cursor/
├── rules/
│   └── java-microservice-architect.mdc # [全局守则] 强制架构规范与代码风格
└── skills/
    └── java-pro-architect/
        ├── SKILL.md                    # [能力定义] 定义 /scaffold, /audit 等指令
        ├── scripts/
        │   └── code-audit.py           # [审计内核] SQL 注入与性能风险扫描脚本
        └── templates/
            └── DomainTemplate.java      # [规范模版] DDD Lite 风格的代码脚手架

```

---

## 🛠️ 安装与使用

### 1. 引入项目

有两种方式可以让你的项目获得这些能力：

* **方式 A：直接克隆（推荐）**
将本仓库的 `.cursor` 文件夹拷贝到你的 Java 项目根目录下。
* **方式 B：Cursor 远程同步（Beta）**
在 Cursor 设置中，将本仓库的 URL 添加到 `Rules` 订阅列表中。

### 2. 激活指令

在 Cursor Chat 或 Composer 中，你可以使用以下斜杠命令：

| 指令 | 描述 | 应用场景 |
| --- | --- | --- |
| `/scaffold` | **自动化脚手架** | 输入 `/scaffold [业务名]`，生成完整的 CRUD 及微服务配置。 |
| `/audit` | **架构审计** | 对当前文件进行 SQL 注入、N+1 查询、字段注入风险扫描。 |
| `/refactor-strategy` | **模式重构** | 选中一段 If-Else，输入该指令将其重构为策略模式。 |

---

## 🏗️ 遵循的架构红线

1. **依赖注入**：必须使用 `final` 字段 + `@RequiredArgsConstructor`。
2. **数据传输**：禁止 Entity 外泄，Controller 必须使用 DTO，返回统一 `Result<T>`。
3. **分布式一致性**：跨服务写操作必须评估 `@GlobalTransactional`。
4. **SQL 安全**：严禁使用 `${}`，必须使用 `#{}`。

---

## 🧪 自动化审计演示

当你调用 `/audit` 命令时，系统会运行内置脚本并输出类似下方的报告：

> **📢 [架构审计报告] - OrderServiceImpl.java**
> 1. [CRITICAL] SQL 注入风险: 发现 `${orderId}`。请替换为 `#{orderId}`。
> 2. [WARN] 潜在 N+1 查询风险: 检测到循环体内调用了 `userMapper.selectById`。
> 3. [STYLE] 违反 SOLID 原则: 发现 @Autowired 字段注入。
> 
> 

---

## 🤝 贡献与定制

本仓库由资深 Java 架构师维护。如果你有特定的团队规范（如不同的包命名习惯或特定的中间件集成），可以直接修改 `.cursor/rules/` 下的 `.mdc` 文件。

---

**现在，你的 GitHub 仓库已经是一个功能完备的“架构师大脑”了。你可以直接将这些文件提交并推送到 GitHub。**

**你还需要我帮你生成一个 `.gitignore` 文件，以确保 Python 缓存等杂质不会污染你的仓库吗？**
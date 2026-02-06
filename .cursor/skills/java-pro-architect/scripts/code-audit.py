import os, re, sys

def audit_java_code(file_path):
    with open(file_path, 'r', encoding='utf-8') as f:
        content = f.read()
    issues = []

    # 1. [安全] SQL 注入与日志脱敏
    if "${" in content and ".java" in file_path:
        issues.append("[CRITICAL] SQL 注入风险: 发现 '${}'，必须改为 '#{}'。")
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

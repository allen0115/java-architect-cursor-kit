import os
import re
import sys

def audit_java_code(file_path):
    with open(file_path, 'r', encoding='utf-8') as f:
        content = f.read()
    
    issues = []
    file_name = os.path.basename(file_path)

    # 1. 扫描 MyBatis $ 符号滥用 (SQL 注入风险)
    # 特别是在 XML 文件或 Java 注解 SQL 中
    if "${" in content:
        # 排除合法使用，如配置文件引用
        if not file_name.endswith(('.yml', '.properties')):
            matches = re.findall(r'\${(.*?)}', content)
            for m in matches:
                issues.append(f"[CRITICAL] SQL 注入风险: 发现 '${{{m}}}'。MyBatis 必须使用 '#{{}}' 进行参数绑定。")

    # 2. 扫描 N+1 查询风险 (循环中的数据库或 Feign 调用)
    # 逻辑：在 for/while/stream 语句块中出现了 Mapper 或 Service 调用
    loop_pattern = r'(for|while|foreach|stream|forEach)\s*\(.*?\)\s*\{'
    db_call_pattern = r'\.(get|find|select|query|call|list|save|update)(ById|List|One|Page)?\('
    
    if re.search(loop_pattern, content) and re.search(db_call_pattern, content):
        issues.append("[WARN] 潜在 N+1 查询风险: 检测到循环体内调用了持久层或服务层方法。请考虑使用批量查询优化。")

    # 3. 扫描违反 DIP 原则 (字段注入检出)
    if "@Autowired" in content and "final" not in content:
        issues.append("[STYLE] 违反 SOLID 原则: 发现 @Autowired 字段注入。请改为使用 @RequiredArgsConstructor + private final 构造器注入。")

    # 4. 扫描硬编码配置
    if "http://" in content or "https://" in content:
        if not file_name.endswith(('.yml', '.properties', '.py')):
            issues.append("[STYLE] 发现硬编码 URL: 建议将地址提取至 Nacos 配置文件中，通过 @Value 或 @ConfigurationProperties 读取。")

    return issues

def main():
    if len(sys.argv) < 2:
        print("Usage: python code-audit.py <file_path>")
        return

    target_file = sys.argv[1]
    if not os.path.exists(target_file):
        print(f"Error: File {target_file} not found.")
        return

    results = audit_java_code(target_file)
    
    if results:
        print(f"\n📢 [架构审计报告] - {target_file}")
        print("-" * 50)
        for i, issue in enumerate(results, 1):
            print(f"{i}. {issue}")
        print("-" * 50)
        print("💡 建议: 请让 Cursor 助手根据上述报告进行重构。")
    else:
        print(f"✅ {target_file} 通过架构师审计，未发现明显违规。")

if __name__ == "__main__":
    main()
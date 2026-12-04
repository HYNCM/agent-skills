# 专业词表、深水区检查清单与实证验收标准

本参考文档供 `vertical-agent-mastery-coach` 技能在执行第 3、4、6 步时按需加载。

## 一、Agent 工程 10 大一线核心专业词

1. **Agent Loop（执行闭环）**：模型循环执行“规划 → 调用工具 → 观察反馈 → 自我修正”的底层控制流。
2. **Tool Schema & Function Calling（工具契约）**：用严格的类型定义与边界约束，将外部 API、数据库或终端能力暴露给模型。
3. **Context Engineering（上下文工程）**：动态编排、裁剪与注入系统指令、历史状态和工具输出，防止上下文腐化（Context Rot）。
4. **MCP（Model Context Protocol）**：统一连接 Agent 与外部数据源、工具生态的标准化协议。
5. **Memory Architecture（分层记忆架构）**：区分工作记忆、情景记忆与语义记忆的读写、检索与衰减策略。
6. **Workflow vs. Autonomous Routing（编排与路由边界）**：划清确定性状态机与模型自主决策边界，控制 Multi-Agent 协作流。
7. **Harness Engineering（运行时脚手架工程）**：超时熔断、失败重试、状态快照恢复与人机协同审批（HITL）机制。
8. **Agentic Evals（自动化评测体系）**：用 Golden Dataset、轨迹评分与 Pass@k 等量化指标替代肉眼主观测试。
9. **Observability & Tracing（可观测性与链路追踪）**：记录每一步推理、Tool 入参/出参、延迟与 Token 消耗的完整 Trace。
10. **Guardrails & Sandboxing（安全护栏与沙箱隔离）**：防范 Prompt Injection、约束高危写操作并隔离代码执行环境。

## 二、私有化垂直 Agent 5 大深水区检查项

1. **开源模型 Tool Calling 稳定性**：私有化 7B–70B 开源模型（vLLM / Ollama / SGLang）多步调用易出现 JSON 畸形或死循环，必须验证 Structured Outputs / Constrained Decoding 与最大步数熔断。
2. **确定性 Workflow 与自主边界**：政企与电网场景严禁模型无审批执行写/控操作，必须使用确定性状态机 + HITL 审批门禁。
3. **空间与三维上下文压缩**：严禁将原始 GeoJSON 或大体积设备属性表直接塞入上下文，应采用空间预过滤（PostGIS）+ 实体句柄 ID + 视口状态摘要。
4. **先手写最小骨架再拆重型框架**：先用原生代码手写最小 Agent Loop 与标准 MCP Server，再拆解开源框架，避免被过度抽象遮蔽本质。
5. **从首日埋入 Tracing 与回归评测**：本地部署可私有化观测平台（如 Langfuse / Arize Phoenix），每次改 Prompt 或换开源模型都必须重跑评测集。

## 三、阶段实证验收门禁清单

每个垂直切片结项前，逐项核验：

| 验收维度 | 必须提供的客观证据 | 不合格示例（驳回） |
| :--- | :--- | :--- |
| **私有化运行** | 本地命令 + 断网/内网推理日志 + 关键代码 Diff | “我在本地大概跑通了” |
| **链路可观测** | 单次完整 Trace（含工具入参/出参、耗时、Token、错误重试） | 只贴了一张最终对话截图 |
| **垂直联动** | 结构化工具调用触发 PostGIS 查询 / 三维 WebGIS 状态变更的实录 | 仅用纯文本描述分析结论 |
| **量化评测** | 至少 20–30 条 Golden Dataset 跑分（Pass@k、Schema 合法率、越权拦截率、失败归因） | “我测了几个问题感觉挺准” |

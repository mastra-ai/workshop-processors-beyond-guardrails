# Guardrails and Beyond: Control the Agent Loop with Mastra Processors

Workshop materials for the Mastra Processors deep dive.

## Quick Start

```bash
# Install dependencies for all examples
cd examples/00-guardrails && pnpm install && cd ../..
cd examples/01-beyond-guardrails && pnpm install && cd ../..
cd examples/02-enterprise-pipeline && pnpm install && cd ../..

# Start all servers
./start-all.sh

# Open slides
open slides/01-intro.html
```

## Workshop Arc

### Slides

| Slide | Topic |
|-------|-------|
| 01 | Intro |
| 02 | The Problem — agent is a black box |
| 03 | Everything Is a Processor |
| 04 | The 5 Process Functions |
| 05 | The Processors UI (live Studio embed) |
| 06 | Building Processors (3 tabbed examples) |
| 06b | Performance — not every check needs an LLM |
| 07 | Built-in Processors |
| 08 | Wrap-up & Takeaways |

### Examples

**00 — Guardrails** (`localhost:4111`)
- Topic Guard: `processInput` with typed abort metadata
- PII Guard: regex-only, no LLM
- Compliance Pipeline: parallel `ProcessorWorkflow` with `ModerationProcessor`
- Models: `openrouter/openai/gpt-oss-safeguard-20b` (classification), `openai/gpt-5.2` (agent)

**01 — Beyond Guardrails** (`localhost:4112`)
- Model Router: `processInputStep` — swap model per step
- Tool Dependency Enforcer: `processInputStep` — enforce tool call ordering
- Task Drift Monitor: `processOutputStep` — periodic quality checks with retry
- Cost Tracker: `processOutputStream` — real-time monitoring with `writer.custom()`
- Response Enricher: `processOutputResult` — final post-processing

**02 — Enterprise Pipeline** (`localhost:4113`)
- Input Pipeline: `.then(regex).parallel([topicGuard, moderation])` — layered defense
- Output Pipeline: `.branch()` — conditional drift checks every 5th step
- Wrap-Up Enforcer: `processInputStep` — inject wrap-up at step limit
- Order Confirmation + Escalation Detector: `processOutputResult` as onFinish hooks
- Full agent config with `maxSteps`, `maxProcessorRetries`, all pipelines

## Key Teaching Points

1. **`Processor<TId, TMetadata>`** — typed abort metadata
2. **Not every guard needs an LLM** — regex PII guard = zero latency
3. **Each phase has a distinct purpose** — not everything is a guardrail
4. **`.parallel()`, `.branch()`, `.then()`** — workflow composition patterns
5. **Performance hierarchy**: regex → safeguard model → parallel LLM → full model
6. **`processOutputResult`** as an onFinish hook for business logic side effects
7. **Shared constants** between agent config and processors

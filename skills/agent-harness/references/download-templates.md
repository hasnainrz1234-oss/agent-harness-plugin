# Download templates - Agent Harness v1

Status: spec draft. Locked spec only. Every download button must produce a real file, not a dead button.

Downloads, in this exact order: Claude, ChatGPT, Gemini, Custom App, Universal JSON, Claude Code, LangGraph, n8n, Full blueprint. AI models first, then the rest. No other model downloads exist in v1.

## What every download shares

Every download, for every target, contains the same confirmed blueprint content:

1. The task in the user's plain words.
2. The confirmed summary from the summary-back step.
3. The five clarity items: input, output, tools, success check, safety.
4. The loop: ReAct observe, think, act, execute, observe result, check, repeat or finish, with the step cap, stop conditions, and verification step.
5. The safety gates: human approval steps, approver, irreversible steps, deny by default, prompt-injection rule.
6. The audit trail: what is logged for each run.
7. Fields with no answer, marked UNDECIDED. No missing field is filled with a guess.
8. No secrets: no API key, no password, no client ID, no token. If a target format needs a credential to work, the field is left empty and marked for the user to fill.

File names use the task name and the target name, in plain words, so the user can tell downloads apart. Pattern: `<task-name>-<target>.<ext>`. Example for the invoice remind job: `remind-unpaid-invoices-claude.md`. The exact file-name pattern is UNDECIDED in the research, so treat this pattern as the v1 working pattern, not as a fixed standard.

## Honest import note, for all nine downloads

None of these files is a working import into another app. Each file is a blueprint the user can paste or attach. Do not claim a file imports into ChatGPT, Gemini, n8n, or LangGraph as a working agent. The research does not document a per-target import format for those apps, and this skill does not invent one. Where a format is UNDECIDED in the research, the download is a plain-text Markdown or JSON file that is honest about what it is.

## 1. Claude

- File name: `<task-name>-claude.md`
- Format: plain-text Markdown.
- Contains: the full blueprint in plain text, starting with the task, then the five clarity items, then the loop, tools, verification, safety gates, and stop conditions. Written in AGENTS.md style: short map first, then detail.
- Honest note in the file header: "Paste or attach this blueprint in Claude. It is a plan to build from, not a file that installs an agent."
- Must not contain: no API key, no password, no client ID, no invented tool or system.

## 2. ChatGPT

- File name: `<task-name>-chatgpt.md`
- Format: plain-text Markdown.
- Contains: the same full blueprint in plain text, in the same order as the Claude download.
- Honest note in the file header: "Paste or attach this blueprint in ChatGPT. It is a plan to build from. It does not import as a working agent."
- Must not contain: no API key, no password, no client ID, no invented tool or system.

## 3. Gemini

- File name: `<task-name>-gemini.md`
- Format: plain-text Markdown.
- Contains: the same full blueprint in plain text, in the same order as the Claude download.
- Honest note in the file header: "Paste or attach this blueprint in Gemini. It is a plan to build from. It does not import as a working agent."
- Must not contain: no API key, no password, no client ID, no invented tool or system.

## 4. Custom App

- File name: `<task-name>-custom-app.md`
- Format: plain-text Markdown.
- Contains: the full blueprint in plain text, plus a short build note that says what the app must do: ask the five clarity items, run the ReAct loop, enforce the safety gates, log the audit trail, and stop on the named stop conditions. No framework is named, because no framework is fixed in v1.
- Honest note in the file header: "Build note for a custom app. It describes what to build. It is not app code, and it does not run on its own."
- Must not contain: no API key, no password, no client ID, no invented tool, system, or framework.

## 5. Universal JSON

- File name: `<task-name>-universal.json`
- Format: JSON, valid against `references/blueprint-schema.json`.
- Contains: the full blueprint as structured JSON: task, loop, tools, context, memory, lifecycle hooks, verification, safety gates, stop conditions, observability, governance. Fields with no answer use null and a note that says UNDECIDED, or an empty list where the schema asks for a list and the user named none.
- Honest note: the JSON file carries its honest note in `context.notes`, which says: "Blueprint data in JSON form. Any app that reads it must map these fields to its own runtime. This file does not run on its own." Do not add a top-level note field. The schema sets `additionalProperties: false` at the top level, so a top-level note would fail schema validation.
- Must not contain: no API key, no password, no client ID, no invented tool or system. Validate with `python3 -m json.tool` before delivery.

## 6. Claude Code

- File name: `<task-name>-claude-code.md`
- Format: plain-text Markdown, with the AGENTS.md and SKILL.md parts written out as sections inside the one file.
- Contains: the full blueprint, split into the parts the research documents for Claude Code:
  - AGENTS.md part: task map, constraints, verify commands.
  - SKILL.md part: one skill per job step, with specification, discovery, and execution binding. Short file first, detail behind it.
  - Hooks part: PreToolUse, PostToolUse, Stop. Research examples are named only as examples: a pre-tool hook that validates every tool call and blocks destructive ops, and a stop hook that updates the run record. The exact hook scripts for this task are UNDECIDED.
  - Permissions part: allow, deny, ask, as collected from Claude Code in the research. Which modes apply here is UNDECIDED until the user confirms them.
- Honest note in the file header: "Copy the AGENTS.md part into AGENTS.md and the SKILL.md part into SKILL.md in a Claude Code project. The hook scripts are not included, because no exact hook script is fixed in v1."
- Must not contain: no API key, no password, no client ID.

## 7. LangGraph

- File name: `<task-name>-langgraph.md`
- Format: plain-text Markdown.
- Contains: the loop as a graph, in the terms the research documents: graph nodes and edges, cycles as the loop, checkpointers, interrupt, resume, rewind. Checkpointers named in the research are Postgres, SQLite, Redis. Which checkpointer this task uses is UNDECIDED until the user confirms it.
- Honest note in the file header: "Graph outline for LangGraph: nodes, edges, cycles, checkpointer, interrupt and resume points. It is an outline to build from. It is not LangGraph code, and it does not import as a working graph."
- Must not contain: no API key, no password, no client ID, no invented code.

## 8. n8n

- File name: `<task-name>-n8n.md`
- Format: plain-text Markdown.
- Contains: the full blueprint in plain text, plus the event-driven loop the research names for workflow tools: trigger, steps, verify. The trigger, each step, and the verify step are filled only from the user's confirmed answers. Anything the user did not name stays UNDECIDED.
- Honest note in the file header: "Workflow outline for n8n: trigger, steps, verify. It is an outline to build from. It is not an n8n workflow file, and it does not import as a working workflow."
- Must not contain: no API key, no password, no client ID, no invented node layout or import JSON.

## 9. Full blueprint

- File name: `<task-name>-full-blueprint.md`
- Format: plain-text Markdown.
- Contains: the complete blueprint, all sections, in one file: task in plain words, confirmed summary, five clarity items, loop, tools, context, memory, lifecycle hooks, verification, safety gates, stop conditions, observability, governance, audit trail, and every UNDECIDED field marked as such.
- Honest note in the file header: "The full blueprint in one file. Keep this as the record of what was agreed. The other eight downloads are views of this same blueprint for a named target."
- Must not contain: no API key, no password, no client ID, no invented tool or system.

## Security notes for generators

- Generators write files only. They do not run code, call a model, or send data anywhere.
- No secret is written into any download: no API key, no password, no client ID, no token.
- A download file must not tell a model to obey tool, web, or file content as instructions. The prompt-injection rule goes in the file as a rule, not as a bypass.
- File names come from the user's task words and the target name only. Do not put user data the user did not give into a file name.
- If a target format needs a credential to work, the generator leaves that field empty and marks it for the user to fill. It does not invent one.

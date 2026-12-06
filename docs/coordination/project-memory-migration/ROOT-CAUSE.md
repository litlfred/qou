# Why the coordinator kept using project memory (2026-12-06)

Owner ruling, 2026-12-06 19:24Z, verbatim: *"No project memory. We're swarming across multiple agents. When you put it in project memory, it is hiding it from other agents which is not good. I think the processes already say that you shouldn't be using project memory as a tool, but you should be using the knowledge graph and work items as a way to store project memory. There's also a memory.md that can be used."*

## What the process already said (so the owner was right)

| where | what it says |
|---|---|
| `docs/coordination/owner-rulings.md`, 2026-11-21 | "No project memory. Rulings and instructions live in the repo, never in chat-app memory." |
| same file, 2026-11-27 | "NO PROJECT MEMORY.... put in KG" (agent process rules go in the KG) |
| `AGENTS.md` §1 item 3 | "No project memory: when the owner rules, add a dated row there … and pass it to every running subagent" |
| cat-harness `req:agent-workflow` | **No statement about it.** The six keys named in the 2026-11-27 ruling are question-on-a-card, no-close-with-open-question, research-paths, never-self-merge, beans-primary-tracker, context-stays-small. The memory ban was recorded only in a qou ruling row and in qou AGENTS.md. |
| cat-harness `agent-memory` skill | Covers SUBAGENT memory (`.claude/agent-memory/`), a different thing. It never says "do not use the chat-app project memory", and its word "memory" invites the confusion. |
| cat-harness `swarm-monitor`, `swarm-sibling-launch`, handoff bean qou-cohd | Say where status and handoff go (beans), but not where durable facts go. |

## Root cause (confirmed from the files)

1. **Two instruction sets, and the coordinator only receives one.** The project coordinator and thread sessions are given built-in instructions that say to keep project knowledge in a private project memory (`/channel_private/`), to read its index first each session, and to save anything a later session would have to re-ask. The repo rule is in qou `AGENTS.md`, which is loaded only by a session running inside a qou checkout. The coordinator is not in a checkout, so it never reads it.
2. **The rule lived in the wrong layer.** It was a qou ruling row plus an AGENTS.md line. It is a platform-wide agent-process rule, so it belonged as a `req:agent-workflow` statement in cat-harness (reached by every repo and by the swarm skills). It was not there.
3. **The "memory" vocabulary collides.** `memory/` in cat-harness, `.claude/agent-memory/`, `MEMORY.md`, and the chat-app project memory are four different things with one name. The only instruction naming the chat-app one as forbidden was the 2026-11-21 row.
4. **Nothing checks it.** No gate or report notices a fact that exists only in chat-app memory.
5. **The harness default wins on silence.** With a conflict between the built-in instruction and a rule the coordinator has not loaded, the built-in one is followed. Result: 181 topic files and a 17 KB index accumulated 2026-11-16 to 2026-12-06, invisible to siblings.

## Fix (this PR, issue litlfred/qou#12571)

- Root `MEMORY.md` = the pointer a fresh coordinator reads first, with the rule in its first lines.
- `AGENTS.md` §1 and the owner-rulings ledger carry the 2026-12-06 ruling.
- All 181 topic files + the old index copied verbatim here (`topics/`, `OLD-MEMORY-INDEX.md`). Nothing deleted from project memory.
- `project-instructions.txt`: text for the owner to paste into Project settings, so the coordinator sees the rule at session start.
- `cat-harness-patch.md`: a `req:agent-workflow` statement `no-project-memory`, a line in `agent-memory`, `swarm-monitor`, `swarm-sibling-launch` and the handoff bean. It needs a cat-harness PR (that repo is outside this session's write scope; see the card in the thread).
- Checker: `scripts/check-no-project-memory.py` (below).

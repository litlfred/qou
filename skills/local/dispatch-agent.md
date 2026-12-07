---
name: dispatch-agent
description: Dispatch one or more background sub-agents against parallel research/build fronts with a STANDARDIZED live progress contract, and monitor them on a 2-minute heartbeat. Every dispatched agent emits consistent DID/DOING/NEXT/BLOCKERS blocks with real log output (not static "still running"); the parent extracts the latest block from each agent every ~120 s and posts one consolidated synthesis table. Use when the user says "dispatch agents", "fan out", "run these in parallel with monitoring", "give me status every 2 minutes", or when you are about to launch ≥ 2 background Agents on independent work.
roles: [collaborator]
user_invocable: true
allowed-tools: Read, Grep, Glob, Bash, Edit, Write, Agent, SendMessage, ScheduleWakeup, ToolSearch, AskUserQuestion
input: https://litlfred.github.io/folio-assistant/cat-harness/skills/shared/target.schema.json
output: https://litlfred.github.io/folio-assistant/cat-harness/skills/shared/change-set.schema.json
---

# /dispatch-agent — parallel dispatch with a live 2-minute status heartbeat

> **Platform rules win (owner, 2026-11-27).** Where this local skill differs from the cat-harness KG rules (`req:agent-workflow`, `req:content-lifecycle`) or from [`dispatch-agent`](https://github.com/litlfred/cat-harness/blob/main/sdlc/skills/sdlc-core/dispatch-agent.md), [`swarm-management`](https://github.com/litlfred/cat-harness/blob/main/sdlc/skills/sdlc-core/swarm-management.md) and [`research-manager`](https://github.com/litlfred/cat-harness/blob/main/sdlc/skills/sdlc-core/research-manager.md), those win. In short: questions only on cards; beans are the tracker; threads never self-merge and send the PR number and full head SHA to the merge manager; the KG JSON-LD check is the only red pre-merge gate and all other QA runs after the merge; merges run under time-boxed grants, with the owner's card outside one; no repository secrets; one shared non-constructive axiom; no unverified external report as a source. Stalled children are prodded; children paused on a usage limit are reported, not prodded.

The expensive failure mode of multi-agent dispatch is **going dark**: you
launch N background agents, then can't say what any of them is doing until
it completes 20 minutes later. This skill fixes that with two halves that
MUST be used together:

1. **Agent-side progress contract** — every dispatched agent emits a
   consistent, machine-greppable progress block on a fixed cadence, with
   *live* evidence (log tails, exit codes, counts), never a static
   "still working on it".
2. **Parent-side 2-minute heartbeat** — the parent extracts the latest
   block from each running agent every ~120 s and posts ONE consolidated
   synthesis table to the user, so monitoring is passive and effortless.

Both halves are load-bearing. An agent that doesn't follow the contract
can't be synthesized; a parent that doesn't run the heartbeat leaves the
user blind. Do not dispatch without both.

---

## 0a. Interactive child session vs background agent — choose FIRST (owner directive 2026-11-25, STRICT)

Owner, verbatim: *"If you are swarming a process around research that might require interaction with the author or owner then that should be a proper child sibling that is interactive not a spawning process that you can't engage in. ... This should be a general practice unless it's known that the swarm activities very mechanical and does not need any human attraction."*

A background `Agent` (this skill's default) cannot be steered: the owner cannot see it, talk to it, or answer its questions. So before dispatching, classify each front:

| front | how to launch |
|---|---|
| **Research / derivation / open question** — a route choice, a modelling or convention choice, a definition the corpus leaves open, anything whose next step may need the owner | **Interactive child session**: `mcp__claude-code-remote__create_session` (with `source_url` of the repo and a self-contained prompt). It appears in the owner's session list; the owner can read and steer it, and it asks the owner directly (`AskUserQuestion`, chat-mirrored). Tell it to send progress to the parent with `send_message`. |
| **Mechanical** — a known procedure with one right answer: re-run a producer, attribute a measured change, refresh witnesses, apply a ruled fix, a lint/audit drain | Background `Agent` is fine. Any owner decision it surfaces is framed in its report and relayed by the parent. |
| **Unsure** | Treat as research → interactive child session. |

Rules for an interactive research child:
- Its prompt must say it is interactive, must ask the owner at forks rather than guess, and must post its pre-registered plan to the owner before computing.
- It inherits every repository discipline (anti-fit, NO-FLOAT64, Strict Lean, no `lake build`, fences); put the essentials in the prompt, because it starts with no context.
- The parent records the child's session id on the bean and in its progress report, so the owner can find it.
- If a background agent turns out to need owner input, stop it, check its worktree for unpushed work, and relaunch the front as an interactive child session with that context.

## 0b. Handoff envelope — open every prompt and message with it (owner directive 2026-11-25, STRICT)

Owner, verbatim: *"(improve swarm managem,etc. process, when passing to child sibling, then give them the porcess/task they are enging in , their role, your role. this should be a part of general agent to agenet communication use by swarm/merge managers, etc. .)"*

Every dispatched agent prompt, child-session prompt and `send_message` opens
with **PROCESS / TASK** (process or skill by name, task, done-criteria),
**YOUR ROLE** (what it decides, where it escalates: owner or sender) and
**MY ROLE** (sender's role, session id, reply route), in four to six lines,
before the §1 contract and the body. The canonical rule and template are in
the platform skill `folio-assistant/cat-harness/sdlc/skills/sdlc-core/agent-handoff.md` §0 (litlfred/cat-harness#1405). This copy points to it and does not restate it.

## 0c. Foreground discussion responsiveness — never block foreground chat (owner directive 2026-11-28, STRICT)

Owner, verbatim (`2026-11-28`): *"modify foreground discussion rules: if you need to think more than a brief period of time, you still dispatch agent so foreground stays open. let user know you are waiting for a report back (how long expected to take, potential outcomes). if needed ask for clarifications. once done update user"*

Even during **foreground discussion mode**, the foreground session MUST stay open and responsive to user input:

1. **Never block foreground chat on multi-step research or deep thinking** (>1 quick lookup or ~15–20 s of wall time). Dispatch a background research/analysis subagent immediately so the foreground turn ends quickly and remains open for the owner.
2. **Tell the user immediately upon dispatch** that you are waiting on the subagent's report, stating:
   - **(a) Expected duration (ETA)** (e.g. "~2–3 minutes"), and
   - **(b) Potential outcomes** and what each outcome implies for the decision or next step.
3. **Ask for clarifications up front** (via a structured `AskUserQuestion` card prefixed with `🟡` and mirrored in full in chat prose, per `AGENTS.md` §User accessibility) whenever an ambiguity can be resolved in parallel while waiting.
4. **Update the user promptly** as soon as the subagent reports back, presenting concrete evidence and any resulting decision card (built per [`author-decision-card`](author-decision-card.md): multi-select where options combine, with the non-excluded options tried as backups after the answer, owner 2026-12-06).

## 0d. Niche continuity & cross-fertilization across persistent research agents (owner directive 2026-11-28, STRICT)

Owner, verbatim (`2026-11-28`): *"updates skills: if you have queue of research agents, generally keep them researching deep into niche topic areas. so related questions go to same agent. occasionally, if hints of cross-fertilization, ask questions of multiple agents to see if connections can be made"*

When managing a pool or queue of research agents:

1. **Keep persistent niche-specialist agents:** Assign each research agent a deep, coherent mathematical/computational niche (e.g. Gröbner–Shirshov / normal forms, $\gamma\gamma$ & atomic-chart algebra, Clarabel MPFR dual certificates, knot topology / volume bounds, $q$-NS modal transfer) rather than spinning up disposable one-off agents that lose accumulated context.
2. **Route related questions to the same specialist:** Send follow-up questions, adjacent lemmas, or refinements in that domain to the existing agent via `send_message` (`SendMessage`) so its accumulated theorem/codebase mental model compounds.
3. **Selective cross-fertilization:** Whenever a result or obstruction hints at a cross-domain bridge (e.g. a GS normal-form filtration constraint touching an LP active-set degeneracy or a knot-volume bound), pose the targeted question to **multiple** relevant niche specialists in parallel to test whether a structural connection holds.
4. **Evidence-gathering & KG ingestion on every research front (owner directive 2026-11-28, STRICT):** Every dispatched research/authoring agent MUST follow [`evidence-gathering-and-provenance.md`](evidence-gathering-and-provenance.md) and [`processes/content/evidence-gathering-and-provenance.bpmn`](../../../processes/content/evidence-gathering-and-provenance.bpmn): write up topic areas, shortlist needed papers/datasets, query DOI/Crossref, arXiv, INSPIRE-HEP, PubMed, Semantic Scholar/OpenAlex/Google Scholar, and CODATA/PDG/AME, ingest into QOU's KG (`folio/references/` + `library/` + `test/attestations/bib-verification/`), assess relevancy, and record provenance in block `authorNotes` and `cites[]` during authoring.

## 0. When to use

- **Any foreground discussion turn requiring more than a brief (~15–20 s) lookup or analysis** (§0c above — dispatch a background subagent so foreground chat stays open!).
- Launching **≥ 2 background `Agent` calls** on independent fronts
  (research routes, per-file proofs, per-isotope compute).
- The user asks for **periodic status** ("update me every 2 minutes",
  "keep me posted", "monitor these").
- A single long agent whose progress the user wants to watch live.

For a single trivial (<15 s) lookup, do it inline; anything longer dispatches in the background per §0c so the foreground never blocks.

---

## 1. Agent-side progress contract (PASTE THIS into every dispatched agent)

Append the block below **verbatim** to every agent prompt you dispatch
through this skill. Fill in `<LABEL>` with a short stable tag (≤ 16 chars,
kebab-case: `a3-offblock`, `ctil-root`, `a4-interface`) — the parent keys
the synthesis table on it.

````text
## PROGRESS REPORTING CONTRACT (STRICT — the parent monitors you on this)

Your label is: <LABEL>

Emit a progress block **as a plain-text assistant message** (not a tool
call) at EVERY meaningful step, and **at least once every ~90 seconds of
wall time** even mid-step. Use this EXACT shape so the parent can grep and
synthesize it:

    ### ⟦PROGRESS⟧ <LABEL> · step N
    DID: <what you just finished — CONCRETE evidence only: file paths,
         lean exit codes, real-sorry counts, git shas, row counts, the
         tail of a log. NOT "worked on the proof".>
    DOING: <the step in flight right now. If a command is RUNNING, quote
         the last 3–8 relevant lines of its output / the key live metric
         (elapsed, % done, current goal state, error so far). NEVER a
         canned "still running" — show the live log.>
    NEXT: <the single concrete next action you will take.>
    BLOCKERS: <none | the precise blocker (missing lemma name, 403, ENOSPC,
         evicted oleans, ambiguous spec).>

Rules that keep updates LIVE, not semi-static:
- **Tee every long command to a log and quote its tail** in DOING:
  `<cmd> 2>&1 | tee /tmp/<LABEL>-<step>.log` then put the last lines in
  the block. A Lean check, a python compute, a git op > ~10 s all qualify.
- **Advance the step counter** every block; never repeat an identical
  block twice — if nothing changed, say what you are still waiting on and
  quote the newest log line.
- **Evidence or it didn't happen**: every DID line names a file / exit
  code / count / sha. No vague verbs.
- When you finish, emit a final block with marker `### ⟦DONE⟧ <LABEL>`
  carrying the verdict (closed / scope-(a) / scope-(b) / bean-the-gap),
  the exact .lean path(s), lean-direct exit code, real-sorry count, and
  the branch you pushed.
````

Why this exact shape: the parent's extractor (below) greps for the
`⟦PROGRESS⟧` / `⟦DONE⟧` markers and pulls the DID/DOING/NEXT/BLOCKERS
lines. Consistent markers → one-line-per-agent synthesis with zero
guessing. Deviating from the marker or the four keys breaks the monitor.

> This contract is **additive** to the task's own discipline (anti-fit,
> lean-direct verification, zero-sorry, bean-the-gap). It governs *how the
> agent reports*, never *what counts as done*. An agent still may not
> launder a fit or fake a closure to make its DID line look better —
> honesty over a pretty status.

---

## 2. Dispatch procedure

1. **Scope each front** to one independent agent (no shared files between
   agents — worktree isolation makes parallel file writes safe; use
   `isolation: "worktree"` whenever agents mutate the tree).
2. **Assign each a `<LABEL>`** and paste **both**:
   - the §1 progress contract block above, **AND**
   - the **Mandatory Sibling Launch Briefing** from [`swarm-sibling-launch.md`](swarm-sibling-launch.md) (Template A for the single `merge-steward`, Template B for every `Coding / Proof / Prose / Compute Sibling` — injecting `.claude/skills/local/*.md`, `continual-progress.md`, `idle-backlog.md`, `merge-queue.md` sibling-side submission with zero self-merging, `one-voice` external-reader hygiene, two-step witness SHA stamping, reverting the 9 `qou-v0t8` contended audit witnesses, CPU throttling, and branch/public-release fences).
3. **Launch all agents in a single message** (multiple `Agent` tool calls)
   so they run concurrently. Record each returned `agentId` ↔ `<LABEL>`
   mapping in a scratch note (`/tmp/<session>-dispatch-map.txt`) so the
   heartbeat can label rows even before an agent's first block lands.
4. **Immediately arm the heartbeat** (§3). Do not end the turn without it.

---

## 3. Parent-side 2-minute heartbeat

### 3a. The extractor (targeted — never read the full JSONL)

Reading an agent's whole `*.output` transcript overflows context. Extract
ONLY the latest progress block per agent. Save this once as
`scripts/agent-progress.py` (or inline it):

```python
#!/usr/bin/env python3
# Usage: agent-progress.py <tasks-dir>
# Prints the latest ⟦PROGRESS⟧/⟦DONE⟧ block from each agent's *.output JSONL.
import json, re, sys, glob, os
tasks = sys.argv[1]
for f in sorted(glob.glob(os.path.join(tasks, "*.output"))):
    aid = os.path.basename(f)[:-7]
    last = None
    try:
        for line in open(f):
            try: o = json.loads(line)
            except Exception: continue
            for c in (o.get("message", {}).get("content") or []):
                if isinstance(c, dict) and c.get("type") == "text":
                    t = c.get("text", "")
                    if "⟦PROGRESS⟧" in t or "⟦DONE⟧" in t:
                        # keep only from the last marker onward
                        idx = max(t.rfind("⟦PROGRESS⟧"), t.rfind("⟦DONE⟧"))
                        last = t[t.rfind("###", 0, idx):] if idx >= 0 else t
    except FileNotFoundError:
        continue
    done = last and "⟦DONE⟧" in last
    print(f"===== {aid[:12]} {'[DONE]' if done else '[live]'} =====")
    print((last or "(no progress block yet — agent still spinning up)").strip()[:900])
    print()
```

Run it against the session tasks dir:
`python3 scripts/agent-progress.py "$TASKS_DIR"` where `$TASKS_DIR` is the
`tasks/` folder holding the `<agentId>.output` files (the dispatch tool
result names each `output_file`; its parent dir is `$TASKS_DIR`).

> **🛑 That dir also holds the stdout of every BACKGROUNDED BASH JOB, and a
> glob cannot tell them apart by name.** Measured 2026-10-10: a heartbeat over
> a dir with **one** agent and six backgrounded Bash commands printed **seven**
> rows, six reading `[live] (no progress block yet — agent still spinning up)`
> — for a `pip install`, a `setup-folio-assistant.sh` and a
> `precision-gates.sh` run. They never advance, because a Bash job emits no
> `⟦PROGRESS⟧` block, so they read as permanently-hung agents and invite a
> `SendMessage` nudge to something that cannot receive one. **And it buried a
> real signal: one of the six had TIMED OUT (`GATE_EXIT=124`) while its row
> said "spinning up".**
>
> `scripts/agent-progress.py` now discriminates on the first line — an agent
> transcript is JSONL whose first record carries
> `isSidechain`/`parentUuid`/`promptId`; Bash stdout is arbitrary text — and
> **announces the count it skipped** rather than filtering silently. Same dir,
> after the fix: `(skipped 7 non-agent .output file(s))` then one row.
>
> Two consequences for the heartbeat. **A `[live]` row with no block is only
> evidence about an agent if the file is an agent transcript** — check before
> nudging. And **`cat` the Bash job's own `.output` when you want its result**;
> the extractor deliberately will not show it, and a 0-byte file under a
> `| tail` pipeline means "not finished", not "crashed".

### 3b. The cadence

Every ~120 s while any agent is still `[live]`:

1. Run the extractor.
2. Post ONE consolidated synthesis to the user — a compact table, one row
   per agent, newest block only:

   | label | DID (evidence) | DOING (live) | NEXT | BLOCKERS |
   |-------|----------------|--------------|------|----------|

   Keep it to one screen. If a block is stale (same step counter as last
   heartbeat and > 3 min old), flag it `⚠ stale` and note you'll
   `SendMessage` the agent to nudge it.
3. **Re-arm** the next 120 s tick, then end the turn (do not busy-wait).

**Cadence mechanism** — do NOT foreground-`sleep` (blocked). Use one of:
- **`ScheduleWakeup`** with `delaySeconds: 120`, `prompt: "/dispatch-agent
  heartbeat"`, `reason: "2-min agent status heartbeat"` — the standard
  dynamic-loop tick. Call `ScheduleWakeup({stop:true})` once every agent
  is `[DONE]`.
- If the harness surfaces agent-completion notifications, those also wake
  you; run the extractor on each and treat it as an off-cadence heartbeat,
  then re-arm the 120 s fallback so quiet stretches still tick.

The 120 s tick is a *fallback heartbeat*, not the only signal — completion
notifications arrive on their own. Pick 120 s because the user asked for
2-minute updates; honor that literally.

### 3c. Nudging a silent agent

If an agent shows `(no progress block yet)` for > 3 min, or its step
counter hasn't advanced across two heartbeats, `SendMessage(to:
<agentId>, ...)` with a one-line nudge: *"Emit a fresh ⟦PROGRESS⟧ block
with the live tail of whatever is running."* An agent that has genuinely
hung (evicted oleans, ENOSPC) will surface it as a BLOCKER once nudged.

---

## 4. On completion

When an agent emits `⟦DONE⟧` (or the harness notifies completion):

1. Drop it from the `[live]` set; keep its final block in the synthesis
   as a `[DONE]` row.
2. **Verify before trusting the DONE line.** The agent's self-reported
   "sorry-free / exit 0" is a claim — the parent re-runs lean-direct on
   each edited `.lean` itself (exit 0, no `declaration uses 'sorry'`)
   before merging, exactly as for any dispatched Lean work. A green DID
   line never substitutes for the parent's own verification.
3. When **all** agents are `[DONE]`: post a final consolidated synthesis
   (verdict per front + the merge/next-step queue), `ScheduleWakeup(
   {stop:true})`, and end the heartbeat.

---

## 5. Anti-patterns (each is a skill violation)

- **Going dark** — dispatching background agents without arming the
  heartbeat. The user then has to ask "what's happening?" — the exact
  friction this skill removes.
- **Semi-static updates** — "agent still running the proof" with no log
  tail, no step counter, no evidence. If a command is in flight, the
  block MUST carry its live output.
- **Reading the full transcript** — tailing/`cat`-ing the `*.output`
  JSONL into context instead of using the targeted extractor. Overflows
  context and defeats the point.
- **Trusting the DONE line** — merging on an agent's self-reported
  "exit 0" without the parent's own lean-direct re-verification.
- **Wrong cadence** — 5-minute or "when I remember" ticks when the user
  asked for 2 minutes. Honor the literal cadence.

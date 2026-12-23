---
name: qou-subagents
description: "The five subagents under .claude/agents/ with project memory, what each remembers, and how a session hands them context."
roles: [collaborator]
input: https://litlfred.github.io/bootstrap/v0/schemas/skills/shared/message.schema.json
output: https://litlfred.github.io/bootstrap/v0/schemas/skills/shared/message.schema.json
---

# QOU subagents with persistent memory

> Moved verbatim from qou `AGENTS.md` (issue #10342, 2026-11-29). Relative links are rebased to this file location.

## Subagents with persistent memory (`.claude/agents/`)

Five subagents are defined under [`.claude/agents/`](../../.claude/agents/), each
carrying `memory: project` in its frontmatter. That gives the agent its own
directory under `.claude/agent-memory/<agent-name>/`, which it reads and writes
as it works.

> **🛑 THE INJECTION DOES NOT HAPPEN IN THIS ENVIRONMENT — measured
> 2026-09-03.** This paragraph used to state, as fact, that *"the first 200
> lines (or 25 KB) of that directory's `MEMORY.md` are injected into the
> subagent's system prompt when it starts."* **For subagents launched via the
> Agent tool in a Claude Code remote session, nothing is injected — not a
> truncated 200 lines, none of it.**
>
> Measured by asking two agents, independently, what their own system prompt
> contained: `lean-verifier` and `corpus-grepper` both reported **zero**
> `MEMORY.md` content. Objective corroboration, checkable without trusting a
> self-report: **four "see memory" / "see the memory entry" cross-references in
> three agent definitions are dangling pointers** — they reference content that
> never arrives. The frontmatter is correct (`memory: project` on all five) and
> the files exist, so this is a harness behaviour, not a misconfiguration; it
> may well work in the desktop or CLI harness, and this is a statement about
> **this** environment only.
>
> **Consequence for the 200-line cap.** The cap is now a *convention*, not a
> live constraint — nothing is being truncated because nothing is being sent.
> Keep files under it anyway (it bounds what an agent must read), but do not
> treat "under 200" as evidence an agent has the content.
>
> **The repair, and 🛑 it is UNVERIFIED — do not assume it works.** Each
> agent definition now opens with a `## FIRST ACTION — read your memory; it is
> NOT injected here` section telling the agent to `Read` its own `MEMORY.md`
> first, and to open its report with a compliance line naming the files read,
> `MEMORY.md`'s line count and its last commit sha — so a reader can tell a
> memory-informed run from a memory-less one instead of taking it on trust.
> **A report without that line should be presumed to have run without memory.**
>
> **But a third agent, launched AFTER that edit, did not receive it** — it
> quoted its own prompt going straight from the preceding bullet to `## What
> you do`, with no `## FIRST ACTION` section, while the section was plainly on
> disk. So agent definitions appear to be **snapshotted** (committed `HEAD`, or
> cached at session start), and an uncommitted edit to one does not reach a
> subagent in the same session. The fix may take effect once committed and a
> fresh session starts; that has **not** been demonstrated.
>
> **🛑 AND I WAS WRONG ABOUT THE CARRIER — corrected the same hour.** This
> paragraph first said *"this AGENTS.md note is the load-bearing carrier … it
> provably arrives in subagent prompts in full"*. It does arrive in full, but
> **the version that arrives is snapshotted at session start**: a
> `convention-auditor` launched minutes after this very edit was committed
> still received the *pre-edit* text, uncaveated. So a mid-session edit to
> `AGENTS.md` reaches no subagent either — **the same failure as the agent
> definitions, through a different file.**
>
> Three causes remain consistent with that single observation and it does not
> separate them: session-start snapshotting, a cached/differently-rooted copy,
> or an edit at a path other than the one `CLAUDE.md` `@`-includes. Snapshotting
> is the leading candidate only because definitions failed the same way.
> **The discriminator is a genuinely new top-level session**, not another
> subagent.
>
> **The practical rule, which holds whatever the cause:** nothing you write to
> `AGENTS.md` or to an agent definition reaches a subagent **in the session you
> write it**. If a subagent must know something you learned this session, **put
> it in that subagent's prompt** — that is the only channel demonstrated to
> work today. Everything here is for *later* sessions.
>
> So if you are a subagent reading this in a later session: **read
> `.claude/agent-memory/<your-name>/MEMORY.md` yourself before you start**,
> whatever your own definition does or does not say.
>
> **A figure to not repeat.** The first version of the agent-definition block
> quoted "2,520 lines across 16 files" — that is the *whole tree across all
> five agents*. Per agent it is **195–419 lines** for `MEMORY.md` and 412–657
> for the directory, i.e. ~3-7k tokens: cheap. Quoting the tree total in each
> agent's own file overstates its burden ~6× and invites exactly the wrong
> trade-off (skipping the read). Caught by the consuming agent, not by me.
>
> Tracked in bean `qou-rpgi`.
>
> **So "maintaining them is part of the work" below still holds** — the files
> are read, just deliberately rather than automatically.

| agent | owns |
|---|---|
| `lean-verifier` | olean cache restore, `lean`-direct verification, sorry/axiom status |
| `corpus-grepper` | the seven-path checklist before anything is declared open / refuted |
| `compute-precision-auditor` | the NO-FLOAT64 gate family, witness staleness, producer health |
| `convention-auditor` | convention C vs D, the muon/proton q₀ pin, Λ vs Cl₂, layer straddles |
| `merge-coordinator` | branch/PR policy, sibling coordination, drive-to-green |

The point is the failure mode this document is itself a record of: an agent
spends a session measuring something, writes the number down, and the number
is quoted months later as though it were current. **Memory does not fix that
by holding better numbers — it fixes it by holding methods.** Each `MEMORY.md`
labels every entry as exactly one of:

- **STABLE** — a path, a command, a ruling, a structural fact. Trustworthy;
  verify cheaply if surprising.
- **TRAP** — a specific way the task goes wrong, with the evidence that
  established it. Durable, and the highest-value entry type.
- **BASELINE** — a measured number, stored **with the command that produced it
  and the date, and never quoted as a current answer.** A baseline tells the
  agent what to measure and how; re-run it, report fresh, then update the
  entry.

**Maintaining them is part of the work.** When a session establishes a durable
fact in one of these areas — a detector blind spot, a producer that refuses by
design, a gate that cannot fire — add it to the relevant `MEMORY.md` as a TRAP
in the same PR. When a session re-measures a BASELINE, update the entry with
the fresh number and date. A memory file that only accretes becomes the thing
it exists to prevent.

Two mechanical notes. `MEMORY.md` is the entry point an agent reads first
(**not** injected — see the block above), so keep it
under 200 lines — split detail into sibling files the agent reads on demand
(`compute-precision-auditor/producer-health.md` is the worked example). And
`memory: project` writes under `.claude/agent-memory/`, which is **committed**;
`memory: local` writes under `.claude/agent-memory-local/`, which is
gitignored, for anything genuinely per-machine.

The agents defer to `.claude/skills/local/*.md` as the source of truth on
procedure. Memory summarises; the skill governs. Where the two disagree, the
skill wins and the memory entry is wrong — fix it.

## Cleanup ownership (owner, 2026-12-10)

A dispatched sibling cleans up its own disk footprint (worktree, overlays,
scratch, build outputs, any `tmp_pack_*` it left), checks `df -h /` before
heavy steps and stops under 1 GB free, never runs `git gc`, and removes its
worktree at the end. The coordinator manages only the shared caches (the one
Lean/Mathlib cache restored from the cache branch, `node_modules`,
`cat-mount`) and the shared repository's settings. Full rule:
[`swarm-sibling-launch`](swarm-sibling-launch.md) §2 item 7.


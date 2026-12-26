---
name: q-usage-watcher
roles: [reader, collaborator, owner]
user_invocable: true
inherits: local/integration-watcher
watch_arg: q-usage
description: >
  qou overlay of the folio-assistant-sci `q-usage-watcher` skill: detect how
  each block treats the parameter q and report where that differs from what
  its chapter expects. Holds only qou's chapter profile, its paths and the
  state of the axis in qou.
allowed-tools: Read Edit Write Bash Grep Glob Agent Monitor Skill
input: https://litlfred.github.io/folio-assistant/cat-harness/skills/shared/target.schema.json
output: https://litlfred.github.io/folio-assistant/cat-harness/skills/shared/findings.schema.json
---

# q-usage-watcher (qou overlay)

**Follow the sci skill first:**
[`folio-assistant-sci/skills/content/folio-paper-adapter/q-usage-watcher.md`](../../folio-assistant-sci/skills/content/folio-paper-adapter/q-usage-watcher.md)
(`skill_fetch("q-usage-watcher")`).
It has the regime taxonomy, the criteria, the trigger filter, the dispensation
rules, the question template and the commands. This file holds only what is
qou's; where the two differ on a qou rule, this file wins. Read `content/` in
the sci skill as `folio/`.

## State in qou

**The registered axis is off.** `qaAxes` in
[`qou.config.json`](../../qou.config.json) lists only `archimedean-wall`, so
`qa-sweep` runs none of the `q-usage` criteria. Turning the axis on is the
owner's decision, as the comment in that file says. The command-line audit
does run without it.

## Where things are

| Sci skill | qou |
|---|---|
| the parent | [`integration-watcher`](integration-watcher.md) |
| the base-ring rule | [`qou-lean-rules`](qou-lean-rules.md) §7c |
| the folio's `notation-collisions.md` | [`notation-collisions.md`](../../folio/quantum-observable-universe/notation/notation-collisions.md) |
| the chapter profile | `CHAPTER_EXPECTED_REGIMES` in [`folio/values/chapter-profiles.ts`](../../folio/values/chapter-profiles.ts); edit it there |
| sibling watchers | [`canonical-watcher`](canonical-watcher.md), [`one-voice-integration-watcher`](one-voice-integration-watcher.md) |
| related rule | [`production-vs-exploratory-discipline`](production-vs-exploratory-discipline.md) |

## The three groups of chapters

- **Categorical**, such as `lifting-and-descent` and `braids-and-knots`:
  symbolic or generic-R. A numerical `q_0` there is a failure.
- **Archimedean**, such as `mass-theory` and `observations`: real-positive,
  `q > 1` and fixed `q_0`.
- **Mixed**, such as `models-of-qous` and `mass-endomorphism`.

The profile file has the full list, and it is the one that counts.

The worked dispensation of the sci skill is a real one: the block it covers is
the substrate evaluation that goes with
`conj:proton-mass-substrate-identity`, which keeps the statement for generic
q.

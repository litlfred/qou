---
# qou-sw4m
$schema: bean/1.0.0
title: 'swarm-monitor command points into the opt-in sdlc sub-graph qou does not mount'
status: completed
type: task
priority: normal
tags:
    - platform
created_at: 2026-12-03T14:33:07Z
updated_at: 2026-12-07T13:50:00Z
parent: qou-ufju
---

## 2026-12-03 — issue and PR opened
The cat-harness command /swarm-monitor links ../../sdlc/skills/sdlc-core/swarm-monitor.md. The skill exists (cat-harness main and pin e6649a75), but sdlc is an opt-in sub-graph that qou's lock leaves out, so the link dangles here. Same for 25 of cat-harness's 39 commands (sdlc and editorial). Fix in the generator: litlfred/cat-harness-tools issue #2603, PR #2604 (command also names the upstream URL). qou side: swarm-sibling-launch.md now links the upstream file (qou PR #10989). Follow-up: when cat-harness re-pins tools past #2604, run bun run cat skill:commands there.

## 2026-12-07 — UI milestone thread (session_01Qmmkt8jubMAbobwUnGD4eY)

cat-harness-tools PR #2604 merged, and the mounted cat-harness command `.claude/commands/swarm-monitor.md` now names the upstream URL for qou, which leaves sdlc out. Closed.

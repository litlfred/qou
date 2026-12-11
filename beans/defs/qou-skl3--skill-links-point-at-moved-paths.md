---
# qou-skl3
$schema: bean/1.0.0
title: 'Skill files link to paths that moved; add a skill link checker'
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
scripts/check-skill-links.py added. qou skills: 38 broken links before, 5 after (33 repointed; 3 placeholders, 1 deleted probe q_dilog_tower_q_locality_spike.py, 1 fsh-guts-branch file left). Platform: tools and core 0; cat-harness 23, none changed (rendered-site links, materialized ihris mirror, placeholders, and two targets that exist nowhere: docs/assets/glossary/cat-harness--platform.skos.jsonld, schemas/kinds/bean-defs.schema.json). Issue litlfred/qou#10988, PR #10989.

## 2026-12-07 — UI milestone thread (session_01Qmmkt8jubMAbobwUnGD4eY)

qou PR #10989 merged. `python3 scripts/check-skill-links.py` on main e38f299 still reports the same 5 accepted links (3 placeholders, 1 deleted probe, 1 fsh-guts file), nothing new. Closed.

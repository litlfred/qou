---
# qou-skl3
title: 'Skill files link to paths that moved; add a skill link checker'
status: in-progress
type: task
priority: normal
tags:
    - platform
created_at: 2026-12-03T14:33:07Z
updated_at: 2026-12-03T14:33:07Z
parent: qou-ufju
---

## 2026-12-03 — issue and PR opened
scripts/check-skill-links.py added. qou skills: 38 broken links before, 5 after (33 repointed; 3 placeholders, 1 deleted probe q_dilog_tower_q_locality_spike.py, 1 fsh-guts-branch file left). Platform: tools and core 0; cat-harness 23, none changed (rendered-site links, materialized ihris mirror, placeholders, and two targets that exist nowhere: docs/assets/glossary/cat-harness--platform.skos.jsonld, schemas/kinds/bean-defs.schema.json). Issue litlfred/qou#10988, PR #10989.

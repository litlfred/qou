---
name: glossary-coverage
description: Glossary-coverage QA (issue #11033): status, external-graph declaration (externalGraphs), knot gap
metadata:
  type: project
  modified: 2026-12-03T20:10:00Z
---
2026-12-03: PR #11035 merged (scripts/glossary-coverage-qa.py, skill glossary-coverage, glossary-lean-links.json with Mathlib links; qou links go in block lean.ref). 84 glossary remarks in notation annex.
Owner rulings 2026-12-03: terms linked to an external KG never raise defterm-forward-ref; and "the qou knowledge graph depends on the little Fred fork mathlib4 knowledge graph", rule general for any paper.
Implemented as declaration field `externalGraphs` (name, repository, includes, termLinks[{path, sources}]): platform PR litlfred/cat-harness-tools#2605; qou.json declares it in PR #11049. qou run-validate.ts keeps a copy of the filter until the platform pin includes #2605, then remove it.
`needs` was not used: it must name a mounted harness declaration, and the fork has none on master (only `information-theory` on unmerged fork PR #1).
Open: knot has no Lean decl; compact-closed/pivotal category cite Mathlib classes that don't exist.
Related: [[mathlib4-fork-status]]
2026-12-03 ~19:48Z owner: physical names (photon, electron, ...) must be defined in Lean and indexed. PR #11068: `modelTerms` (34, with definedBy) in glossary-lean-links.json + QA statuses. 4 linked, 13 unregistered (def exists but doesn't `defines` the word), 17 missing. Later: owner registered atom/boson/fermion/nucleon (not baryon); now 16 linked, 1 unregistered, 17 missing (missing owned by thread 'Define missing particle terms in Lean').
2026-12-03 ~20:10Z owner: 'we also have been having defn drift' -> QA drift check in #11068 (slug/word defined twice, lean-ref-missing, two-lean-links). qou drift: 4 words defined in several blocks (categorical Reeb derivation, molecular braid, Pauli witness, quantum Planck constant); fix awaits owner.
2026-12-04: #11068 and cat-harness-tools#2605 merged. Follow-up: when .folio-assistant-pin moves past #2605, delete the externalGraphs forward-ref copy in qou scripts/run-validate.ts. Particle defs: PR #11072 sets modelTerms definedBy itself.

---
name: mathlib4-module-pages
description: mathlib4 fork: one page per library group (pilot Group.Action, PR 34); read before rolling out
---
User ask (2026-12-05): each library group (e.g. Mathlib.Algebra.Group.Action, Group.Pointwise) gets its own page explaining its results; the volume's Modules table links rows to it (page · docs).

Pilot: litlfred/mathlib4 PR 34, branch claude/project-thread-tbdbb8-module-pages, doc folio/mathlib-algebra-group-action/ (8 chapters, Bourbaki-ordered, ends with a 20-module table linking section · render ../lean/m/<Module>/ · docs). Algebra 03-actions-modules.md rows and guide-actions.md link to it.

Mechanism finding: the site renders a page only for top-level documents folio/<slug>/<slug>.ts (folioDocuments in cross-document-refs.ts), and the landing page lists all of them. Algebra has ~180 depth-2 groups (1,407 modules).
Layout card posted 2026-12-05: A page per group nested under its volume (recommended; small landing template change, coordinate with sidebar thread core #932), B one module guide per volume, C each chapter its own page. USER CHOSE A (2026-12-05 09:30Z): one page per group, nested under its volume on the landing page. Preview of pilot: litlfred.github.io/mathlib4/branches/claude-project-thread-tbdbb8-module-pages/en/mathlib-algebra-group-action/index.html. Mockups in /mnt/project-files/mathlib4-module-pages/.

Per group: read the Lean source, write the prose blocks, run lean-narrative-flow + gen-block-jsonld, then a blind QA. The pilot's blind QA caught 6 wording errors. Generators (one python script per group) saved in /mnt/project-files/mathlib4-module-pages/gen/ (pilot.py, pw.py, sg.py); run `python3 -I <gen>.py .` from the fork root.
Progress on PR 34: Group.Action (pilot), Group.Pointwise (a6c7cbb), Group.Subgroup (28af452), Group.Submonoid (4c33f205, deployed) done, each blind-QA'd. Next: Subsemigroup, smaller Group.* groups.
CONVENTION (user feedback 2026-12-05, "unclear if text is proof/narrative"): a lemma box holds the statement only; the title is a noun phrase (titles render roman after "Lemma N" and read as part of the claim otherwise); the proof is a separate proof() block prf-<name> (of: the result) ending "In Mathlib this is `X`."; narrative resumes after. patch_proofs.py (in gen/) injects this into a generator's chapter(); generators pw/sg/sm already patched.
Traps: in-page term links must be #term-<slug> (bare #slug is broken); landing nesting needs core PR 953 (meta.partOf), then repin index.lock.json. Core 953 MERGED 2026-12-05 15:36Z; repin of the fork's index.lock.json is the next step (not yet done).

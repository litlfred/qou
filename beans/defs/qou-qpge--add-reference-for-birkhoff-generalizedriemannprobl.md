---
# qou-qpge
$schema: bean/1.0.0
title: Add reference for Birkhoff-GeneralizedRiemannProblem-1913.pdf at content/quantum-observable-unive…
status: completed
type: task
priority: normal
created_at: 2026-08-08T23:37:29Z
updated_at: 2026-08-21T17:03:53Z
---

Two Lean files are named after the Birkhoff connection matrix and one attack-plan stage after the Birkhoff-Guenther normal form, with no Birkhoff entry in the bibliography.

Source: `library/birkhoff-generalizedriemannproblem-1913/Birkhoff-GeneralizedRiemannProblem-1913.pdf` — no `references.ts` entry yet
Relevance: **supporting** — agent assessment, not yet adjudicated.

Raised by `local/paper-relevance-triage`; the ledger row is in `content/bib-qa-verifications.json`.

RESOLVED 2026-08-21 (bean qou-kqbk, PR #5384). This bean's task was to add the reference; it exists.

  library/birkhoff-generalizedriemannproblem-1913/  ->  [birkhoff1913]
  The Generalized Riemann Problem for Linear Differential Equations and the Allied Problems for Linear Difference and q-Difference Equations

The library registration backlog is drained to zero — every library document now has a references.ts entry, and 351 entries name the copy they point at. The 'no `references.ts` entry yet' line in the body above is stale and was true when paper-relevance-triage raised this.

Closing only because adding the reference WAS the whole task. Sibling beans titled 'Cite X at Y' (81), 'Remark interpreting X' (70) and 'Cross-check' (33) carry that same stale line and are NOT closed: the entry existing is necessary for them and not sufficient — the citation site, the remark, or the check is still to be written.

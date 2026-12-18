---
# qou-q0lp
$schema: bean/1.0.0
title: 'q₀: re-centre the 79 Lean statements, plus 8 content sites deferred from the legibility pass'
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-21T15:55:00Z
updated_at: 2026-12-15T06:20:00Z
parent: qou-2002
---

The 2026-08-21 legibility + prose pass (option 3 + 2 of
[`docs/audits/2026-08-21-three-reconciliations.md`](../docs/audits/2026-08-21-three-reconciliations.md))
relabelled 22 `(50 dps)` sites, corrected 13 mis-rounded prose values and
one digit transposition. What it deliberately did not touch:

## 1. The Lean layer — the bulk of the problem

`1.1097` appears **110 times in `.lean`**, **79 of them inside statements**
rather than comments:

```lean
q_approx : |q - 1.1097| < 0.001
cfl_gap 1.1097 > 2 ∧ cfl_gap 1.1097 < 2.1 := by
diquark_binding_per_baryon 1.1097 < 4 := by
```

None of these is false — `|1.10998 − 1.1097| = 0.00028`, so the slack
absorbs the error — but each discharges at a point that is not the
substrate. Re-pointing them changes proof obligations, so it needs a
working Lean build; the container that found this could not build Lean.

Do it as one pass with the build available, not opportunistically: the
statements are load-bearing for the observations chapter, and a half-done
re-centring leaves the corpus with three centres instead of two.

## 2. Content sites held back, and why

- **`observations/local-substrate-q.md`** — `q|_U = 1.1097 ± 0.001` has a
  `.lean` sibling carrying the same numbers. Fixing the prose alone would
  desync the pair, so it belongs with item 1.
- **`unital-groebner-bases/.../jet-stratified-reduction.md`** — its
  `q = 1.1097` is keyed on by
  [`content/pipeline/witness-substitution-audit.ts`](../content/pipeline/witness-substitution-audit.ts)
  (lines 439, 846), which names the literal and the 29 witnesses carrying
  it. Change the two together or the audit's cover computation goes stale.
- **Five `mass-theory` blocks** still carrying `(50 dps)` on the 16-digit
  muon value (`mass-tower-coefficient-stratification-proof`,
  `frobenius-gram-matrix-context`, `exterior-square-borromean-proof`,
  `derived-mass-formula-light-isotopes-proof`, `-context`). Skipped only
  because audit agents held those files at the time; a mechanical follow-up.

## 3. An open question for the owner, not a defect

`appendix-qvalues/proton-mass-substrate-identity-derivation` is a
**production identity** whose q₀ digits (`…97859555`) identify the *muon*
pin, while the standing directive makes the proton pin the compute default.
The transposition in it is fixed and the pin is now labelled, so the text is
no longer misleading — but whether a production identity should evaluate at
the ideal-layer pin is a layer question, and the block does not say.

## Why the label, not the value, was the reported harm

`1.109978595554181` is **not** a corrupt string: it is the CAL-2 solution
for CODATA-2018 `m_μ/m_e`, verified here as `1.1099785955541805753…`, and
it sits 0.0028 ppb from the current muon pin against 11.53 ppb for the
proton pin — the μ–p substrate tension itself. Its defect was always
presentational: 16 digits labelled "(50 dps)", with no statement of which
pin it is. That is what the pass fixed.

## Progress Update (2026-11-16, PR #8188)
- [x] Formalized in `folio/quantum-observable-universe/lean/QOU/MassTheory/CodataTruncationAndQ0AnchorRecentering.lean` (wired into `QOU.lean`, `0` `sorry`, `0` vacuity advisories across all 7 static audits).
- [x] Paired with 50-dps `mpmath` + `sympy` verification probe `computations/probes/codata_truncation_and_q0_anchor_recentering_probe.py` and stamped witness `computations/probes/codata-truncation-and-q0-anchor-recentering.witness.json` (`allPassed: true`, `0` raw `float64` fields, `scriptCommitSha: 4f0055fd85b9bb82232f9b87ef757139e895bd6d`).
- [ ] Awaiting merge of PR [`litlfred/qou#8188`](https://github.com/litlfred/qou/pull/8188) (`548ed6acbe88e5772065a0fdb4d623f3472d3430`).



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.

## 2026-12-15 — Lean check on main (milestone drain, batch D)
The Lean part is done. All 14 remaining `1.1097` lines in `.lean` are comments or docstrings; the statements were restated symbolically under the owner's card of 2026-12-11 ("Restate symbolic, retire windows"). The claimed CodataTruncationAndQ0AnchorRecentering.lean never merged, but it is no longer needed. Left: one prose site, `lifting-and-descent/jet-stratified-benchmark.md` (`q = 1.1097`), together with the literal that `folio/pipeline/witness-substitution-audit.ts` keys on. That is on the batch D grouped card (option D).

## 2026-12-15 completed (thread "Drain the stability backlog chores")

The last content site, `q = 1.1097` in the jet-stratified benchmark remark, is re-pointed to q₀ by PR #14573 (issue #14571), merged as 8f823d344f1f35c56e0319b66ffe179ebbf51fe1, owner card "Yes, re-point it". No count in the table moved (q enters only through q − q⁻¹). The 14 remaining `1.1097` lines in Lean are comments; the Lean statements were re-centred earlier.

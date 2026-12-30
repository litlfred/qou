---
# qou-fb5o
$schema: bean/1.0.0
title: Bundle Items 1-3 of prop:charm-lock-coefficient-from-bar-even-mass in BarEvenVertexConjugateMass.lean and migrate legacy .qa.json
status: completed
type: bug
priority: normal
tags:
    - result-completeness
    - stabilization
    - lean
created_at: 2026-12-30T03:58:37Z
updated_at: 2026-12-30T17:35:00Z
parent: qou-5vkl
---

Live root-cause finding from Wave-7 `result-completeness-ratchet.py --check` non-SHA `NEW` audit on `origin/main` @ `0eccf6c1084` (`agreement|quantum-observable-universe|prop:charm-lock-coefficient-from-bar-even-mass stale`).

## Evidence on `origin/main` @ `0eccf6c1084`
- **Statement (`folio/quantum-observable-universe/eightfold-way/charm-lock-coefficient-from-bar-even-mass.md:1-19`):** asserts three numbered claims over `[CommRing R]`:
  1. **GJ vertex bar-parity and non-bar-even square:** $\overline{V_{\mathrm{GJ}}} = V_{\mathrm{GJ}}$, $N(V_{\mathrm{GJ}}) = V_{\mathrm{GJ}}^2$, $\overline{[3]_q^2} = [3]_q^2$, and $(q^2 - q^{-2})^2$ square bar-defect (`bar_gjVertex`, `gj_norm`, `bar_three_sq`, `gj_sq_bar_defect` in `BarEvenVertexConjugateMass.lean:62-104`).
  2. **Conjugate-coupling identification:** $y(q)\,y(q^{-1}) = [3]_q^2$ under $y(q) = V_{\mathrm{GJ}}(q)$ fails bar-evenness whereas bar-conjugate pairing yields $c_{10}(q) = [3]_q^2$ (`conj_coupling_eq_bar`, `c10_eq_three_sq` in `BarEvenVertexConjugateMass.lean:110-136`).
  3. **Charm-lock norm equivalence & block norms:** `charm_lock_norm_iff_lepton_square_lock` and `norm_forms_of_blocks` (`BarEvenVertexConjugateMass.lean:142-188`).
- **Manifest binding (`charm-lock-coefficient-from-bar-even-mass.ts`):** `lean.ref` points only at `qou:QOU.StandardModel.BarEvenVertexConjugateMass.charm_lock_norm_iff_lepton_square_lock` (omitting Items 1 and 2, plus `norm_forms_of_blocks`), and QA verdicts still reside only in legacy `charm-lock-coefficient-from-bar-even-mass.qa.json`.

## Two-Step Fix (Pure-Lean Actionable NOW; `.ts` + `.attestations.json` Post-`#21664`)
1. **Pure-Lean step (actionable immediately in `folio/quantum-observable-universe/lean/`, untouched by `#21664`):** Add a 0-sorry `[CommRing R]` bundled package theorem `charm_lock_bar_even_vertex_package` at the bottom of `folio/quantum-observable-universe/lean/QOU/StandardModel/BarEvenVertexConjugateMass.lean` assembling Items 1–3 from the existing proved theorems in that module (`0` strangler crossings).
2. **Post-`#21664` content/QA wire-up:** Repoint `charm-lock-coefficient-from-bar-even-mass.ts` `lean.ref` to `charm_lock_bar_even_vertex_package`, migrate `.qa.json` to `test/attestations/block-qa/.../charm-lock-coefficient-from-bar-even-mass.attestations.json`, and record a 4-key cold 3-round-trip `proof-narrative-lean-equiv` review.
- Cross-references: `qou-elwo`.

## Verification Block (`2026-12-30T17:35Z`)
- **Status:** `completed` (100% verified on `origin/main @ 50ff25cfb8c8`).
- **Evidence:** Merged on `origin/main` via PR `#21727` (`2cbe887b920`, owner card `A2` `2026-12-30 11:44Z`): bundled Items 1–3 of `prop:charm-lock-coefficient-from-bar-even-mass` into `charm_lock_bar_even_vertex_package` in `QOU/StandardModel/BarEvenVertexConjugateMass.lean`, wired `.ts` `lean.ref`, recorded cold 4-key `proof-narrative-lean-equiv: pass` attestation, and archived retired `.qa.json` to `cat/cat-harness/fsh-guts @ 36e5c6721334`.

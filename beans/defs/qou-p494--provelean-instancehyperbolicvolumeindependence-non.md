---
# qou-p494
$schema: bean/1.0.0
title: 'PROVE(lean): instance:HyperbolicVolumeIndependence — noncomputable instance : HyperbolicVolumeIndependence where no_relation  [cited manuscript,zagier1986]'
status: scrapped
type: task
priority: normal
tags:
    - paper-qou
    - infra-blocked
    - cite-zagier1986
    - reorg-2026-10-04
    - lean
    - cited-sorry
created_at: 2026-08-01T23:31:01Z
updated_at: 2026-12-26T22:15:02Z
parent: qou-gdcu
---

**File:** `QOU/Archimedean/HyperbolicVolumeIndependence.lean` (QOU)  ·  1 cited sorry(s)
**GitHub:** https://github.com/litlfred/qou/blob/claude/cited-sorry-formalization-catalog-2026-08-01/folio/quantum-observable-universe/lean/QOU/Archimedean/HyperbolicVolumeIndependence.lean

### `instance:HyperbolicVolumeIndependence`  —  line 42  ·  tier **B** (infra-blocked / open-conjecture)
- **Proposition:** `noncomputable instance : HyperbolicVolumeIndependence where no_relation `
- **Cited:** `[zagier1986]`, `[manuscript]`, `[zagier1986]`
  - [zagier1986] Zagier (1986), *Hyperbolic Manifolds and Special Values of Dedekind Zeta-Functions* — https://doi.org/10.1007/BFb0084581
  - [manuscript] quantum-observable-universe/predicted-spectra/hyperbolic-volume-transcendence.md
- **Tractability:** ℚ-linear independence of hyperbolic volumes (Bloch–Wigner dilogarithm); Mathlib has no Bloch group / dilog transcendence infrastructure.
- **Next step:** Infra-blocked: needs Mathlib theory that does not exist. Track upstream; do not launder via axiom/class.

## Verdict CONFIRMED 2026-08-31 (audit: docs/audits/2026-08-31-individuating-the-fourteen-infra-blocked-verdicts.md)

Individuated with the other thirteen. For THIS item the boilerplate verdict is right: the named
theory is genuinely absent from Mathlib and is genuinely required. Kept as-is.

Recorded because the same verdict was WRONG on several siblings; "confirmed" here means checked,
not merely un-revisited.

## Claim reset and applicability review 2026-11-22T21:40:00Z

Reset in-progress -> todo on owner card 2026-11-22 ("Do all three", analytic-conjectures drain thread). No bean update or main commit was carrying this claim. Re-claim with `bun run beans:claim` if you pick it up.

Applicability check against the rulings in force on 2026-11-22 (docs/coordination/owner-rulings.md): strand colour states, the rescaled generator b = -qX, convention D, photon norm 1, block-level U(1)_em charge, the photon/electron words. Verdict: Still applies. Q-linear independence of hyperbolic volumes; the Mathlib gap is real (confirmed 2026-08-31). On main the instance is conditional on `HyperbolicVolumeIndependenceAxiom` (HyperbolicVolumeIndependence.lean:41), which is the honest open state.

## 2026-11-22T21:58:00Z: applicability review — APPLIES

Owner instruction 2026-11-22 ("reviewed for applicability ... critical analysis"). Checked against docs/coordination/owner-rulings.md on origin/main, git log since the bean's last update, and the state of every PR it cites. Q-linear independence of hyperbolic volumes; real Mathlib gap. On main the instance is conditional on HyperbolicVolumeIndependenceAxiom, the honest open state.


Correction 2026-11-22T22:00:00Z: the reset note above lists "photon norm 1" among the rulings checked. That wording was wrong: the 2026-11-22 ruling keeps the photon as 1 + phi0 s0 + phi1 s1 + phi01 s0 s1^-1 with its fixed constant term 1, not a norm-one definition. No verdict here depended on it.

## 2026-12-15 — round 3 re-check (milestone drain, slice 00; https://claude.ai/code/session_01Qmmkt8aUZmDYSYiHEg3MwY)
Re-measured on main 13a638a0c2: still todo, no merged PR since round 2 names it. Its remaining work is mathematics or content, so it is grouped on the owner's slice-00 card in thread "Derive the binding slope across the α step" rather than done as a chore.

## 2026-12-15 — Lean honesty re-check (owner card "Both of those"; https://claude.ai/code/session_01Qmmkt8aUZmDYSYiHEg3MwY)
On main the carrier is `QOU/Transcendental/MassTheory/HyperbolicVolumeIndependence.lean`: the instance is `noncomputable instance [HyperbolicVolumeIndependenceAxiom] : HyperbolicVolumeIndependence`, so it fires only under an explicit axiom-class hypothesis, not globally. Nothing to change for honesty; the open conjecture stays open, so the bean stays todo.

## 2026-12-15 — P5 delivered (thread "Build a hyperbolic 3-space library in Lean", issue #14395)
For reference: Vol(4_1) and Vol(5_2) are now unconditional Lean theorems (PR #14934, `quotientVolume_figureEight_proved`, `quotientVolume_fiveTwo_proved`). This bean (independence of the volumes) is not affected; stays open.



## 2026-12-26 22:00Z claimed
Claimed by 'Prove volume additivity over blocks'.



## 2026-12-26 22:06Z closed: the instance is impossible
HyperbolicVolumeIndependence uses decimal literals for two volumes and is false as written; main proves this as not_hyperbolicVolumeIndependence. The real statement is a known open problem, already named in the paper as conj:hyperbolic-volume-transcendence, with Lean statement VolumeTripleAlgebraicallyIndependent. Follow-up: qou-glnk (theorems that take the false class as a hypothesis are vacuous). Checked by 'Prove volume additivity over blocks'.

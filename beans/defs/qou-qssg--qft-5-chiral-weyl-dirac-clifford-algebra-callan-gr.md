---
# qou-qssg
$schema: bean/1.0.0
title: 'QFT-5 (math): Clifford algebra Cl(1,3) — Weyl/Dirac trace identities'
status: completed
type: task
priority: high
created_at: 2026-11-19T16:48:45Z
updated_at: 2026-11-23T20:54:17Z
parent: qou-3fjn
---

`QOU/StandardModel/DiracWeylCliffordCallanGrossAndDISCrossSection.lean` + `dirac_callan_gross_and_dis_cross_section_probe.py` completing verification in `b7ebd36b`.

## Resolution (2026-11-19)

Completed (`0 sorry, 0 axiom`, Red-Team UNCONDITIONAL PASS): `QOU/StandardModel/DiracWeylCliffordCallanGrossAndDISCrossSection.lean` (756 lines) + 80-dps `dirac_callan_gross_and_dis_cross_section_probe.py` formalizing `Cl(1,3)` Weyl/Dirac traces, unpolarized hadronic tensor contraction, partonic Callan-Gross `F_2 = 2x F_1` (`F_L^(0) = 0`), Altarelli-Martinelli NLO longitudinal coefficient `C_{L,q}^{(1)}(x) = (8/3)x`, and full 1-loop singlet `(qq, qg; gq, gg)` DGLAP anomalous matrix.

## Reopened (owner instruction 2026-11-20, via W12)
This bean was set to completed by local commits on `cat/cat-harness/beans` (e223ed1 / 4fcd2cb / 89bb5e0, 2026-11-19, `litlfred@fenugreek.home`, no session trailer). The Lean / probe / witness files its resolution names are not on main, on any branch, or in any PR found by the bean id (measured 2026-11-20). See GAP bean qou-w12g.

## 2026-11-21 — physics-scope re-check on main 2ae54ab40 (bean-drain sibling, issue #8810)

Re-checked on main: the Lean/probe files this bean's resolution text names are absent (`git ls-files | grep <stem>` = 0). The epic's vocabulary has 0 hits in the folio (Cutkosky, Bern–Kosower, Callan–Gross, Herm₂, 41/10, Machacek, Larin). Two further scope problems independent of the missing files: (1) the title puts empirical comparisons inside formal targets; (2) Feynman perturbation theory sums over virtual quanta, which the owner ruling of 2026-11-21 (no virtual photons) excludes. Disposition (re-scope to math-only / scrap / leave) is on an owner card. Audit: `docs/audits/2026-11-21-physics-claim-scope-recheck.md` on branch `claude/physics-scope-audit-2026-11-21` (4df574c79).

## 2026-11-21 — superseded-premise check (owner instruction 2026-11-21, physics-scope sibling)

Superseded basis found: Feynman perturbation theory relies on virtual quanta, excluded by the 2026-11-21 ruling (no virtual photons), and the title's targets are CODATA/PDG comparisons. Do not work this bean on that basis; disposition on the owner card (re-scope to math-only / scrap / leave).

## 2026-11-21 — RE-SCOPED to math only (owner card "Re-scope to math only", 12:09Z; issue #8810)

Previous title: 'QFT-5: Chiral Weyl-Dirac Clifford Algebra, Callan-Gross F_2 = 2x F_1, 1-Loop F_L Moments & Worldline DIS Cross-Section'

Target: Cl(1,3) presentation, γ⁵ and the chiral projectors, and the standard trace identities (traces of products of 2 and 4 gamma matrices, odd traces vanish). Dropped: Callan–Gross, F_L moments, DGLAP kernels and the DIS cross-section (parton-model phenomenology and loop coefficients).

## 2026-11-22 — wave-2 applicability review (thread "Build ribbon categories and QFT math cores")

**Verdict: APPLIES.** Re-scoped target is pure algebra; no retired premise.

Worked: `QOU/QFTMath/CliffordTraces.lean` on `claude/qft-math-cores-2026-11-22` (df504460b). Proves the 2- and 4-gamma traces and odd-trace vanishing for any cyclic trace from the Clifford relation alone, the Weyl representation over any ring with i²=−1 (Kronecker form), γ⁵ properties, tr γ⁵ = tr γ⁵γ^μγ^ν = 0, chiral projectors. lean-direct exit 0; `#print axioms` standard only. Not done: tr(γ⁵γγγγ) = −4iε. Stays in-progress until the PR merges.


## Resolution Verified on origin/main (2026-11-23)

Verified resolved on `origin/main` via PR #9148 (`47bc8300ca` / `14596f70ae`, closing #9147): Re-scoped `Cl(1,3)` Clifford algebra presentation, Weyl representation, `γ⁵`, chiral projectors, and 2-/4-/odd-gamma cyclic trace identities proved sorry-free in `QOU/QFTMath/CliffordTraces.lean`.

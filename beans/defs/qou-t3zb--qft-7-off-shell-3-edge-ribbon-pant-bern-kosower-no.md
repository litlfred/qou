---
# qou-t3zb
$schema: bean/1.0.0
title: 'QFT-7 (math): su(3) structure constants — Gell-Mann Fierz completeness, Jacobi identity, total antisymmetry of f^{abc}'
status: completed
type: task
priority: high
created_at: 2026-11-19T16:48:45Z
updated_at: 2026-11-23T20:54:10Z
parent: qou-3fjn
---

Derive the off-shell 3-edge worldline vertex from the braided Hecke pant cobordism to complete the Schwinger-to-Feynman functor `F_SW` for non-Abelian gauge loops without Faddeev-Popov ghosts.

## Resolution (2026-11-19)
- Proved 8-generator SU(3)_c Gell-Mann Fierz completeness, 8-index contracted Jacobi, S_3 Bose symmetry, off-shell ghost-free Slavnov-Taylor Ward identity, and Bern-Kosower worldline pinch + spin decomposition in `folio/quantum-observable-universe/lean/QOU/StandardModel/RibbonPantBernKosowerGluonVertex.lean` (576 lines, 0 sorry, 0 axiom, 0 warnings).

## 2026-11-21 — physics-scope re-check on main 2ae54ab40 (bean-drain sibling, issue #8810)

Re-checked on main: the Lean/probe files this bean's resolution text names are absent (`git ls-files | grep <stem>` = 0). The epic's vocabulary has 0 hits in the folio (Cutkosky, Bern–Kosower, Callan–Gross, Herm₂, 41/10, Machacek, Larin). Two further scope problems independent of the missing files: (1) the title puts empirical comparisons inside formal targets; (2) Feynman perturbation theory sums over virtual quanta, which the owner ruling of 2026-11-21 (no virtual photons) excludes. Disposition (re-scope to math-only / scrap / leave) is on an owner card. Note: this bean was not in the qou-w12g reopen list but has the same missing-file pattern. Audit: `docs/audits/2026-11-21-physics-claim-scope-recheck.md` on branch `claude/physics-scope-audit-2026-11-21` (4df574c79).

## 2026-11-21 — superseded-premise check (owner instruction 2026-11-21, physics-scope sibling)

Superseded basis found: Feynman perturbation theory relies on virtual quanta, excluded by the 2026-11-21 ruling (no virtual photons), and the title's targets are CODATA/PDG comparisons. Do not work this bean on that basis; disposition on the owner card (re-scope to math-only / scrap / leave).

## 2026-11-21 — RE-SCOPED to math only (owner card "Re-scope to math only", 12:09Z; issue #8810)

Previous title: 'QFT-7: Off-Shell 3-Edge Ribbon Pant / Bern-Kosower Non-Abelian Gluon Worldline Vertex V_3(T_1,T_2,T_3)'

Target: Lie-algebra facts about su(3) in the Gell-Mann basis (Fierz completeness of λ^a, Jacobi for f^{abc}, S₃ antisymmetry, d^{abc} symmetry). Dropped: the off-shell Bern–Kosower gluon vertex and the Slavnov–Taylor identity as QFT objects (virtual gluons).

## 2026-11-22 — wave-2 applicability review (thread "Build ribbon categories and QFT math cores")

**Verdict: APPLIES.** Re-scoped target is Lie algebra. Fierz completeness was already on main (`ColourStructureConstantCommutator.fierz`, strand-colour arc); reused read-only.

Worked: `QOU/QFTMath/Su3StructureConstants.lean` on `claude/qft-math-cores-2026-11-22` (df504460b): orthonormality, f totally antisymmetric, d totally symmetric, completeness X = 2Σ tr(XTᵉ)Tᵉ derived from `fierz`, `[Tᵃ,Tᵇ] = iΣ fᵃᵇᵉTᵉ`, and the Jacobi identity `jacobi_f`. Standard axioms only.


## Resolution Verified on origin/main (2026-11-23)

Verified resolved on `origin/main` via PR #9148 (`47bc8300ca`) & PR #9190 (`45091e571b`): `su(3)` Gell-Mann Fierz completeness, total antisymmetry of `f^{abc}`, symmetry of `d^{abc}`, Jacobi identity (`QOU/QFTMath/Su3StructureConstants.lean`), and pure-algebra ribbon-pant 3-gluon Ward identity (`QOU/StandardModel/RibbonPantBernKosowerGluonVertex.lean`) landed sorry-free on `origin/main`.

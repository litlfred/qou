---
# qou-gl343
$schema: bean/1.0.0
title: 'G3.4c: dim HW_λ = f^λ and HW_λ ≅ S_λ as H-modules'
status: todo
type: task
priority: normal
tags:
    - quark-state
    - schur-weyl
created_at: 2026-11-15T10:20:00Z
updated_at: 2026-12-22T18:35:38Z
parent: qou-qs0e
---

Character route (coordinator suggestion): weight multiplicities in V^{⊗n} against Kostka numbers, the G2 trace identity Tr(K|λ-block) = s_λ(1,q²,…) and linear independence of Schur polynomials.

Owner ruling via coordinator 2026-11-15: "work G3.4, dispatch siblings". Direct highest-weight route (session 7a).

## Progress 2026-11-15
- Done (PR stacked on #7870): `finrank_hwSpace_le_numSYT` — for dominant μ, dim HW_μ ≤ #SYT(rowDiagram μ).
  Route: branching bound (peel the last site; first nonzero slice is HW of weight μ − e_x) +
  dominance + SYT branching rule. This is the inequality (★) needed by stream 14's double-centraliser
  argument (#7864). Sorry-free, standard axioms.
- Open: the bridge `rowDiagram μ = partitionShape λ` (sorted nonzero parts), so the bound reads
  with the `Fintype.card (StandardYoungTableau (partitionShape λ))` used in `finrank_range_jimbo`.
- Open (the "=" and HW_λ ≅ S_λ halves): follow from G3.4 itself once the sandwich closes.

## 2026-11-15: the "=" half proved (merged #7933)

`QuantumGLHWDim.lean`, sorry-free, standard axioms only:

- `sum_sq_finrank_hwSpace_eq`: Σ_μ (dim HW_μ)² = Σ_{λ ⊢ m+1, ℓ(λ) ≤ d} (f^λ)².
- `finrank_hwSpace_eq_numSYT`: dim HW_μ = f^μ for every dominant μ of total weight m+1.

Both hold over a linearly ordered field at q not a root of unity. The proof squeezes G3.4 (`range_jimbo_eq_commutant`), `finrank_range_jimbo` and `hstar_occWeights` together.

Still open: HW_λ ≅ S_λ as H-modules, and the any-field case (#7874).

## 2026-11-22 — identification at the level of characters (branch claude/gl343-hw-specht-identification-2026-11-22, 017b3df6fa6)

`QOU.SchurWeyl.QuantumGL.hwCharStatement_all` (QuantumGLHWSpechtId.lean): for every dominant μ with Σμ = m+1 and every z ∈ H_{m+1}(q), tr(z | HW_μ) = tr(ρ_{rowDiagram μ}(z)) (seminormal rep). Ordered field, q not a root of unity. Sorry-free; axioms propext, Classical.choice, Quot.sound; lean-direct -DautoImplicit=false exit 0. Proof: induction on m via corner restriction + density injectivity; base m=1 separates row/column by the σ₀ eigenvalue (q vs −q⁻¹, using q² ≠ −1).
Still open: module isomorphism HW_μ ≅ S_λ as H-modules (follows from characters + semisimplicity; not yet written). Bean stays open.

## 2026-11-22 — module isomorphism proved (PR #9026)

`exists_hwSpace_equiv_specht`: HW_μ ≅ S_{λ(μ)} as H_{m+1}(q)-modules, via generic `exists_linearEquiv_of_trace_eq` (surjective reps + equal traces + equal dim ⇒ iso). Sorry-free, standard axioms. G3.4c identification is complete over an ordered field; remaining open: any-field case (#7874).

## 2026-11-22 tracker hygiene (qou-w3yy, owner-approved)

Parent set to `qou-qs0e`: old parent `qou-gl34` is not an epic/milestone/feature; re-pointed to its nearest legal ancestor. No change to this bean's scope or status.



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.

## 2026-12-21, backlog lane 2 (evening)

2026-12-22 (thread "Work the backlog, lane 2 of 3 (evening)"): claimed; dim HW_mu = f^mu and density now hold over any field, HW_mu = S_lambda(mu) in characteristic 0 (was: ordered field), on local branch lane2-markov-weights at c6d3c193cc (patch /mnt/project-files/schur-weyl-duality-2026-12-22/schur-weyl.patch), waiting for the owner card. Axioms propext, Classical.choice, Quot.sound. Still open: that identification in characteristic p.

2026-12-22 (moved here from the front-matter field updated_at, which it had broken; text as written): `QuantumGL.quantum_schur_weyl_duality` (QuantumGLNotRootOfUnity.lean): any field, q nonzero and not a root of unity: images of U_q(gl_d) and H_n(q) are each other's commutants, the decomposition, M_lambda = 0 iff more than d rows, simplicity and non-isomorphism.


## 2026-12-22, backlog lane 2 (evening)

PR 17382 merged into main at 2026-12-22T18:32:48Z (54dfa23a97). HW_mu = S_lambda(mu) holds on main over any field of characteristic 0. Stays open for characteristic p only; claim released.

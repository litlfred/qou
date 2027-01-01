---
# qou-ja3t
$schema: bean/1.0.0
title: 'Lean backing gap: prop:stable-atom-decidable'
status: todo
type: task
priority: normal
tags:
    - lean-backing
created_at: 2026-12-07T21:00:00Z
updated_at: 2027-01-01T05:18:00Z
parent: qou-ncxf
targets:
    - 'prop:stable-atom-decidable'
---

Block `knots-particles-confinement/stable-atom-decidable`, Lean `QOU.BraidKnot.StableAtom.decidable` proves only `Nonempty (StableAtom R)` with `feasible := false` (vacuous). The narrative algorithm: (1) Hecke normal form by Gröbner-Shirshov reduction, (2) confinement level, (3) Gram matrix G(q), (4) check x >= 0 and G x >= 0.

Missing: a computable formalisation. Step 4 alone is a decidable predicate on finite data; steps 1-3 need a computable Hecke normal form and the confinement-level search. In classical Lean every Prop is decidable, so a `Decidable` instance is not the content; the content is computability (an algorithm with a termination proof), or a citation. Owner decision: formalise, cite, or re-kind. Dependents: stable-atom-properties, ilp-solution-count-unwrap.

## Update (2026-12-07): steps 2-4 backed; narrowed to step 1 and the Wedderburn data

Owner ruling 2026-12-07: keep the statement, fund decidability with content. On branch `claude/lean-atom-knot-stable-1207`, `knots-particles-confinement/stable-atom-decidable.lean` gives a computable `decideStable : Bool` (runs under #eval over Q) built from the normal-form coefficient vector and the computed confinement level, with `StabilityDatum.decideStable_iff : decideStable D = true <-> Stable D` and the constructive instance `decidablePredStable`. The confinement level is computed and proved least (`isLeast_levelValue`) and bounded by the number of distinct positive energies (`levelValue_le_card`). Hypothesis stated: R is a linearly ordered commutative ring with a floor.

Still missing (why this stays open): (1) step 1 in Lean, a computable Hecke normal form (Bokut-Shiao completion, Bergman diamond lemma; cited bergman1978, bokut2001); (2) computing from H_n(q) the change of basis to the primitive Wedderburn-block operators, their energies E(lambda, q) and the Frobenius Gram matrix G(q), which enter `StabilityDatum` as data.

## 2026-12-15 round-2 reconcile (milestone drain, thread "Drain the stability backlog chores")

Category: math: Lean backing gap. Verdict: open; math, goes on theme card L. Checked against origin/main and the merged/closed state of every PR this bean names; no merged PR after this bean's last update settles it. Not re-measured beyond that. Ledger: /mnt/project-files/milestone-drain-2026-12-15/batch-stability-specz-gist-work/reconcile.tsv.

## 2026-12-19 progress (thread "Close Lean backing gaps and formalise gists")

Step 1 (the Hecke normal form) now has a computable carrier, on branch `claude/project-thread-byavpu` (not yet merged): `QOU/Core/HeckeNormalForm.lean`. For every n and any commutative ring R with a free parameter h = q − q⁻¹, it defines the right action of σᵢ on coefficient vectors over S_{n+1} by the descent rule `(v·σᵢ)(u) = v(u sᵢ) + [u(i) > u(i+1)] h v(u)` (Iwahori; Geck–Pfeiffer §4.4), and `nf h word = act h T_1 word`. Proved for every n, sorry-free: `ms_quad` (σᵢ² = hσᵢ + 1), `ms_far` (far commutativity), `ms_braid` (σᵢσᵢ₊₁σᵢ = σᵢ₊₁σᵢσᵢ₊₁). So nf respects every defining relation of H_{n+1}(q). It evaluates by `decide` over ℤ (checked in H₃ and H₄, with a negative control).
Not done: (a) the basis property, i.e. linear independence of the T_u, so that nf is injective on H_{n+1}(q) (classical, cited; ranks 3 and 4 are proved by tables in HeckeThreeBasis / HeckeH4Model); (b) inverse generators σᵢ⁻¹ = σᵢ − h; (c) steps 2–4 (confinement level, Gram matrix, feasibility check) wired on top. Stays open.

## 2026-12-19 later (same thread): basis proved, step 1 wired in

On branch `claude/project-thread-byavpu` (not merged): commit 4090e7f49 adds `QOU/Core/HeckeNormalFormBasis.lean`. For every n, over any CommRing: the (n+1)! Jones coset words span the presented H_{n+1}(q) (`span_eq_top`), the rank count plus Orzech's theorem make `ev` a linear isomorphism (`bijective`), so `nf_eq_iff`: two braid words are equal in H_{n+1}(q) iff their computable normal forms agree. Sorry-free. The cited basis step is gone. Strangler flags the file as a new T3 (post-transcription) module; owner card asks admit / restate at T2 / leave unmerged.
Commit 03fe799f6 wires step 1 into `stable-atom-decidable.lean`: `ofWord` (datum with nf = computable normal form), `ofWord_nf`, `ofWord_congr` (verdict depends only on the Hecke element), H_2(q) #eval examples.
Still open (why the bean stays open): computing the Wedderburn data `toPrim`, `energy`, `gram` from H_n(q) for general n; they are inputs of the datum.

## 2026-12-19 (same thread): Wedderburn data for n + 1 = 3, 4

Commit 4346b56fe on `claude/project-thread-byavpu`: `QOU/Core/HeckeWedderburnData.lean`. Seminormal representation of the presented H_{n+1}(q) for every shape (from the proved Hoefsmit relations in SeminormalGeneral); certified reduced words for S_3, S_4 (`decide`); `expand` (x = Σ_v x_v T_v); `toPrim_spec`: the coordinates computed from the normal form are the seminormal diagonal entries (ρ_λ T_w)_{T,T}. Energies E(λ,q) = |d_q(λ) − 1|/[k]_q! (q-hook, balanced q-integers) and Gram diag(w_λ(q, z_D)) (Ocneanu weight, convention D) over ℚ at q = 2. `stable-atom-decidable.lean`: `datum3`, `datum4` with `datum3_coeff`, `datum4_coeff`, evaluated examples. Strangler flags the file as new T3, same owner card.
Still open: general n (the word certificate is checked by decide only for S_3, S_4; a general proof that redWord ascends is the remaining step), and the proof that the E_T are the primitive idempotents with tr_M(E_T) = w_λ is cited (Ram 1997), not formalised here.

## 2026-12-19 — evaluated facts proved; word certificate for every n (commit 1a20b90c3)
- `redWord_ok n : RedWordOk n ((n+1)^2)` for every n (each step strips a right descent, which
  lowers the inversion count; no descent means the identity). `toPrim_spec_general` gives the
  coordinate formula for every n.
- `gram3_trace`, `gram4_trace` (`decide +kernel`): Gram diagonal sums to 1. `sum_weights`:
  Σ_{|ν|=n} f^ν w_ν(2, z) = 1 for every n and z (from `sum_dim_ocneanuWeight_eq_one`).
- `ocneanuQ_zD_three_rows`, `w111`, `w211`, `w1111`: three-row weights vanish at z_D.
- Standard axioms only. Strangler: still the same two T3 files (owner card pending), nothing new.

## 2026-12-19 — what remains (coordinator asked for an exact list)
Proved (every n unless stated): basis of H_{n+1}(q) (`nf_eq_iff`); word certificate (`redWord_ok`);
coordinates from the normal form = seminormal diagonal entries (`toPrim_spec_general`); weights
sum to 1 (`sum_weights`, q = 2, every z); three-row weights vanish at z_D (any q with q²+1 ≠ 0).
Still open:
1. **General q.** The concrete data (`toPrim3/4`, `energy3/4`, `gram3/4`) is at q = 2 over ℚ. A
   version over ℚ(q) or a generic field needs `ratData` replaced by a seminormal datum at symbolic q.
2. **Ram citation, not proved.** That the diagonal entry (ρ_μ x)_{T,T} is the coefficient of the
   primitive idempotent E_T (E_T x E_T = x_{μ,T} E_T) is cited to Ram 1997 §3, not formalised.
3. **Gram = δ · w_λ.** `gram3/4` are *defined* diagonal with entries w_λ(z_D); that tr_M(E_T E_T') equals
   this (orthogonality of the E_T plus tr_M = Σ w_λ χ_λ) is stated in the docstring, not proved here.
Bean stays open until 1–3 are done or the owner rules them out of scope.

## 2026-12-19 — items 1 and 3 (commit c3c0000de, `QOU/Core/HeckeWedderburnSymbolic.lean`)
Item 1 done: over ℚ(q) at q = X, `toPrimSym_spec` (every n), `sum_weights_sym`, `three_rows_sym`,
q-hook `qdimSym` / signed `energySym` (absolute value only after evaluation, `energyQ_eq_abs`).
Item 3 done modulo item 2: `trW_mul_prim` proves tr(E_l E_l') = δ·w_{λ(l)} from tr = Σ w_i χ_i, for any
E_l acting as the primitive idempotent of l on every seminormal rep (`IsPrimIdem`). Non-vacuous:
H_2(2) instances `isPrimIdem_row`, `isPrimIdem_col` (decide +kernel).
Still open: item 2, existence of E_T in H_{n+1}(q) for every tableau (Hoefsmit/Ram, via Jucys–Murphy
products). Strangler: this file is a third new T3 file of the same kind as the two on the pending card.


2026-12-19 (owner, 09:58Z: "Full t2 rewrite"): the three files are rewritten at stage T2 on branch
claude/project-thread-byavpu (commits 291f6f3dd and the follow-up). New Core/HeckeWordAction.lean builds
the right and left actions of a presented algebra from words, with no endomorphism algebra.
HeckeNormalFormBasis: explicit combinations instead of Submodule; faithfulness without Orzech, since each
Jones word evaluates to one basis vector T_{pi(c)} with pi injective (ev_fam, permC_injective).
HeckeWedderburnData/Symbolic: seminormal action from words. No T3 tokens remain; standard axioms only.
No Strangler-admit line is needed. Item 2 (existence of E_T) is still open.

- 2026-12-19: PR https://github.com/litlfred/qou/pull/15865 opened (owner tap); with merge steward.

## 2026-12-19 — item 2 done (`QOU/Core/HeckeIdempotentExistence.lean`, branch claude/project-thread-byavpu)
Existence of E_T, every n, sorry-free, stage T2 (no Module/LinearMap). Jucys–Murphy elements
jm 0 = 1, jm (k+1) = σ_k jm k σ_k act on every seminormal rep as e(c_T(k)) (`seminormal_jm`, from the
proved step `gen_wt_gen`). Contents determine shape and tableau (`cells_eq_of_cont_eq`,
`sigma_eq_of_cont_eq`). `primIdem l` = product of Lagrange factors (jm k − e_{l'}(k))/(e_l(k) − e_{l'}(k))
over l' ≠ l and k (Ring.inverse, any CommRing); `primIdem_isPrimIdem` (hypotheses: distinct weights differ by a unit, shapes distinct). At q = X ∈ ℚ(q)
e is injective (`ratData_e_injective`), so `gram_ratData`: tr(E_l E_l') = δ w_{λ(l)} unconditionally.
Axioms: propext, Classical.choice, Quot.sound only. Items 1–3 now done; awaiting owner card for the PR.

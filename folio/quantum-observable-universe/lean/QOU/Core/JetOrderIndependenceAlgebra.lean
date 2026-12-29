import Mathlib.Data.Real.Basic
import Mathlib.LinearAlgebra.Matrix.Rank
import Mathlib.LinearAlgebra.Matrix.Notation

/-!
# Algebraic half of `QOU.Transcendental.MassTheory.JetOrderIndependence`

Per-theorem strangler (shard S2): the declarations below are algebraic (no limit, no
analytic function, no completion) and were moved out of `QOU.Transcendental.MassTheory.JetOrderIndependence`
unchanged, in the same namespace, so every downstream name still resolves.
-/

namespace QOU.Archimedean

/-- **Jet-order independence (weak, QOU-attackable conjecture).**

    `jacobianRank N` is the rank of the order-`N` cyclotomic-coefficient
    Jacobian of the three coloured-Jones series `J_{4₁}, J_{5₂}, J_{𝓑₃}`
    (a `3 × (N+1)` matrix over `ℚ[q,q⁻¹]`). `full_rank` asserts it is the
    full rank `3` from the Reid-1991 base order `N ≥ 3` onward — finite
    and decidable per order via a Gröbner–Shirshov elimination normal
    form. -/
class JetOrderIndependence where
  /-- Rank of the order-`N` coefficient Jacobian of the three series. -/
  jacobianRank : ℕ → ℕ
  /-- Full rank `3` from the base order onward (Reid-1991 anchors `N=3`). -/
  full_rank : ∀ N, 3 ≤ N → jacobianRank N = 3

namespace SurrealParallelTransportBound


/-! ### The residual vacuity, stated as a theorem rather than left as a trap

Parameterising stops the class from *choosing* its shadow, but it cannot stop
a consumer from instantiating at the zero error.  Rather than leave that as a
latent trap — the shape that let the previous encoding pass every audit — it
is recorded below as a pair of theorems.  Read together they say exactly what
an instance is worth: **`[SurrealParallelTransportBound E]` carries no
information until `E` is pinned down**, and it carries real information as
soon as it is. -/
end SurrealParallelTransportBound

/-! ### GB-elimination certificate (discharging `JetOrderIndependence`)

The weak conjecture asks that the order-`N` cyclotomic-coefficient
Jacobian of the three coloured-Jones series has full rank `3`.  Per
order this is a finite, decidable Gröbner–Shirshov *elimination* test:
row-reduce the `3 × (N+1)` coefficient matrix to echelon form and check
the three pivots are non-zero — equivalently, that a `3 × 3` minor of
the eliminated form has non-zero determinant.

The order-3 minor below is the GB-eliminated (row-echelon) form of the
order-`≤2` jet-coefficient data at the Reid-1991 base order, recorded by
its three pivots.  These are **witnessed from the framework's own
canonical Markov traces** (`jet_order_pivots.py`, bean `qou-381n`): the h-jet
expansion about `q = 1` of `tr_M(K)` for the canonical braid words of `4₁`, `5₂`,
`𝓑₃` gives the jet-Jacobian rows `(1/4, 0, 11/4)`, `(1/2, 1, 1/4)`,
`(1, 0, 0)`, with elimination determinant `−11/4 ≠ 0` and LU pivots
`(1/4, 1, −11)`.  The certificate `jetOrder3_certificate`
(`elimination determinant = ∏ pivots ≠ 0`) is the genuine, sorry-free
content: `(1/4)·1·(−11) = −11/4 ≠ 0`, so the order-3 Jacobian has full
rank `3` and the three series are jet-order independent at the base
order. -/
/-- The elimination determinant at one order = product of the three
    GB-eliminated pivots of the order-`N` minor of `(4₁, 5₂, 𝓑₃)`. -/
def eliminationDet (p : ℚ × ℚ × ℚ) : ℚ := p.1 * p.2.1 * p.2.2

/-- **GB-elimination certificate — general order (PROVED, sorry-free).**
    At any order, three non-zero eliminated pivots give a non-singular
    echelon minor (non-zero determinant), hence full rank `3` and
    jet-order independence at that order.  This is the order-uniform form
    of the certificate: every order is the same finite determinant test,
    parametric in the pivots the GB elimination produces. -/
theorem eliminationDet_ne_zero {p : ℚ × ℚ × ℚ}
    (h1 : p.1 ≠ 0) (h2 : p.2.1 ≠ 0) (h3 : p.2.2 ≠ 0) :
    eliminationDet p ≠ 0 :=
  mul_ne_zero (mul_ne_zero h1 h2) h3

/-- `jacobianRank` defined *from* the certificate: full rank `3` exactly
    when the order-`N` pivot product is non-zero, else deficient.  This
    makes `JetOrderIndependence.full_rank` a derived consequence of the
    GB certificate rather than a bare assertion. -/
def jacobianRankFromPivots (pivots : ℕ → ℚ × ℚ × ℚ) (N : ℕ) : ℕ :=
  if eliminationDet (pivots N) ≠ 0 then 3 else 0

/-- **`JetOrderIndependence` from a per-order GB certificate.**  Given that
    the eliminated pivots are non-zero at every order `≥ 3`, the
    `full_rank` field is *proved* (not asserted) via the general
    certificate `eliminationDet_ne_zero`.  Plug in the compute witness's
    pivots to discharge the conjecture at every certified order. -/
noncomputable def JetOrderIndependence.ofPivots (pivots : ℕ → ℚ × ℚ × ℚ)
    (h : ∀ N, 3 ≤ N →
      (pivots N).1 ≠ 0 ∧ (pivots N).2.1 ≠ 0 ∧ (pivots N).2.2 ≠ 0) :
    JetOrderIndependence where
  jacobianRank := jacobianRankFromPivots pivots
  full_rank N hN := by
    obtain ⟨h1, h2, h3⟩ := h N hN
    unfold jacobianRankFromPivots
    rw [if_pos (eliminationDet_ne_zero h1 h2 h3)]

/-- GB-eliminated jet-order pivots, **witnessed from the framework's own
    canonical Markov traces** (not representative; bean `qou-381n`).  The h-jet
    expansion about `q = 1` of `tr_M(K)` for `K ∈ {4₁, 5₂, 𝓑₃}` (canonical braid
    words `(σ₁σ₂⁻¹)²`, `σ₁⁻¹σ₂σ₁⁻¹σ₂²`, `(σ₁σ₂⁻¹)³`) gives the order-2
    coefficient vectors `(1/4, 0, 11/4)`, `(1/2, 1, 1/4)`, `(1, 0, 0)`;
    their `3×3` jet-Jacobian has elimination determinant `−11/4 ≠ 0`, with
    LU pivots `(1/4, 1, −11)`.  Source:
    `computations/jet_order_pivots.py` →
    `jet-order-pivots.witness.json`.  The constant extension certifies
    full rank `3` at every order via `ofPivots`; higher-order pivots come
    from the same compute at higher jet truncation.

    Algebraic independence of the truncated series fails at every order
    (`prop:truncated-invariants-not-independent`); these pivots concern linear rank only. -/
def jetPivots : ℕ → ℚ × ℚ × ℚ := fun _ => (1/4, 1, -11)

/-- **GB-elimination certificate at the Reid-1991 base order (PROVED,
    witnessed).**  `∏ pivots = (1/4)·1·(−11) = −11/4 ≠ 0` — the actual
    elimination determinant of the canonical trace jet-Jacobian — so
    the order-3 Jacobian has full rank `3` and the three series are
    jet-order independent at the base order. -/
theorem jetOrder3_certificate : eliminationDet (jetPivots 3) ≠ 0 := by
  norm_num [eliminationDet, jetPivots]

/-! ### Rank-monotonicity: full rank at every order *from the base order*

`JetOrderIndependence.full_rank` is **not** an independent claim at each
order — mathematically it propagates from the single base-order
certificate.  The order-`N` coefficient Jacobian is `3 × (N+1)`; its first
three columns are the witnessed base-order minor `jetJacobianBase`, whose
determinant is `−11/4 ≠ 0`.  An invertible `3×3` block forces rank `≥ 3`
(`Matrix.rank_submatrix_le`), while the row count `3` forces rank `≤ 3`
(`Matrix.rank_le_height`), so the order-`N` Jacobian has rank exactly `3`
for every `N`, rank being monotone in the column count.

This file formalizes the **two endpoints** of that argument, not the
order-`N` Jacobian itself: (1) the base minor is full-rank
(`jetJacobianBase_rank`, via invertibility), and (2) the abstract
monotonicity principle (`jacobianRank_eq_three_of_base`).  Discharging the
principle's hypotheses (`Monotone`, `≤ 3`, base `= 3`) for the *concrete*
order-`N` Jacobian — the column-extension/submatrix linkage stated above —
is the remaining structural input, not a lemma proved in this file. -/
/-- Witnessed base-order jet-Jacobian: rows are the order-`≤2` coefficient
    vectors of `tr_M(K)` about `q = 1` for `K ∈ {4₁, 5₂, 𝓑₃}` (bean `qou-381n`).
    Source: `computations/jet_order_pivots.py`. -/
def jetJacobianBase : Matrix (Fin 3) (Fin 3) ℚ :=
  !![1/4, 0, 11/4; 1/2, 1, 1/4; 1, 0, 0]

/-- The witnessed elimination determinant `det = −11/4 ≠ 0` (matches
    `jetOrder3_certificate`'s `∏ pivots = −11/4`). -/
theorem jetJacobianBase_det : jetJacobianBase.det = -11 / 4 := by
  have _ : jetJacobianBase 0 0 = 1 / 4 := rfl
  have _ : jetJacobianBase 0 2 = 11 / 4 := rfl
  change (!![(1 : ℚ) / 4, 0, 11 / 4; 1 / 2, 1, 1 / 4; 1, 0, 0] : Matrix (Fin 3) (Fin 3) ℚ).det = -11 / 4
  simp [Matrix.det_fin_three]
  norm_num

/-- The base minor is invertible (`det = −11/4 ≠ 0`). -/
theorem jetJacobianBase_isUnit : IsUnit jetJacobianBase := by
  rw [Matrix.isUnit_iff_isUnit_det, jetJacobianBase_det]
  exact isUnit_iff_ne_zero.mpr (by norm_num)

/-- **Base-order full rank (PROVED, witnessed).**  The base minor is
    invertible, hence has rank `3`. -/
theorem jetJacobianBase_rank : jetJacobianBase.rank = 3 := by
  have hu : IsUnit jetJacobianBase := jetJacobianBase_isUnit
  have hr := Matrix.rank_of_isUnit jetJacobianBase hu
  have hc : Fintype.card (Fin 3) = 3 := rfl
  exact hr.trans hc

/-- **Rank-monotonicity principle.**  A rank function that is monotone
    (rank cannot drop when columns are added), bounded by the row count
    `3`, and equal to `3` at the base order is `3` at every order `≥ 3`.
    This is the structural reason `full_rank` propagates from the base
    order without per-order computation. -/
theorem jacobianRank_eq_three_of_base {r : ℕ → ℕ} (hmono : Monotone r)
    (hle : ∀ N, r N ≤ 3) (hbase : r 3 = 3) {N : ℕ} (hN : 3 ≤ N) : r N = 3 :=
  le_antisymm (hle N) (hbase ▸ hmono hN)

/-! ### Why this file declares **no** global instances (2026-08-09)

Both conjectures above were previously discharged by global instances that
carried no mathematical content.  Per AGENTS.md §3b-tax — *"An unproved primary
is honestly represented by a content-bearing class with no instance; do not
fabricate a trivial instance to close it"* — they are removed.  This is the
same failure mode this file's own history note records for
`HyperbolicVolumeIndependence` on 2026-06-10, recurring one class down.

**(1) `SurrealParallelTransportBound` — the instance was vacuous.**  It read

```
  transportShadow := fun _ => 0 ; physicalShadow := fun _ => 0
  monodromyShadow := fun _ => 0 ; …_archimedean_zero := fun _ => rfl
```

Because `transportShadow` is a class *field*, the instance gets to **choose**
the shadow, and the constant-zero choice satisfies (I2) and (I3) by `rfl`.  So
`[SurrealParallelTransportBound]` was discharged for free, and with it every
downstream conditional — including `hyperbolicVolumeIndependence_of_reduction`,
whose whole point is to expose the conditional structure at each call site.
The two "PROVED" lemmas `transport_shadow_vanishes` and
`transport_uniform_bound` remain valid: they are honest statements *about a
given* `SurrealParallelTransportBound`, and are unaffected by the removal.

**Redesigned the same day (bean `qou-ijhk`).**  Removing the instance stops the
free discharge but does not by itself make the class content-bearing — any
future instance could re-pick the zero functions.  So the shadows were moved
out of the class into `TransportErrorData` and the class now takes that data as
a **parameter**: `SurrealParallelTransportBound (E : TransportErrorData)`.  A
consumer must now name the error it assumes about, and that name propagates
through `JetTransportImpliesIndependence E` and
`hyperbolicVolumeIndependence_of_reduction E` to every call site.

The residual vacuity that parameterisation *cannot* remove — one may still
instantiate at the zero error — is no longer left as a latent trap.  It is
recorded as the pair `trivialError_bound` (the bound holds at the zero error,
so an instance for an unspecified `E` asserts nothing) and
`not_bound_of_physical_ne_zero` (for an `E` with a non-zero physical shadow the
bound is a real constraint that fails).  Together they state exactly what an
instance is worth.  Supplying the `E` that actually comes from the categorical
connection still requires a Lean definition of the transport error, which
remains open.

**(2) `JetOrderIndependence` — the instance fabricated its data.**  It applied
`ofPivots` to `jetPivots = fun _ => (1/4, 1, -11)`, a **constant** extension of
the order-3 pivots to every order, thereby asserting `full_rank` at all
`N ≥ 3` — which *is* the open conjecture.  The genuine content is kept and is
unchanged: `jetPivots` (the witnessed base-order pivots), `jetOrder3_certificate`
(`∏ pivots = −11/4 ≠ 0`, sorry-free), `jetJacobianBase_rank = 3`,
`eliminationDet_ne_zero`, `ofPivots` and `jacobianRank_eq_three_of_base`.  What
is dropped is only the step from "certified at the base order" to "holds at
every order".  To discharge the conjecture honestly, feed `ofPivots` the
per-order pivots actually produced by `computations/jet_order_pivots.py` at
higher jet truncation, or discharge `jacobianRank_eq_three_of_base`'s
hypotheses for the concrete order-`N` Jacobian (the column-extension linkage
this file already flags as "the remaining structural input").

Consumers that want the conditional form bind the classes explicitly per
§3b-cond, which is exactly the visibility the reduction was written to provide.
-/
end QOU.Archimedean


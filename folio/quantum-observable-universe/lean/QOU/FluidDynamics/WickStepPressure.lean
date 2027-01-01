import QOU.StandardModel.FixedStrandQILP
import QOU.PreTranscription.ConfinementILPPartition
import Mathlib.Algebra.Group.Units.Basic
import Mathlib.Algebra.GroupWithZero.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# The quantum pressure between linked components at each Wick step

Owner, 2026-12-28: *"update q-ILP so that during each wick step of reeb circuit, quantum pressure
between linked component knots may need to be recalculated"*, and *"(recursive step/rule for working on
the filtration, going both up or down confinement levels / q^k powers)"*.

Generic commutative ring `R`; no division, no measured value, no `ℝ` except in the last section, which
is ordered and archimedean-side.

## Data

* The **discrete quantum pressure** (`QOU.FluidDynamics.DiscreteQuantumPressure`) at a component `A` is
  `Q_A = −Σ_B κ_AB (a_B/a_A − 1)`. It depends on the amplitudes only through the edge ratios
  `r_AB = a_B/a_A`. Here one edge is written `edge κ r = κ (r − 1)`, so `Q_A = −Σ_B edge κ_AB r_AB`, and
  the ratio is carried division-free as `a_B = r · a_A`.
* The **Wick step** is the thermal Reeb step `σ_q = φ_{q⁻²}` of `def:reeb-thermal-circle`
  (`QOU.Core.ReebStepReadings.thermalStep`): it multiplies an element of Reeb weight `n` by `u ^ n`,
  `u = q⁻²`. A component of weight `n` is such an element.

## Proved

* `ratio_step`: one Wick step multiplies the edge ratio by `u ^ (n_B − n_A)`.
* `edge_succ`, `edge_pred`: the edge term obeys a one-step affine recursion that runs **up**
  (`k → k+1`) and **down** (`k+1 → k`, with `u⁻¹`); `edge_iterate` is its closed form.
* `edge_succ_sub`: the change in one step is `(u^d − 1) κ r_k`. So a pressure needs recomputing exactly
  when `u^d ≠ 1` on a nonzero edge: `edge_const_of_equal_weight` (equal weights: never) and
  `edge_changes_of_one_lt` (thermal `u = q⁻²`, `1 < q`, different weights: at every step).
* `levelP_succ_succ`, `levelP_pred`, `levelP_double`, `levelP_mul_pow`: the pressure at the `k`-th
  level `P_k = q^k + q^{-k} − 2` of the `q`-power filtration obeys the three-term rule
  `(P_{k+2}+2) = (P_1+2)(P_{k+1}+2) − (P_k+2)`, which can be solved for the level above or below, and
  doubles as `P_{2k} = P_k (P_k + 4)` (extends `ReebPressureIterated.pressure_sq`, `k = 1`).
* `cost_lt_of_crossings_lt`, `cost_lt_of_active_lt`: in the q-ILP with a fixed number of strands the
  cost is (crossings, active pairs, action). Recomputing the action at each Wick step, pressure included,
  never changes the order of two states that differ in crossings or in active pairs. It can only reorder
  states tied on both.

## Not claimed (choices)

* That the pressure enters the q-ILP through the action `S` (third cost component) is a choice.
* Which Reeb weight a linked component carries, and that `κ_AB` is supported on linked pairs, are choices;
  the theorems hold for any weights and any `κ`.

-- Ref: [leitner2026] docs/audits/2026-12-28-wick-step-quantum-pressure.md
-/

set_option autoImplicit false

namespace QOU.FluidDynamics.WickStepPressure

section Edge

variable {R : Type*} [CommRing R]

/-- One edge term of the discrete quantum pressure: `κ (r − 1)`, with `r = a_B / a_A`. -/
def edge (κ r : R) : R := κ * (r - 1)

/-- **One Wick step on an edge.** If `a_B = r · a_A`, then after the step (`a ↦ u^n a` on weight `n`)
`u^{n_B} a_B = (u^{n_B − n_A} r) · (u^{n_A} a_A)`: the ratio is multiplied by `u^{n_B − n_A}`. -/
theorem ratio_step (u : Rˣ) (nA nB : ℤ) (aA r : R) :
    ((u ^ nB : Rˣ) : R) * (r * aA) = (((u ^ (nB - nA) : Rˣ) : R) * r) * (((u ^ nA : Rˣ) : R) * aA) := by
  have h : u ^ nB = u ^ (nB - nA) * u ^ nA := by rw [← zpow_add, sub_add_cancel]
  rw [h, Units.val_mul]; ring

/-- The edge ratio after `k` Wick steps, for a weight difference with step factor `v = u^d`. -/
def ratioAt (v r : R) (k : ℕ) : R := v ^ k * r

/-- **Up step.** `edge κ r_{k+1} = v · edge κ r_k + κ (v − 1)`. -/
theorem edge_succ (κ v r : R) (k : ℕ) :
    edge κ (ratioAt v r (k + 1)) = v * edge κ (ratioAt v r k) + κ * (v - 1) := by
  unfold edge ratioAt; ring

/-- **Down step.** With `v · vi = 1`, `edge κ r_k = vi · edge κ r_{k+1} + κ (vi − 1)`. -/
theorem edge_pred (κ v vi r : R) (h : v * vi = 1) (k : ℕ) :
    edge κ (ratioAt v r k) = vi * edge κ (ratioAt v r (k + 1)) + κ * (vi - 1) := by
  unfold edge ratioAt
  linear_combination (-(κ * v ^ k * r)) * h

/-- Closed form: `edge κ r_k = κ (v^k r − 1)`. -/
theorem edge_iterate (κ v r : R) (k : ℕ) : edge κ (ratioAt v r k) = κ * (v ^ k * r - 1) := rfl

/-- **What one step changes.** `edge κ r_{k+1} − edge κ r_k = (v − 1) κ r_k`. -/
theorem edge_succ_sub (κ v r : R) (k : ℕ) :
    edge κ (ratioAt v r (k + 1)) - edge κ (ratioAt v r k) = (v - 1) * (κ * ratioAt v r k) := by
  unfold edge ratioAt; ring

/-- **Equal weights: no recomputation.** If the two components have the same Reeb weight the step factor
is `u^0 = 1`, and the edge term is the same at every Wick step. -/
theorem edge_const_of_equal_weight (u : Rˣ) (n : ℤ) (κ r : R) (k : ℕ) :
    edge κ (ratioAt (((u ^ (n - n) : Rˣ) : R)) r k) = edge κ r := by
  simp [edge, ratioAt]

/-- **Recomputation is needed exactly when `v ≠ 1`** (on a domain, for a nonzero edge `κ r ≠ 0`). -/
theorem edge_step_eq_iff [IsDomain R] (κ v r : R) (hκ : κ ≠ 0) (hr : r ≠ 0) (k : ℕ) (hv : v ≠ 0) :
    edge κ (ratioAt v r (k + 1)) = edge κ (ratioAt v r k) ↔ v = 1 := by
  rw [← sub_eq_zero, edge_succ_sub]
  unfold ratioAt
  have hk : κ * (v ^ k * r) ≠ 0 := mul_ne_zero hκ (mul_ne_zero (pow_ne_zero k hv) hr)
  constructor
  · intro h
    exact sub_eq_zero.mp ((mul_eq_zero.mp h).resolve_right hk)
  · intro h; rw [h, sub_self, zero_mul]

end Edge

section Levels

variable {R : Type*} [CommRing R]

/-- The Reeb pressure at the `k`-th level of the `q`-power filtration: `P_k = q^k + q^{-k} − 2`. -/
def levelP (q qi : R) (k : ℕ) : R := q ^ k + qi ^ k - 2

/-- **Three-term rule, up.** `P_{k+2} + 2 = (P_1 + 2)(P_{k+1} + 2) − (P_k + 2)`. -/
theorem levelP_succ_succ (q qi : R) (h : q * qi = 1) (k : ℕ) :
    levelP q qi (k + 2) + 2 = (levelP q qi 1 + 2) * (levelP q qi (k + 1) + 2) - (levelP q qi k + 2) := by
  unfold levelP
  linear_combination (-(q ^ k + qi ^ k)) * h

/-- **Three-term rule, down.** The same rule solved for the lower level. -/
theorem levelP_pred (q qi : R) (h : q * qi = 1) (k : ℕ) :
    levelP q qi k + 2 = (levelP q qi 1 + 2) * (levelP q qi (k + 1) + 2) - (levelP q qi (k + 2) + 2) := by
  have := levelP_succ_succ q qi h k
  linear_combination this

/-- **Doubling.** `P_{2k} = P_k (P_k + 4)`; at `k = 1` this is `ReebPressureIterated.pressure_sq`. -/
theorem levelP_double (q qi : R) (h : q * qi = 1) (k : ℕ) :
    levelP q qi (2 * k) = levelP q qi k * (levelP q qi k + 4) := by
  unfold levelP
  have hk : q ^ k * qi ^ k = 1 := by rw [← mul_pow, h, one_pow]
  rw [pow_mul', pow_mul']
  linear_combination (-2 : R) * hk

/-- `q^k P_k = (q^k − 1)²`: the level pressure is a square up to the unit `q^k`. -/
theorem levelP_mul_pow (q qi : R) (h : q * qi = 1) (k : ℕ) :
    q ^ k * levelP q qi k = (q ^ k - 1) ^ 2 := by
  unfold levelP
  have hk : q ^ k * qi ^ k = 1 := by rw [← mul_pow, h, one_pow]
  linear_combination hk

end Levels

section QILP

open QOU.StandardModel.FixedStrandQILP

variable {n p : ℕ} {R : Type*} [Preorder R]

/-- **Fewer crossings wins at every Wick step.** For any action `S` (recomputed at step `k` or not), a
state with fewer crossings has smaller q-ILP cost. -/
theorem cost_lt_of_crossings_lt (S : State n p → R) (s t : State n p)
    (h : s.word.length < t.word.length) : cost S s < cost S t :=
  Prod.Lex.left _ _ h

/-- **Then fewer active pairs wins at every Wick step.** -/
theorem cost_lt_of_active_lt (S : State n p → R) (s t : State n p)
    (hc : s.word.length = t.word.length) (ha : s.active.card < t.active.card) : cost S s < cost S t := by
  unfold cost; rw [hc]
  exact Prod.Lex.right _ (Prod.Lex.left _ _ ha)

/-- **Only ties are reordered.** If `S` and `S'` (the action at two Wick steps) order `s` and `t`
differently, then `s` and `t` have the same number of crossings and the same number of active pairs. -/
theorem tie_of_order_change (S S' : State n p → R) (s t : State n p)
    (h1 : cost S s < cost S t) (h2 : ¬ cost S' s < cost S' t) :
    s.word.length = t.word.length ∧ s.active.card = t.active.card := by
  rcases lt_trichotomy s.word.length t.word.length with hc | hc | hc
  · exact absurd (cost_lt_of_crossings_lt S' s t hc) h2
  · refine ⟨hc, ?_⟩
    rcases lt_trichotomy s.active.card t.active.card with ha | ha | ha
    · exact absurd (cost_lt_of_active_lt S' s t hc ha) h2
    · exact ha
    · exact absurd h1 (lt_asymm (cost_lt_of_active_lt S t s hc.symm ha))
  · exact absurd h1 (lt_asymm (cost_lt_of_crossings_lt S t s hc))

end QILP

section Thermal

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- **Thermal steps always need recomputation across different weights.** For a unit `q : Kˣ` with
`1 < (q : K)` and the Wick step `u = (q ^ 2)⁻¹`, the factor `u ^ d` with `d ≠ 0` is not `1`, so by
`edge_step_eq_iff` a nonzero edge between components of different Reeb weight changes at every Wick
step. -/
theorem thermal_factor_ne_one (q : Kˣ) (hq : (1 : K) < q) (d : ℤ) (hd : d ≠ 0) :
    (((q ^ 2)⁻¹ ^ d : Kˣ) : K) ≠ 1 := by
  have hq2 : (1 : K) < ((q ^ 2 : Kˣ) : K) := by
    rw [Units.val_pow_eq_pow_val]
    exact one_lt_pow₀ hq two_ne_zero
  have hpow : ∀ k : ℕ, k ≠ 0 → ((q ^ 2 : Kˣ) ^ k : Kˣ) ≠ 1 := by
    intro k hk heq
    have hlt : (1 : K) < (((q ^ 2 : Kˣ) ^ k : Kˣ) : K) := by
      rw [Units.val_pow_eq_pow_val]
      exact one_lt_pow₀ hq2 hk
    rw [heq, Units.val_one] at hlt
    exact lt_irrefl 1 hlt
  intro h
  have hu : ((q ^ 2)⁻¹ : Kˣ) ^ d = 1 := Units.ext h
  cases d with
  | ofNat k =>
    have hk : k ≠ 0 := fun h0 => hd (by simp [h0])
    change ((q ^ 2)⁻¹ : Kˣ) ^ (k : ℤ) = 1 at hu
    rw [zpow_natCast, inv_pow, inv_eq_one] at hu
    exact hpow k hk hu
  | negSucc k =>
    rw [zpow_negSucc, inv_pow, inv_inv] at hu
    exact hpow (k + 1) (Nat.succ_ne_zero k) hu

end Thermal

section Elimination

open Polynomial QOU.PreTranscription.ConfinementConeILP

variable {α β : Type*}

/-- **Eliminating one level is composition of partition functions.** States of two levels: an outer
state `a ∈ A` and, over it, inner states `T a`, with additive cost `c₁ a + c₂ a b`. The partition
function of the whole is the sum over outer states of `X^{c₁ a}` times the inner partition function.
Recursively, eliminating ring by ring computes the same `Z` as eliminating all at once. -/
theorem partitionFn_sigma (A : Finset α) (T : α → Finset β) (c₁ : α → ℕ) (c₂ : α → β → ℕ) :
    partitionFn (A.sigma T) (fun x => c₁ x.1 + c₂ x.1 x.2)
      = ∑ a ∈ A, X ^ c₁ a * partitionFn (T a) (c₂ a) := by
  unfold partitionFn
  rw [Finset.sum_sigma]
  refine Finset.sum_congr rfl fun a _ => ?_
  rw [Finset.mul_sum]
  refine Finset.sum_congr rfl fun b _ => ?_
  rw [pow_add]

/-- Adding a constant commutes with the minimum over a finite set, in `WithTop ℕ` (the empty
minimum is `⊤`, and `a + ⊤ = ⊤`). -/
theorem inf_const_add [DecidableEq β] (T : Finset β) (a : ℕ) (g : β → ℕ) :
    T.inf (fun b => ((a + g b : ℕ) : WithTop ℕ)) = (a : WithTop ℕ) + T.inf (fun b => (g b : WithTop ℕ)) := by
  induction T using Finset.induction_on with
  | empty => simp
  | insert b T hb ih =>
    rw [Finset.inf_insert, Finset.inf_insert, ih, Nat.cast_add]
    exact min_add_add_left _ _ _

/-- **Bellman: eliminating one level is exact in the min-plus semiring.** The least cost over all
two-level states is the least, over outer states, of the outer cost plus the least inner cost. No
convexity is used: this is dynamic programming, the crystal limit (`X → 0`, trailing degree) of
`partitionFn_sigma`. Recursively, the inward walk that eliminates ring by ring ends at the exact
integer optimum. -/
theorem min_sigma [DecidableEq β] (A : Finset α) (T : α → Finset β) (c₁ : α → ℕ) (c₂ : α → β → ℕ) :
    (A.sigma T).inf (fun x => ((c₁ x.1 + c₂ x.1 x.2 : ℕ) : WithTop ℕ))
      = A.inf (fun a => (c₁ a : WithTop ℕ) + (T a).inf (fun b => (c₂ a b : WithTop ℕ))) := by
  rw [Finset.inf_sigma]
  exact Finset.inf_congr rfl fun a _ => inf_const_add (T a) (c₁ a) (c₂ a)

/-- **Product feasible sets split.** When the feasible set is a product, the optimum is the sum of
the per-factor optima. This is the shape of the reading-3 feasible set (probe
`qilp_lnat_convexity`: `{3,6}³ × M`, 40 states), where elimination is exact even though the set
fails discrete midpoint convexity. -/
theorem min_product [DecidableEq α] [DecidableEq β] (A : Finset α) (B : Finset β) (c₁ : α → ℕ) (c₂ : β → ℕ) :
    (A.sigma fun _ => B).inf (fun x => ((c₁ x.1 + c₂ x.2 : ℕ) : WithTop ℕ))
      = A.inf (fun a => (c₁ a : WithTop ℕ)) + B.inf (fun b => (c₂ b : WithTop ℕ)) := by
  rw [min_sigma (c₂ := fun _ b => c₂ b)]
  induction A using Finset.induction_on with
  | empty => simp
  | insert a A ha ih =>
    rw [Finset.inf_insert, Finset.inf_insert, ih]
    exact min_add_add_right _ _ _

end Elimination

section Conjectures

/-- **Open (gap 2): the walk's end point is a tetrahedral folding.** On a feasible set `S` with
cost `c`, a state minimises the cost exactly when it is a folded state. The predicate `folded` is
left abstract: the corpus has the q-tetrahedron fold chain (`QTetFoldRibbon`) and the Kennelly
star–mesh identities (`FacetStellarCotan`), but no theorem that ties the minimum of the q-ILP cost
to a folding. The literature link that would supply it (star–triangle / Y–Δ moves as 2–3 Pachner
moves, Kashaev's tetrahedron equation) is recorded in the audit. No instance is given. -/
class WalkFoldingAgreement {σ : Type*} (S : Finset σ) (c : σ → ℕ) (folded : σ → Prop) : Prop where
  agree : ∀ s ∈ S, ((∀ t ∈ S, c s ≤ c t) ↔ folded s)

end Conjectures

end QOU.FluidDynamics.WickStepPressure

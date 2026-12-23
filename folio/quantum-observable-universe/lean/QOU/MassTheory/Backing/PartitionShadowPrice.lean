import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Data.Fin.VecNotation
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity

/-!
# Backing for `prop:partition-shadow-prices`: the duals of the partition-indexed program

The partition-indexed program has one variable `x_λ` and one Frobenius constraint per block:
minimise `Σ_λ g_λ x_λ` subject to `Σ_λ x_λ = N` and `g_λ x_λ ≥ 0`, where `g_λ = w_λ / d_λ ≥ 0`.
Its dual maximises `N u₀` over `u₀` and prices `u_λ ≥ 0` subject to `u₀ + g_λ u_λ ≤ g_λ` when the
variables are required to be nonnegative (`Feasible`), and `u₀ + g_λ u_λ = g_λ` when they are free
(`FeasibleEq`). This file finds every optimal dual point of both forms, for any finite index set
and any weights, over an ordered commutative ring.

* In the nonnegative form the optimal value is the least weight `g_{i₀}`, and all prices equal to
  zero is always optimal (`zero_price_optimal`): the Frobenius constraints are redundant there. The
  optimal prices are exactly those with `g_λ u_λ ≤ g_λ - g_{i₀}` (`optimal_iff`), so they are not
  determined by the program as soon as one weight exceeds the least one.
* In the free form the optimal prices satisfy `g_λ u_λ = g_λ - g_{i₀}` (`optimalEq_iff`). They are
  unique on blocks of nonzero weight, are at most one there, and vanish on a block of least nonzero
  weight.
* In both forms every optimal price on a block of nonzero weight is at most one (`price_le_one`).
  The volume, surface, asymmetry and pairing coefficients `2[2][7]`, `2[4]²`, `3[2][7]`, `[3][7]`
  of the `q`-integer mass formula exceed one at every `q > 0` (`one_lt_coefficients`), so none of
  them is such a price (`coefficient_not_price`).
* In both forms the optimal set does not mention `N`, so it is the same for every positive target
  (`optimal_target_independent`, `optimalEq_target_independent`).

No other datum enters the program, so for a fixed index set and fixed weights its prices are fixed.

-- Ref: [leitner2026] quantum-observable-universe/mass-archimedean-realisation/partition-shadow-prices.md
-/

set_option autoImplicit false

namespace QOU.MassTheory.Backing.PartitionShadowPrice

variable {ι R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- Dual feasibility when the primal variables are nonnegative. -/
def Feasible (g : ι → R) (u₀ : R) (u : ι → R) : Prop :=
  (∀ i, 0 ≤ u i) ∧ ∀ i, u₀ + g i * u i ≤ g i

/-- Dual feasibility when the primal variables are free. -/
def FeasibleEq (g : ι → R) (u₀ : R) (u : ι → R) : Prop :=
  (∀ i, 0 ≤ u i) ∧ ∀ i, u₀ + g i * u i = g i

/-- `(u₀, u)` maximises `N u₀` among the points allowed by `P`. -/
def Optimal (P : R → (ι → R) → Prop) (N u₀ : R) (u : ι → R) : Prop :=
  P u₀ u ∧ ∀ v₀ v, P v₀ v → N * v₀ ≤ N * u₀

omit [IsStrictOrderedRing R] in
/-- A point feasible for the free form is feasible for the nonnegative form. -/
theorem FeasibleEq.feasible {g : ι → R} {u₀ : R} {u : ι → R} (h : FeasibleEq g u₀ u) :
    Feasible g u₀ u := ⟨h.1, fun i => (h.2 i).le⟩

/-- A feasible `u₀` is at most every weight. -/
theorem Feasible.le_weight {g : ι → R} (hg : ∀ i, 0 ≤ g i) {u₀ : R} {u : ι → R}
    (h : Feasible g u₀ u) (i : ι) : u₀ ≤ g i := by
  have h1 := h.2 i
  have h2 := mul_nonneg (hg i) (h.1 i)
  linarith

variable {g : ι → R} (hg : ∀ i, 0 ≤ g i) {i₀ : ι} (hmin : ∀ i, g i₀ ≤ g i) {N : R} (hN : 0 < N)

omit [IsStrictOrderedRing R] in
include hmin in
/-- Zero prices are feasible, with `u₀` the least weight. -/
theorem feasible_zero : Feasible g (g i₀) (fun _ => 0) :=
  ⟨fun _ => le_rfl, fun i => by simpa using hmin i⟩

include hg hmin hN in
/-- **All optimal points, nonnegative form.** -/
theorem optimal_iff {u₀ : R} {u : ι → R} :
    Optimal (Feasible g) N u₀ u ↔
      u₀ = g i₀ ∧ ∀ i, 0 ≤ u i ∧ g i * u i ≤ g i - g i₀ := by
  constructor
  · rintro ⟨hf, hopt⟩
    have h1 := le_of_mul_le_mul_left (hopt _ _ (feasible_zero hmin)) hN
    have h0 : u₀ = g i₀ := le_antisymm (hf.le_weight hg i₀) h1
    exact ⟨h0, fun i => ⟨hf.1 i, by have := hf.2 i; rw [h0] at this; linarith⟩⟩
  · rintro ⟨rfl, h⟩
    exact ⟨⟨fun i => (h i).1, fun i => by linarith [(h i).2]⟩,
      fun v₀ v hv => mul_le_mul_of_nonneg_left (hv.le_weight hg i₀) hN.le⟩

include hg hmin hN in
/-- **Zero prices are always optimal** in the nonnegative form. -/
theorem zero_price_optimal : Optimal (Feasible g) N (g i₀) (fun _ => 0) :=
  (optimal_iff hg hmin hN).mpr ⟨rfl, fun i => ⟨le_rfl, by simpa using hmin i⟩⟩

include hg hmin hN in
/-- If some weight vanishes, the prices `1` on every block are optimal too, so the program does not
determine a price. -/
theorem one_price_optimal (h0 : g i₀ = 0) : Optimal (Feasible g) N 0 (fun _ => 1) :=
  (optimal_iff hg hmin hN).mpr ⟨h0.symm, fun i => ⟨zero_le_one, by simp [h0]⟩⟩

include hg hmin in
/-- The optimal set of the nonnegative form is the same for all positive targets. -/
theorem optimal_target_independent {N' : R} (hN : 0 < N) (hN' : 0 < N') {u₀ : R} {u : ι → R} :
    Optimal (Feasible g) N u₀ u ↔ Optimal (Feasible g) N' u₀ u := by
  rw [optimal_iff hg hmin hN, optimal_iff hg hmin hN']

include hg hN in
/-- **All optimal points, free form**, given one feasible point at the least weight, that is a
solution `p` of `g_λ p_λ = g_λ - g_{i₀}`. -/
theorem optimalEq_iff {p : ι → R} (hp0 : ∀ i, 0 ≤ p i) (hp : ∀ i, g i * p i = g i - g i₀)
    {u₀ : R} {u : ι → R} :
    Optimal (FeasibleEq g) N u₀ u ↔
      u₀ = g i₀ ∧ ∀ i, 0 ≤ u i ∧ g i * u i = g i - g i₀ := by
  constructor
  · rintro ⟨hf, hopt⟩
    have h1 := le_of_mul_le_mul_left
      (hopt (g i₀) p ⟨hp0, fun i => by rw [hp i]; ring⟩) hN
    have h0 : u₀ = g i₀ := le_antisymm (hf.feasible.le_weight hg i₀) h1
    exact ⟨h0, fun i => ⟨hf.1 i, by have := hf.2 i; rw [h0] at this; linarith⟩⟩
  · rintro ⟨rfl, h⟩
    exact ⟨⟨fun i => (h i).1, fun i => by linarith [(h i).2]⟩,
      fun v₀ v hv => mul_le_mul_of_nonneg_left (hv.feasible.le_weight hg i₀) hN.le⟩

include hg in
/-- The optimal set of the free form is the same for all positive targets. -/
theorem optimalEq_target_independent {p : ι → R} (hp0 : ∀ i, 0 ≤ p i)
    (hp : ∀ i, g i * p i = g i - g i₀) {N' : R} (hN : 0 < N) (hN' : 0 < N')
    {u₀ : R} {u : ι → R} :
    Optimal (FeasibleEq g) N u₀ u ↔ Optimal (FeasibleEq g) N' u₀ u := by
  rw [optimalEq_iff hg hN hp0 hp, optimalEq_iff hg hN' hp0 hp]

include hg hN in
/-- In the free form, two optimal points have the same price on every block of nonzero weight, and
that price lies between `0` and `1`; it is `0` on the block of least weight if that is nonzero. -/
theorem optimalEq_price {p : ι → R} (hp0 : ∀ i, 0 ≤ p i) (hp : ∀ i, g i * p i = g i - g i₀)
    {u₀ : R} {u : ι → R} (h : Optimal (FeasibleEq g) N u₀ u) {i : ι} (hi : g i ≠ 0) :
    u i = p i ∧ u i ≤ 1 ∧ (g i = g i₀ → u i = 0) := by
  have hu := ((optimalEq_iff hg hN hp0 hp).mp h).2 i
  have hpos : 0 < g i := lt_of_le_of_ne (hg i) (Ne.symm hi)
  refine ⟨mul_left_cancel₀ hi (hu.2.trans (hp i).symm), ?_, fun he => ?_⟩
  · refine le_of_mul_le_mul_left (a := g i) ?_ hpos
    rw [hu.2, mul_one]
    linarith [hg i₀]
  · have := hu.2
    rw [he, sub_self, ← he] at this
    exact (mul_eq_zero.mp this).resolve_left hi

include hg hmin hN in
/-- **An optimal price on a block of nonzero weight is at most one**, in the nonnegative form and
hence, by `optimalEq_price`, in both. -/
theorem price_le_one {u₀ : R} {u : ι → R} (h : Optimal (Feasible g) N u₀ u) {i : ι}
    (hi : g i ≠ 0) : u i ≤ 1 := by
  have hu := ((optimal_iff hg hmin hN).mp h).2 i
  refine le_of_mul_le_mul_left (a := g i) ?_ (lt_of_le_of_ne (hg i) (Ne.symm hi))
  rw [mul_one]
  linarith [hu.2, hg i₀]

/-- The balanced quantum integer `[n]_q = Σ_{i<n} q^i q^{-(n-1-i)}`, with `qi` for `q⁻¹`. -/
def qn (q qi : R) (n : ℕ) : R := ∑ i ∈ Finset.range n, q ^ i * qi ^ (n - 1 - i)

/-- The volume, surface, asymmetry and pairing coefficients of the `q`-integer mass formula, in
units of `m_e`: `2[2][7]`, `2[4]²`, `3[2][7]`, `[3][7]`. -/
def coefficients (q qi : R) : Fin 4 → R :=
  ![2 * qn q qi 2 * qn q qi 7, 2 * qn q qi 4 ^ 2, 3 * qn q qi 2 * qn q qi 7,
    qn q qi 3 * qn q qi 7]

/-- Each of the four coefficients exceeds one at every `q > 0`. -/
theorem one_lt_coefficients {q qi : R} (hq : 0 < q) (hqi : q * qi = 1) (k : Fin 4) :
    1 < coefficients q qi k := by
  have hqi0 : 0 < qi := (mul_pos_iff_of_pos_left hq).mp (hqi ▸ one_pos)
  have hterm : ∀ i j, 0 < q ^ i * qi ^ j := fun i j => mul_pos (pow_pos hq i) (pow_pos hqi0 j)
  have h2 : 2 ≤ qn q qi 2 := by
    have h : qn q qi 2 = qi + q := by simp [qn, Finset.sum_range_succ]
    have h1 : (qi + q) ^ 2 = (q - qi) ^ 2 + 4 := by linear_combination 4 * hqi
    rw [h]
    nlinarith [sq_nonneg (q - qi)]
  have hmid : ∀ i, q ^ i * qi ^ i = 1 := fun i => by rw [← mul_pow, hqi, one_pow]
  have h7 : 1 ≤ qn q qi 7 := by
    have h := Finset.single_le_sum (f := fun i => q ^ i * qi ^ (7 - 1 - i))
      (fun i _ => (hterm i _).le) (Finset.mem_range.mpr (by norm_num : 3 < 7))
    exact (hmid 3).symm.le.trans h
  have h3 : 2 ≤ qn q qi 3 := by
    have h : qn q qi 3 = qi ^ 2 + q * qi + q ^ 2 := by simp [qn, Finset.sum_range_succ]
    rw [h]
    nlinarith [sq_nonneg (q - qi)]
  have h4 : 2 ≤ qn q qi 4 := by
    have h : qn q qi 4 = qn q qi 2 + (qi ^ 3 + q ^ 3) := by
      simp only [qn, Finset.sum_range_succ, Finset.sum_range_zero]
      norm_num
      linear_combination (qi + q) * hqi
    rw [h]
    linarith [pow_pos hq 3, pow_pos hqi0 3]
  fin_cases k <;> simp only [coefficients] <;> simp <;> nlinarith

include hg hmin hN in
/-- **None of the four coefficients is a shadow price** on a block of nonzero weight, in the
nonnegative form, for any set of blocks and any weights `g ≥ 0`. -/
theorem coefficient_not_price {u₀ : R} {u : ι → R} (h : Optimal (Feasible g) N u₀ u) {i : ι}
    (hi : g i ≠ 0) {q qi : R} (hq : 0 < q) (hqi : q * qi = 1) (k : Fin 4) :
    u i ≠ coefficients q qi k := fun he =>
  absurd (price_le_one hg hmin hN h hi) (not_le.mpr (he ▸ one_lt_coefficients hq hqi k))

include hg hN in
/-- The same in the free form. -/
theorem coefficient_not_priceEq {p : ι → R} (hp0 : ∀ i, 0 ≤ p i)
    (hp : ∀ i, g i * p i = g i - g i₀) {u₀ : R} {u : ι → R}
    (h : Optimal (FeasibleEq g) N u₀ u) {i : ι} (hi : g i ≠ 0) {q qi : R} (hq : 0 < q)
    (hqi : q * qi = 1) (k : Fin 4) : u i ≠ coefficients q qi k := fun he =>
  absurd (optimalEq_price hg hN hp0 hp h hi).2.1 (not_le.mpr (he ▸ one_lt_coefficients hq hqi k))

variable [Fintype ι]

include hmin hN in
/-- **The Frobenius constraints are redundant** in the nonnegative form: every `x ≥ 0` with
`Σ x_λ = N` has `Σ g_λ x_λ ≥ N g_{i₀}`, with no use of `g_λ x_λ ≥ 0`, and the bound is attained at a
point where those constraints hold. -/
theorem primal_value [DecidableEq ι] (hg : ∀ i, 0 ≤ g i) :
    (∀ x : ι → R, (∀ i, 0 ≤ x i) → ∑ i, x i = N → N * g i₀ ≤ ∑ i, g i * x i) ∧
    ∃ x : ι → R, (∀ i, 0 ≤ x i) ∧ (∀ i, 0 ≤ g i * x i) ∧ ∑ i, x i = N ∧
      ∑ i, g i * x i = N * g i₀ := by
  refine ⟨fun x hx hs => ?_, fun i => if i = i₀ then N else 0, ?_, ?_, ?_, ?_⟩
  · rw [← hs, Finset.sum_mul]
    exact Finset.sum_le_sum fun i _ => by
      rw [mul_comm]; exact mul_le_mul_of_nonneg_right (hmin i) (hx i)
  · intro i; dsimp only; split_ifs <;> simp [hN.le]
  · intro i; dsimp only; split_ifs <;> simp [mul_nonneg (hg _) hN.le]
  · simp
  · simp [mul_comm]

include hmin in
/-- **`prop:partition-shadow-prices`.** (1) The optimal points and the primal value when `x ≥ 0`;
(2) the optimal points when `x` is free, given a solution `p ≥ 0` of `g_λ p_λ = g_λ - g_{i₀}`;
(3) in both forms the optimal set does not depend on the target, and a price on a block of nonzero
weight is at most one; (4) at every `q > 0` none of the four coefficients is such a price. -/
theorem partition_shadow_prices [DecidableEq ι] (hg : ∀ i, 0 ≤ g i) {p : ι → R}
    (hp0 : ∀ i, 0 ≤ p i) (hp : ∀ i, g i * p i = g i - g i₀) {q qi : R} (hq : 0 < q)
    (hqi : q * qi = 1) :
    (∀ N : R, 0 < N →
      (∀ u₀ u, Optimal (Feasible g) N u₀ u ↔ u₀ = g i₀ ∧ ∀ i, 0 ≤ u i ∧ g i * u i ≤ g i - g i₀) ∧
      Optimal (Feasible g) N (g i₀) (fun _ => 0) ∧
      (∀ x : ι → R, (∀ i, 0 ≤ x i) → ∑ i, x i = N → N * g i₀ ≤ ∑ i, g i * x i) ∧
      ∃ x : ι → R, (∀ i, 0 ≤ x i) ∧ (∀ i, 0 ≤ g i * x i) ∧ ∑ i, x i = N ∧
        ∑ i, g i * x i = N * g i₀) ∧
    (∀ N : R, 0 < N → ∀ u₀ u,
      (Optimal (FeasibleEq g) N u₀ u ↔ u₀ = g i₀ ∧ ∀ i, 0 ≤ u i ∧ g i * u i = g i - g i₀) ∧
      (Optimal (FeasibleEq g) N u₀ u → ∀ i, g i ≠ 0 →
        u i = p i ∧ (g i = g i₀ → u i = 0))) ∧
    (∀ N N' : R, 0 < N → 0 < N' → ∀ u₀ u,
      (Optimal (Feasible g) N u₀ u ↔ Optimal (Feasible g) N' u₀ u) ∧
      (Optimal (FeasibleEq g) N u₀ u ↔ Optimal (FeasibleEq g) N' u₀ u)) ∧
    ∀ N : R, 0 < N → ∀ u₀ u, Optimal (Feasible g) N u₀ u ∨ Optimal (FeasibleEq g) N u₀ u →
      ∀ i, g i ≠ 0 → u i ≤ 1 ∧ ∀ k, 1 < coefficients q qi k ∧ u i ≠ coefficients q qi k := by
  refine ⟨fun N hN => ⟨fun _ _ => optimal_iff hg hmin hN, zero_price_optimal hg hmin hN,
      primal_value hmin hN hg⟩,
    fun N hN u₀ u => ⟨optimalEq_iff hg hN hp0 hp, fun h i hi => ?_⟩,
    fun N N' hN hN' u₀ u => ⟨optimal_target_independent hg hmin hN hN',
      optimalEq_target_independent hg hp0 hp hN hN'⟩,
    fun N hN u₀ u h i hi => ?_⟩
  · have h1 := optimalEq_price hg hN hp0 hp h hi
    exact ⟨h1.1, h1.2.2⟩
  · have h1 : u i ≤ 1 := h.elim (fun h => price_le_one hg hmin hN h hi)
      fun h => (optimalEq_price hg hN hp0 hp h hi).2.1
    exact ⟨h1, fun k => ⟨one_lt_coefficients hq hqi k,
      (h1.trans_lt (one_lt_coefficients hq hqi k)).ne⟩⟩

end QOU.MassTheory.Backing.PartitionShadowPrice

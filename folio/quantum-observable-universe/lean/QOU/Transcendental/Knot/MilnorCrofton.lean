import QOU.Transcendental.Knot.MilnorCrofton.LinearOfAdditive
import Mathlib.MeasureTheory.Measure.Haar.InnerProductSpace
import Mathlib.MeasureTheory.Measure.Lebesgue.EqHaar
import QOU.Transcendental.Knot.FenchelPolygon

/-!
# Milnor's bound for closed polygons: total curvature is at least `2π` times the crookedness

The second step towards Milnor's total-curvature bridge (`prop:milnor-total-curvature-bridge`,
Milnor 1950). For a closed polygon `P` and a direction `u`, count the vertices at which the
height `⟪u, ·⟫` has a local maximum. The **crookedness** `μ(P)` is the least such count over
generic directions. Milnor's inequality for polygons is

    κ(P) ≥ 2π · μ(P),

with `κ(P)` the total curvature, the sum of the turning angles. It is stated as
`two_pi_mul_le_totalCurv`: if every generic height function has at least `μ` local maxima, then
`κ(P) ≥ 2πμ`; the crookedness is the largest such `μ`.
The bridge number of a knot type is the least crookedness of its representatives, so this is the
lower half of `inf κ = 2π b(L)` for polygonal representatives.

## Proof (Crofton's formula, by measure)

Work in a finite-dimensional real inner product space `V` with its volume, and average over the
unit ball `B` instead of the unit sphere: every set used is a cone, so the two averages agree.

1. **Lunes.** Vertex `p_{i+1}` is a local maximum for `u` exactly when `⟪u, e_i⟫ > 0` and
   `⟪u, e_{i+1}⟫ < 0`, where `e_i = p_{i+1} - p_i`. That set of `u` is the lune
   `lune e_i e_{i+1}`.
2. **A lune has volume proportional to its angle** (`luneVol_eq`):
   `vol (B ∩ lune x y) = ∠(x, y)/(2π) · vol B`. In the plane of `x, y`, put
   `F(t) = vol (B ∩ lune e₁ (cos t e₁ + sin t e₂))`. Splitting a lune along an intermediate ray
   (`luneF_add`, up to a null hyperplane) and rotating in the plane (a linear isometry, so
   volume-preserving) make `F` additive on `[0, π]`; it is nonnegative, hence monotone, hence
   linear (`linear_of_additive`). And `F(π)` is the volume of a half-ball, `vol B / 2`, by the
   symmetry `u ↦ -u`.
3. **Counting.** Integrating the number of local maxima over `B` gives
   `Σ_i vol (B ∩ lune e_i e_{i+1}) = κ/(2π) · vol B`. Off a null set (finitely many
   hyperplanes) every direction is generic and has at least `μ(P)` maxima, so the integral is at
   least `μ(P) · vol B`. Dividing by `vol B > 0` gives the inequality.

## Scope

Proved: `κ(P) ≥ 2π μ(P)` for every closed polygon with distinct consecutive vertices, in any
finite-dimensional real inner product space of positive dimension. Not proved, and cited
(Milnor 1950): that the bridge number of a knot type equals the least crookedness of its
representatives, the passage from polygons to smooth curves, and the upper bound
`inf κ ≤ 2π b(L)`. A link is not covered: the same Crofton count applies
verbatim to a disjoint union of closed polygons, but that is not formalised here.

## Base ring

`ℝ` and Lebesgue measure. No measured value enters.

-- Ref: [milnor1950] J. Milnor, On the total curvature of knots, Ann. of Math. 52 (1950) 248–257.

This file is split into a chain under `MilnorCrofton/` (strangler ratchet
`transcendental-per-theorem`): each chain module carries one archimedean step. This root
holds the declarations other ratchets count and the ones on their dependency paths; the steps after it import it, so import the chain end for the whole file.
Names and namespaces are unchanged.

-/

namespace QOU.Transcendental.Knot.MilnorCrofton
open MeasureTheory InnerProductGeometry Real
open QOU.Transcendental.Knot.FenchelPolygon
variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
local notation "⟪" x ", " y "⟫" => inner ℝ x y

theorem lune_self (x : V) : lune x x = ∅ := by
  ext u; simp only [lune, Set.mem_setOf_eq, Set.mem_empty_iff_false, iff_false, not_and, not_lt]
  intro h; exact h.le

theorem lune_neg (x : V) : lune x (-x) = {u | 0 < ⟪u, x⟫} := by
  ext u; simp [lune, inner_neg_right]

theorem lune_smul_left {r : ℝ} (hr : 0 < r) (x y : V) : lune (r • x) y = lune x y := by
  ext u; simp only [lune, Set.mem_setOf_eq, inner_smul_right]
  constructor
  · rintro ⟨h1, h2⟩; exact ⟨pos_of_mul_pos_right h1 hr.le, h2⟩
  · rintro ⟨h1, h2⟩; exact ⟨mul_pos hr h1, h2⟩

theorem lune_smul_right {r : ℝ} (hr : 0 < r) (x y : V) : lune x (r • y) = lune x y := by
  ext u; simp only [lune, Set.mem_setOf_eq, inner_smul_right]
  constructor
  · rintro ⟨h1, h2⟩; exact ⟨h1, neg_of_mul_neg_right h2 hr.le⟩
  · rintro ⟨h1, h2⟩; exact ⟨h1, mul_neg_of_pos_of_neg hr h2⟩
section Volume
variable [FiniteDimensional ℝ V] [MeasurableSpace V] [BorelSpace V]

omit [FiniteDimensional ℝ V] [MeasurableSpace V] [BorelSpace V] in
theorem preimage_ball1 (f : V ≃ₗᵢ[ℝ] V) : f ⁻¹' (ball1 : Set V) = ball1 := by
  ext u; simp [Metric.mem_ball, dist_zero_right]
end Volume
section Crofton
variable [FiniteDimensional ℝ V] [MeasurableSpace V] [BorelSpace V]
variable {n : ℕ}

theorem ae_generic (p : Fin n → V) (he : ∀ i, edge p i ≠ 0) :
    ∀ᵐ u ∂(volume : Measure V), Generic p u := by
  unfold Generic
  rw [ae_all_iff]
  intro i
  rw [ae_iff]
  simpa only [not_not] using volume_hyperplane (he i)

omit [FiniteDimensional ℝ V] [MeasurableSpace V] [BorelSpace V] in
theorem sum_indicator_eq_maxCount (p : Fin n → V) (u : V) :
    ∑ i, (lune (edge p i) (edge p (finRotate n i))).indicator (1 : V → ENNReal) u =
      (maxCount p u : ENNReal) := by
  simp only [maxCount, Set.indicator_apply, Pi.one_apply]
  rw [Finset.sum_boole]

omit [InnerProductSpace ℝ V] [FiniteDimensional ℝ V] [MeasurableSpace V] [BorelSpace V] in
theorem sum_edge (p : Fin n → V) : ∑ i, edge p i = 0 := by
  simp only [edge, Finset.sum_sub_distrib]
  rw [Equiv.sum_comp (finRotate n) p, sub_self]

open Fin.NatCast in
omit [FiniteDimensional ℝ V] [MeasurableSpace V] [BorelSpace V] in
/-- Every generic height function on a closed polygon has a local maximum. -/
theorem one_le_maxCount (p : Fin n → V) (hn : 0 < n) {u : V} (hu : Generic p u) :
    1 ≤ maxCount p u := by
  cases n with
  | zero => omega
  | succ m =>
  by_contra hlt
  have h0 : maxCount p u = 0 := by omega
  have hno : ∀ i, u ∉ lune (edge p i) (edge p (finRotate _ i)) := by
    intro i hi
    simp only [maxCount, Finset.card_eq_zero, Finset.filter_eq_empty_iff] at h0
    exact h0 (Finset.mem_univ i) hi
  have step : ∀ i, 0 < ⟪u, edge p i⟫ → 0 < ⟪u, edge p (finRotate _ i)⟫ := by
    intro i hi
    rcases (hu (finRotate _ i)).lt_or_gt with h | h
    · exact absurd ⟨hi, h⟩ (hno i)
    · exact h
  have hsum : ∑ i, ⟪u, edge p i⟫ = 0 := by rw [← inner_sum, sum_edge, inner_zero_right]
  obtain ⟨i, hi⟩ : ∃ i, 0 < ⟪u, edge p i⟫ := by
    by_contra h
    push_neg at h
    have : ∑ i, ⟪u, edge p i⟫ < 0 :=
      Finset.sum_neg (fun i _ => lt_of_le_of_ne (h i) (hu i)) Finset.univ_nonempty
    linarith
  have hall : ∀ k : ℕ, 0 < ⟪u, edge p (i + (k : Fin (m + 1)))⟫ := by
    intro k
    induction k with
    | zero => simpa using hi
    | succ k ih =>
      have := step _ ih
      rw [finRotate_succ_apply] at this
      rw [Nat.cast_succ, ← add_assoc]
      exact this
  have hpos : ∀ j, 0 < ⟪u, edge p j⟫ := fun j => by
    have := hall (j - i).val
    rwa [Fin.cast_val_eq_self, add_sub_cancel] at this
  have : 0 < ∑ i, ⟪u, edge p i⟫ := Finset.sum_pos (fun j _ => hpos j) Finset.univ_nonempty
  linarith
end Crofton
end QOU.Transcendental.Knot.MilnorCrofton

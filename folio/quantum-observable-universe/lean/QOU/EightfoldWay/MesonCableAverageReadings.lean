import QOU.MassTheory.CategoricalMassAtOne
import QOU.EightfoldWay.MesonFusionReadingNotSelected
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Tactic.Linarith

/-!
# Cabling and relabelling averages do not derive `m_K²/m_π² = [3]_q[4]_q`

Preregistered in `computations/eightfold_way/PREREGISTRATION_meson_cable_and_average.md`.

**Cable chain (reading C).** `ColourCableChart` (PR 13461) shows that gluing along an
`n`-strand cable multiplies the chart by `[n+1]` per interface after per-strand normalisation.
Read a meson as a quark piece and an antiquark piece glued along a cable of width set by its
half-sum, `R(X) = R_q · R_{q̄} · [h_X]`. The kaon and pion share the quark piece, with
`h_π = 3`, `h_K = 4`. Then `R(K) = [3][4] · R(π)` holds **iff** `R_{s̄} = [3]² · R_{d̄}`
(`cable_ratio_iff`): the cable supplies `[4]/[3]`, and the rest must come from an independent
strange piece. This is the same shape as the γγ and GMOR equivalences (audit §2, §4).

**Relabelling average (reading A).** On three strands the trace mass at `q = 1` is `2^c` with
`1 ≤ c ≤ 3` (`CategoricalMassAtOne.mass_at_one`), so it lies in `[2, 8]`
(`three_strand_mass_at_one_bounds`). A relabelling average with non-negative weights summing to
`1` stays in `[2, 8]` (`average_mem_two_eight`). Two such averages are never in ratio `12`, the
value of `[3][4]` at `q = 1` (`average_ratio_ne_twelve`).

**Cups and caps.** On the two-row representation `σ = q − e`, so both readings are already
cup–cap evaluations. Scope (a); no measured value enters.
-/

namespace QOU.EightfoldWay.MesonCableAverageReadings

open QOU.EightfoldWay.MesonFusionReadingNotSelected
open QOU.MassTheory.CategoricalMassAtOne

/-- **Cable chain:** with a shared quark piece and interface factors `[3]`, `[4]`, the kaon chart is
`[3][4]` times the pion chart iff the strange piece is `[3]²` times the down piece. -/
theorem cable_ratio_iff {R : Type*} [CommRing R] (t Rq Rs Rd : R)
    (hu : IsUnit (Rq * qn t 4)) :
    Rq * Rs * qn t 4 = qn t 3 * qn t 4 * (Rq * Rd * qn t 3) ↔ Rs = qn t 3 ^ 2 * Rd := by
  constructor
  · intro h
    have h' : (Rq * qn t 4) * Rs = (Rq * qn t 4) * (qn t 3 ^ 2 * Rd) := by
      linear_combination h
    exact hu.mul_left_cancel h'
  · intro h
    rw [h]
    ring

/-- On three strands the closure has between `1` and `3` components, so the trace mass at
`q = 1` lies in `[2, 8]`. -/
theorem three_strand_mass_at_one_bounds (π : Equiv.Perm (Fin 3)) :
    (2 : ℚ) ≤ 2 ^ Nat.card (Components π) ∧ (2 : ℚ) ^ Nat.card (Components π) ≤ 8 := by
  have hpos : 0 < Nat.card (Components π) := by
    haveI : Nonempty (Components π) := ⟨Quotient.mk _ (0 : Fin 3)⟩
    exact Nat.card_pos
  have hle : Nat.card (Components π) ≤ 3 := by
    have := Nat.card_le_card_of_surjective
      (Quotient.mk (MulAction.orbitRel (Subgroup.zpowers π) (Fin 3))) Quotient.mk_surjective
    simpa using this
  constructor
  · calc (2 : ℚ) = 2 ^ 1 := by norm_num
      _ ≤ 2 ^ Nat.card (Components π) := pow_le_pow_right₀ (by norm_num) hpos
  · calc (2 : ℚ) ^ Nat.card (Components π) ≤ 2 ^ 3 := pow_le_pow_right₀ (by norm_num) hle
      _ = 8 := by norm_num

/-- A weighted average with non-negative weights summing to `1` of values in `[2, 8]` lies in
`[2, 8]`. -/
theorem average_mem_two_eight {ι : Type*} (s : Finset ι) (w v : ι → ℚ)
    (hw : ∀ i ∈ s, 0 ≤ w i) (hsum : ∑ i ∈ s, w i = 1)
    (hv : ∀ i ∈ s, 2 ≤ v i ∧ v i ≤ 8) :
    2 ≤ ∑ i ∈ s, w i * v i ∧ ∑ i ∈ s, w i * v i ≤ 8 := by
  constructor
  · calc (2 : ℚ) = ∑ i ∈ s, w i * 2 := by rw [← Finset.sum_mul, hsum, one_mul]
      _ ≤ ∑ i ∈ s, w i * v i :=
        Finset.sum_le_sum fun i hi => mul_le_mul_of_nonneg_left (hv i hi).1 (hw i hi)
  · calc ∑ i ∈ s, w i * v i ≤ ∑ i ∈ s, w i * 8 :=
        Finset.sum_le_sum fun i hi => mul_le_mul_of_nonneg_left (hv i hi).2 (hw i hi)
      _ = 8 := by rw [← Finset.sum_mul, hsum, one_mul]

/-- Two values in `[2, 8]` are never in ratio `12`. -/
theorem average_ratio_ne_twelve (A B : ℚ) (hA : A ≤ 8) (hB : 2 ≤ B) : A ≠ 12 * B := by
  intro h; linarith

end QOU.EightfoldWay.MesonCableAverageReadings

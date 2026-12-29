/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
Audit: docs/audits/2026-12-23-muon-series-collapse.md
-/
import Mathlib.RingTheory.PowerSeries.Derivative
import Mathlib.RingTheory.PowerSeries.Inverse
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

/-!
# QOU.MassTheory.MuonSeriesCollapse — when do all higher terms of a volume readout cancel?

Let `−log Z = V/t + κ·log t + c + S(t)` with `S` a formal power series without constant term.
Its derivative readout in `t` is `(V − κ·t − t²·S')/t²`. In another chart `u = t·w(t)`, `w(0) = 1`,
the readout is exactly its leading term, `−d(−log Z)/du = V/u²` with nothing left over, if and
only if

  `(V − κ·X − X²·S')·w² = V·(w + X·w')`   in `R⟦X⟧`   (`Collapses`),

because `du/dt = w + t·w'`. No logarithm and no division is needed for this statement. Proved here:

* `logCoeff_eq_zero_of_collapses`: a collapse in any chart forces `κ = 0`;
* `exists_collapses`: if `κ = 0` and `V` is a unit, a collapsing chart exists, `V/u = V/t + c + S`;
* `exists_const_of_collapses`: over a torsion-free ring, every collapsing chart is that one, up to `c`;
* `collapse_hbar_chart`: if the collapsing chart is `ħ_q = 1 − e^{−t}`, then `12·s₁ = V` and
  `24·s₂ = 0`;
* `not_collapses_hbar_chart`: so a series with `(54·s₂)² = 1`, the two-loop value `±1/54` of the
  figure-eight knot, never collapses in the chart `ħ_q`.

The value `1/54` is a hypothesis taken from the literature; it is not proved here. No measured
value appears.
-/

namespace QOU.MassTheory.MuonSeriesCollapse

open PowerSeries

variable {R : Type*} [CommRing R]

/-- `derivativeFun` of a constant vanishes (`derivative_C` read through `derivativeFun`). -/
theorem derivativeFun_C' (r : R) : derivativeFun (C r : R⟦X⟧) = 0 := derivative_C

/-- `derivativeFun X = 1`. -/
theorem derivativeFun_X' : derivativeFun (X : R⟦X⟧) = 1 := derivative_X

/-- The readout of `V/t + κ·log t + c + S(t)` equals `V/u²` exactly in the chart `u = X·w`. -/
def Collapses (V κ : R) (S w : R⟦X⟧) : Prop :=
  (C V - C κ * X - X ^ 2 * derivativeFun S) * w ^ 2 = C V * (w + X * derivativeFun w)

/-- `V + c·X + X·S`, that is `t·(V/t + c + S(t))`. -/
noncomputable def primitive (V c : R) (S : R⟦X⟧) : R⟦X⟧ := C V + C c * X + X * S

/-- **The logarithmic term cannot be removed by a chart.** -/
theorem logCoeff_eq_zero_of_collapses {V κ : R} {S w : R⟦X⟧} (hw : constantCoeff w = 1)
    (h : Collapses V κ S w) : κ = 0 := by
  have h1 := congrArg (coeff 1) h
  have e : (C V - C κ * X - X ^ 2 * derivativeFun S) * w ^ 2
      = C V * w ^ 2 - X * (C κ * w ^ 2 + X * (derivativeFun S * w ^ 2)) := by ring
  have w0 : coeff 0 w = 1 := by simpa using hw
  have sq1 : coeff 1 (w ^ 2) = 2 * coeff 1 w := by
    rw [pow_two, coeff_mul, Finset.Nat.antidiagonal_succ]
    simp [hw]; ring
  have x1 (f : R⟦X⟧) : coeff 1 (X * f) = constantCoeff f := by
    simp
  have d0 : constantCoeff (derivativeFun w) = coeff 1 w := by
    have h := coeff_derivativeFun w 0
    simp only [coeff_zero_eq_constantCoeff_apply, zero_add, Nat.cast_zero, mul_one] at h
    exact h
  rw [e, map_sub, coeff_C_mul, sq1, coeff_C_mul, map_add, x1, x1, d0] at h1
  simp [hw] at h1
  linear_combination -h1

/-- `p − X·p' = V − X²·S'` for `p = V + c·X + X·S`. -/
theorem primitive_sub (V c : R) (S : R⟦X⟧) :
    primitive V c S - X * derivativeFun (primitive V c S) = C V - X ^ 2 * derivativeFun S := by
  unfold primitive
  simp only [derivativeFun_add, derivativeFun_mul, derivativeFun_C', smul_eq_mul]
  have hX : derivativeFun (X : R⟦X⟧) = 1 := derivativeFun_X'
  rw [hX]; ring

/-- **Without a logarithmic term a collapsing chart exists**, for every constant `c`. -/
theorem exists_collapses (V : Rˣ) (c : R) (S : R⟦X⟧) :
    ∃ w : R⟦X⟧, constantCoeff w = 1 ∧ w * primitive (V : R) c S = C (V : R) ∧
      Collapses (V : R) 0 S w := by
  have hp0 : constantCoeff (primitive (V : R) c S) = V := by simp [primitive]
  obtain ⟨w, hw⟩ : ∃ w, w * primitive (V : R) c S = C (V : R) :=
    ⟨C (V : R) * invOfUnit (primitive (V : R) c S) V, by
      rw [mul_assoc, mul_comm (invOfUnit _ _), mul_invOfUnit _ _ hp0, mul_one]⟩
  refine ⟨w, ?_, hw, ?_⟩
  · have := congrArg constantCoeff hw
    rw [map_mul, hp0, constantCoeff_C] at this
    exact V.isUnit.mul_right_cancel (by rw [this, one_mul])
  · have hd := congrArg derivativeFun hw
    rw [derivativeFun_mul, derivativeFun_C', smul_eq_mul, smul_eq_mul] at hd
    have hs := primitive_sub (V : R) c S
    unfold Collapses
    rw [map_zero, zero_mul, sub_zero, ← hs]
    linear_combination (w + X * derivativeFun w) * hw - X * w * hd

/-- **Uniqueness.** Over a torsion-free ring a collapsing chart satisfies `V/u = V/t + c + S(t)`
for some constant `c`. -/
theorem exists_const_of_collapses [IsAddTorsionFree R] {V : R} {S w : R⟦X⟧}
    (hw : constantCoeff w = 1) (h : Collapses V 0 S w) :
    ∃ c : R, w * primitive V c S = C V := by
  obtain ⟨v, hv⟩ : ∃ v, w * v = 1 := ⟨invOfUnit w 1, mul_invOfUnit w 1 (by simpa using hw)⟩
  have hd := congrArg derivativeFun hv
  have h1 : derivativeFun (1 : R⟦X⟧) = 0 := by exact derivativeFun_one
  rw [derivativeFun_mul, h1, smul_eq_mul, smul_eq_mul] at hd
  unfold Collapses at h
  rw [map_zero, zero_mul, sub_zero] at h
  -- `z = V·v − (V + X·S)` satisfies `z = X·z'`
  set z : R⟦X⟧ := C V * v - primitive V 0 S with hz
  have hz' : z = X * derivativeFun z := by
    have hs := primitive_sub V 0 S
    have hdz : derivativeFun z = C V * derivativeFun v - derivativeFun (primitive V 0 S) := by
      have : z + primitive V 0 S = C V * v := by rw [hz]; ring
      have := congrArg derivativeFun this
      rw [derivativeFun_add, derivativeFun_mul, derivativeFun_C', smul_eq_mul, smul_eq_mul] at this
      linear_combination this
    rw [hdz, hz]
    linear_combination (-(v ^ 2)) * h - hs - C V * X * v * hd
      + (C V * X * derivativeFun v - C V * v
          + (C V - X ^ 2 * derivativeFun S) * (w * v + 1)) * hv
  have hcoef : ∀ n, n ≠ 1 → coeff n z = 0 := by
    intro n hn
    have e := congrArg (coeff n) hz'
    cases n with
    | zero => simpa using e
    | succ m =>
      rw [coeff_succ_X_mul] at e
      erw [coeff_derivativeFun] at e
      have hm : m ≠ 0 := fun h => hn (by rw [h])
      have : m • coeff (m + 1) z = 0 := by
        rw [nsmul_eq_mul]; linear_combination -e
      exact (nsmul_eq_zero_iff_right hm).mp this
  refine ⟨coeff 1 z, ?_⟩
  have hzc : z = C (coeff 1 z) * X := by
    ext n
    rw [coeff_C_mul, coeff_X]
    split_ifs with hn
    · rw [hn, mul_one]
    · rw [hcoef n hn, mul_zero]
  have hp : primitive V (coeff 1 z) S = C V * v := by
    have : primitive V (coeff 1 z) S = primitive V 0 S + C (coeff 1 z) * X := by
      unfold primitive; rw [map_zero]; ring
    rw [this, ← hzc, hz]; ring
  rw [hp]
  linear_combination C V * hv

/-- **The chart `ħ_q = 1 − e^{−t}`.** Its first coefficients are `1, −1/2, 1/6, −1/24`, given here
without fractions. If the readout collapses in it, then `12·s₁ = V` and `24·s₂ = 0`. -/
theorem collapse_hbar_chart [IsAddTorsionFree R] {V : R} {S w : R⟦X⟧}
    (hS : constantCoeff S = 0) (w0 : constantCoeff w = 1) (w1 : 2 * coeff 1 w = -1)
    (w2 : 6 * coeff 2 w = 1) (w3 : 24 * coeff 3 w = -1) (h : Collapses V 0 S w) :
    12 * coeff 1 S = V ∧ 24 * coeff 2 S = 0 := by
  obtain ⟨c, hc⟩ := exists_const_of_collapses w0 h
  have p0 : coeff 0 (primitive V c S) = V := by simp [primitive]
  have p1 : coeff 1 (primitive V c S) = c := by
    have := coeff_succ_X_mul 0 S
    simp_all [primitive, coeff_C]
  have p2 : coeff 2 (primitive V c S) = coeff 1 S := by
    have := coeff_succ_X_mul 1 S
    simp_all [primitive, coeff_C]
  have p3 : coeff 3 (primitive V c S) = coeff 2 S := by
    have := coeff_succ_X_mul 2 S
    simp_all [primitive, coeff_C]
  have w0' : coeff 0 w = 1 := by simpa using w0
  have e1 := congrArg (coeff 1) hc
  have e2 := congrArg (coeff 2) hc
  have e3 := congrArg (coeff 3) hc
  rw [coeff_mul, Finset.Nat.sum_antidiagonal_eq_sum_range_succ_mk] at e1 e2 e3
  simp only [Finset.sum_range_succ, Finset.sum_range_zero, coeff_C, zero_add,
    Nat.sub_zero, Nat.sub_self, w0', p0, p1, p2, p3, one_mul,
    show (2 : ℕ) - 1 = 1 from rfl, show (3 : ℕ) - 1 = 2 from rfl] at e1 e2 e3
  norm_num at e1 e2 e3
  constructor
  · linear_combination 12 * e2 + 6 * e1 - (6 * c + 3 * V) * w1 - 2 * V * w2
  · linear_combination 24 * e3 + 12 * e2 + 2 * e1
      - (12 * coeff 1 S + 6 * c + V) * w1 - (4 * c + 2 * V) * w2 - V * w3

/-- **The figure-eight series does not collapse in `ħ_q`.** A two-loop coefficient `±1/54`,
written `(54·s₂)² = 1`, is incompatible with a collapse. -/
theorem not_collapses_hbar_chart [IsAddTorsionFree R] [Nontrivial R] {V : R} {S w : R⟦X⟧}
    (hS : constantCoeff S = 0) (w0 : constantCoeff w = 1) (w1 : 2 * coeff 1 w = -1)
    (w2 : 6 * coeff 2 w = 1) (w3 : 24 * coeff 3 w = -1) (h54 : (54 * coeff 2 S) ^ 2 = 1) :
    ¬ Collapses V 0 S w := by
  intro h
  have h2 := (collapse_hbar_chart hS w0 w1 w2 w3 h).2
  have h3 : (24 : ℕ) • coeff 2 S = 0 := by rw [nsmul_eq_mul]; exact_mod_cast h2
  have h4 : coeff 2 S = 0 := (nsmul_eq_zero_iff_right (n := 24) (by norm_num)).mp h3
  rw [h4] at h54
  simp at h54

end QOU.MassTheory.MuonSeriesCollapse

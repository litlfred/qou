/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Core.GaroufalidisWheeler.PeriodLattice
import Mathlib.Algebra.Polynomial.Reverse

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: parameters at exchanged periods and at `q⁻¹`

`exchangedParam` gives the parameters after exchange of the periods `1` and `τ`, over a commutative ring with
`u τ = 1`; `inverseParam` gives the parameters of the self-duality, `a ↦ q⁻¹ a`, `b ↦ q⁻² b`. Both keep a
point off the resonances. `pol_inv`: the coefficients of `Π (1 - cᵢ⁻¹ X)` are those of `Π (1 - cᵢ X)` in
reverse order, up to `Π (-cᵢ)`.

-- Ref: [garoufalidis-wheeler-modular] §3.2, Proposition 3.1.
-/
set_option linter.unusedSectionVars false

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

open QOU.QCalculus.GaroufalidisWheelerHypergeometric (Param InLattice)

/-- **Reversal**: the coefficients for the inverse parameters are those for the parameters, in reverse order. -/
theorem prodPoly_inv {R : Type*} [CommRing R] {ι : Type*} [Fintype ι] [DecidableEq ι] (c : ι → Rˣ) {s : ℕ} (hs : s ≤ Fintype.card ι) :
    (∏ i, -(c i : R)) * (prodPoly fun i => ((c i)⁻¹ : Rˣ).val).coeff (Fintype.card ι - s) = (prodPoly fun i => (c i : R)).coeff s := by
  have key : ∀ S : Finset ι, Polynomial.reflect S.card (∏ i ∈ S, (1 - Polynomial.C (c i : R) * Polynomial.X)) =
      ∏ i ∈ S, (Polynomial.C (-(c i : R)) * (1 - Polynomial.C ((c i)⁻¹ : Rˣ).val * Polynomial.X)) := fun S => by
    induction S using Finset.induction_on with
    | empty => simp
    | insert i S hi ih =>
      have h1 : (1 - Polynomial.C (c i : R) * Polynomial.X).natDegree ≤ 1 := by compute_degree
      have h2 : (∏ i ∈ S, (1 - Polynomial.C (c i : R) * Polynomial.X)).natDegree ≤ S.card := by
        refine (Polynomial.natDegree_prod_le _ _).trans ((Finset.sum_le_card_nsmul _ _ 1 fun i _ => ?_).trans (by simp))
        compute_degree
      rw [Finset.prod_insert hi, Finset.prod_insert hi, Finset.card_insert_of_notMem hi, add_comm, Polynomial.reflect_mul _ _ h1 h2, ih]
      congr 1
      have h3 : Polynomial.C (c i : R) * Polynomial.C ((c i)⁻¹ : Rˣ).val = 1 := by rw [← map_mul, Units.mul_inv, map_one]
      have h4 : Polynomial.reflect 1 (1 - Polynomial.C (c i : R) * Polynomial.X) = Polynomial.X - Polynomial.C (c i : R) := by
        rw [Polynomial.reflect_sub, Polynomial.reflect_C_mul, Polynomial.reflect_one_X, Polynomial.reflect_one]; simp
      rw [h4, map_neg]
      linear_combination -Polynomial.X * h3
  have h1 := congrArg (fun P => Polynomial.coeff P (Fintype.card ι - s)) (key Finset.univ)
  simp only [Finset.card_univ, Polynomial.coeff_reflect, Finset.prod_mul_distrib] at h1
  rw [← map_prod, Polynomial.coeff_C_mul, Polynomial.revAt_le (by omega), show Fintype.card ι - (Fintype.card ι - s) = s by omega] at h1
  exact h1.symm

section Ring

variable {R : Type*} [CommRing R] {n : ℕ} {τ u : R}

/-- the parameters after exchange of the two periods, for `u = 1/τ`, normalised so that `b₀ = q` -/
def exchangedParam (u : R) (p : RingParam R n) : RingParam R n := (fun i => u * p.1 i + u - 1, fun i => u * p.2 i + 2 * (u - 1))

/-- the parameters at `q⁻¹`: `a ↦ q⁻¹ a`, `b ↦ q⁻² b` -/
def inverseParam (τ : R) (p : RingParam R n) : RingParam R n := (fun i => p.1 i - τ, fun i => p.2 i - 2 * τ)

/-- the signs in the self-duality -/
def dualitySign (R : Type*) [CommRing R] (j : Fin (n + 1)) : R := if j = 0 then 1 else -1

theorem dualitySign_mul (j : Fin (n + 1)) : dualitySign R j * dualitySign R j = 1 := by unfold dualitySign; split_ifs <;> ring

theorem shiftA_exchangedParam (p : RingParam R n) (i : Fin (n + 1)) : shiftA (exchangedParam u p) i = u * shiftA p i + 2 * (u - 1) := by
  simp only [shiftA, exchangedParam]; ring

theorem shiftB_exchangedParam (h : u * τ = 1) (p : RingParam R n) (i : Fin (n + 1)) : shiftB u (exchangedParam u p) i = u * shiftB τ p i + 2 * (u - 1) := by
  refine Fin.cases ?_ (fun i => ?_) i
  · simp only [shiftB, Fin.cons_zero]; linear_combination -h
  · simp only [shiftB, exchangedParam, Fin.cons_succ]

theorem OffLattice.st {x y : R} (h : u * τ = 1) (hx : OffLattice x τ) (m k : ℤ) (hy : y = u * x + m + k * u) : OffLattice y u := fun m' k' hk => by
  refine hx (k' - k) (m' - m) ?_
  push_cast
  linear_combination τ * hk - τ * hy + (k' - k - x) * h

theorem RegularStrip.st {z : R} {p : RingParam R n} (h : u * τ = 1) (hr : RegularStrip z p τ) : RegularStrip (u * z) (QOU.QCalculus.GaroufalidisWheelerTheoremOneFour.exchangedParam u p) u := by
  have hd : ∀ i j, shiftA (QOU.QCalculus.GaroufalidisWheelerTheoremOneFour.exchangedParam u p) i - shiftB u (QOU.QCalculus.GaroufalidisWheelerTheoremOneFour.exchangedParam u p) j = u * (shiftA p i - shiftB τ p j) := fun i j => by rw [shiftA_exchangedParam, shiftB_exchangedParam h]; ring
  refine ⟨⟨fun i => ?_, fun i => ?_, fun i j => ?_, fun i j hij => ?_⟩, ?_, ?_⟩
  · exact OffLattice.st h (hr.nr.al i) (-1) 1 (by simp only [QOU.QCalculus.GaroufalidisWheelerTheoremOneFour.exchangedParam]; push_cast; ring)
  · exact OffLattice.st h (hr.nr.bl i) (-2) 2 (by simp only [QOU.QCalculus.GaroufalidisWheelerTheoremOneFour.exchangedParam]; push_cast; ring)
  · exact OffLattice.st h (hr.nr.ab i j) 0 0 (by rw [hd]; push_cast; ring)
  · exact OffLattice.st h (hr.nr.bb i j hij) 0 0 (by rw [shiftB_exchangedParam h, shiftB_exchangedParam h]; push_cast; ring)
  · exact OffLattice.st h hr.zl 0 0 (by push_cast; ring)
  · exact OffLattice.st h hr.s 0 0 (by simp only [secondForm, hd]; rw [← Finset.mul_sum]; push_cast; ring)

theorem dualParam_exchangedParam (h : u * τ = 1) (p : RingParam R n) : exchangedParam u (dualParam τ p) = dualParam u (exchangedParam u p) := by
  simp only [exchangedParam, dualParam, Prod.mk.injEq]
  constructor <;> funext i
  · linear_combination h
  · linear_combination 2 * h

theorem dualArg_exchangedParam (h : u * τ = 1) (z : R) (p : RingParam R n) : u * dualArg τ p z = dualArg u (exchangedParam u p) (u * z) := by
  have hd : ∀ i, shiftA (QOU.QCalculus.GaroufalidisWheelerTheoremOneFour.exchangedParam u p) i - shiftB u (QOU.QCalculus.GaroufalidisWheelerTheoremOneFour.exchangedParam u p) i = u * (shiftA p i - shiftB τ p i) := fun i => by rw [shiftA_exchangedParam, shiftB_exchangedParam h]; ring
  simp only [dualArg, hd]
  rw [← Finset.mul_sum]; linear_combination ((n : R) + 1) * h

theorem OffLattice.pd {x y : R} (h : OffLattice x τ) (m k : ℤ) (hy : y = x + m + k * τ) : OffLattice y (-τ) := fun m' k' hk => by
  refine h (m' - m) (-k' - k) ?_
  rw [hy] at hk
  push_cast
  linear_combination hk

theorem RegularStrip.pd {z : R} {p : RingParam R n} (h : RegularStrip z p τ) : RegularStrip z (QOU.QCalculus.GaroufalidisWheelerTheoremOneFour.inverseParam τ p) (-τ) := by
  have hd : ∀ i j, shiftA (QOU.QCalculus.GaroufalidisWheelerTheoremOneFour.inverseParam τ p) i - shiftB (-τ) (QOU.QCalculus.GaroufalidisWheelerTheoremOneFour.inverseParam τ p) j = shiftA p i - shiftB τ p j + (0 : ℤ) + (1 : ℤ) * τ := fun i j => by
    refine Fin.cases ?_ (fun j => ?_) j <;> simp only [shiftA, shiftB, QOU.QCalculus.GaroufalidisWheelerTheoremOneFour.inverseParam, Fin.cons_zero, Fin.cons_succ] <;> push_cast <;> ring
  have hb : ∀ j, shiftB (-τ) (QOU.QCalculus.GaroufalidisWheelerTheoremOneFour.inverseParam τ p) j = shiftB τ p j - 2 * τ := fun j => by
    refine Fin.cases ?_ (fun j => ?_) j <;> simp only [shiftB, QOU.QCalculus.GaroufalidisWheelerTheoremOneFour.inverseParam, Fin.cons_zero, Fin.cons_succ]
    ring
  refine ⟨⟨fun i => ?_, fun i => ?_, fun i j => OffLattice.pd (h.nr.ab i j) 0 1 (hd i j), fun i j hij => ?_⟩, ?_, ?_⟩
  · exact OffLattice.pd (h.nr.al i) 0 (-1) (by simp only [QOU.QCalculus.GaroufalidisWheelerTheoremOneFour.inverseParam]; push_cast; ring)
  · exact OffLattice.pd (h.nr.bl i) 0 (-2) (by simp only [QOU.QCalculus.GaroufalidisWheelerTheoremOneFour.inverseParam]; push_cast; ring)
  · exact OffLattice.pd (h.nr.bb i j hij) 0 0 (by rw [hb, hb]; push_cast; ring)
  · exact OffLattice.pd h.zl 0 0 (by push_cast; ring)
  · refine OffLattice.pd h.s 0 (n + 1) ?_
    have : ((n : R) + 1) * τ = ∑ _i : Fin (n + 1), τ := by rw [Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul]; push_cast; rfl
    simp only [secondForm, hd]
    push_cast
    rw [this, add_assoc, add_assoc, zero_add, ← Finset.sum_add_distrib]
    congr 1
    exact Finset.sum_congr rfl fun i _ => by ring

end Ring

variable {n : ℕ}

theorem PrefactorRegular.pd {z τ : ℂ} {p : Param n} (h : PrefactorRegular z p τ) : PrefactorRegular z (QOU.QCalculus.GaroufalidisWheelerTheoremOneFour.inverseParam τ p) (-τ) := fun j ⟨m, k, hk⟩ =>
  h j ⟨m, 2 - k, by simp only [QOU.QCalculus.GaroufalidisWheelerTheoremOneFour.inverseParam] at hk; push_cast; linear_combination hk⟩

theorem PrefactorRegular.shift {z τ : ℂ} {p : Param n} (h : PrefactorRegular z p τ) (k : ℕ) : PrefactorRegular (z + k * τ) p τ := fun j ⟨m, l, hk⟩ =>
  h j ⟨m, l - k, by push_cast; linear_combination hk⟩

theorem PrefactorRegular.st {z τ u : ℂ} (h : u * τ = 1) {p : Param n} (hE : PrefactorRegular z p τ) : PrefactorRegular (u * z) (QOU.QCalculus.GaroufalidisWheelerTheoremOneFour.exchangedParam u p) u := fun j ⟨m, k, hk⟩ =>
  hE j ⟨k - 2, m + 2, by simp only [QOU.QCalculus.GaroufalidisWheelerTheoremOneFour.exchangedParam] at hk; push_cast; linear_combination τ * hk + (k - 2 - z - p.2 j) * h⟩

variable {a b : Fin (n + 1) → ℂ} {q t : ℂ}

theorem ArgOff.mul_pow (h : ArgOff a b q t) (h0 : q ≠ 0) (i : ℕ) : ArgOff a b q (q ^ i * t) := by
  have e1 : ∀ m : ℤ, q ^ (m + i) = q ^ i * q ^ m := fun m => by rw [zpow_add₀ h0, zpow_natCast, mul_comm]
  exact ⟨fun m hm => h.h (m + i) (by rw [e1, ← hm]; ring), fun m hm => h.h' (m + i) (by rw [e1, ← hm]; ring)⟩

/-- simultaneous shift of the parameters `A` and `B` -/
def shiftBoth {ι : Type*} (c : ℂ) (p : StateParam ι) : StateParam ι := ((p.1.1, fun i => p.1.2.1 i + c, fun i => p.1.2.2 i + c), p.2)

theorem polePoint_shiftBoth {ι : Type*} (B : ι → ℂ) (τ c : ℂ) (j : ι) : polePoint (fun i => B i + c) τ j = polePoint B τ j - c := by simp only [polePoint]; ring

theorem integralPoint_exchangedParam {τ : ℂ} (h0 : τ ≠ 0) (z : ℂ) (p : Param n) : integralPoint (z / τ) (exchangedParam τ⁻¹ p) τ⁻¹ = shiftBoth (2 * (τ⁻¹ - 1)) (swapPeriods (integralPoint z p τ)) := by
  simp only [integralPoint, shiftBoth, swapPeriods, Prod.mk.injEq, true_and, and_true]
  exact ⟨funext fun i => by rw [shiftA_exchangedParam, div_eq_inv_mul], funext fun i => by rw [shiftB_exchangedParam (inv_mul_cancel₀ h0), div_eq_inv_mul]⟩

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

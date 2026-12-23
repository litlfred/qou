import QOU.Transcendental.QCalculus.GaroufalidisWheelerHypergeometricConnection.GSolEq
import QOU.Transcendental.QCalculus.GaroufalidisWheelerHypergeometricConnection.FSolEq
import QOU.Transcendental.QCalculus.GaroufalidisWheelerHypergeometricConnection.ColumnEq

/-!
# `GaroufalidisWheelerHypergeometricConnection`, step 51 of 61: `row_eq`

One archimedean step per module; the overview is in
`GaroufalidisWheelerHypergeometricConnection.lean`.

Archimedean step: T2 row_eq
-/

set_option autoImplicit false

namespace QOU.QCalculus.GaroufalidisWheelerHypergeometricConnection

open Finset Filter Topology
open MathlibExt.QEulerSeries QOU.QCalculus.QPartialFractions
open MathlibExt.QPochhammerTheta (jacobiTheta jacobiThetaTerm jacobiTheta_div_q jacobiTheta_one qPochInf)
open QOU.Core.QGammaTower (cPoch)
open QOU.Core.QPochhammerThetaTerm (tri tri_sub_one)
open QOU.QCalculus.GaroufalidisWheelerSlash (e e_add e_ne_zero)
open QOU.QCalculus.GaroufalidisWheelerConnection (differentiable_e pochInf_eq_zero theta_diff
  theta_product theta_shift)
open QOU.QCalculus.GaroufalidisWheelerHypergeometric

variable {n : ℕ} {z : ℂ} {p : Param n} {τ : ℂ}

/-- The first row of `U = V M`, for every column. -/
theorem row_eq (hτ : ‖e τ‖ < 1) (j : Fin (n + 1)) (R : NonResonant p τ j) (h2 : ‖e z‖ < 1)
    (hρ : ‖(∏ i, b τ p i / a p i) / e z‖ < 1) (hθ : jacobiTheta (e z) (e τ) ≠ 0)
    (hat : ∀ l, jacobiTheta (a p l * e z) (e τ) ≠ 0) :
    fSol j z p τ = ∑ l, gSol l z p τ * Mexp z p τ l j := by
  have a_ne : ∀ (p : Param n) (i : Fin (n + 1)), a p i ≠ 0 := fun _ _ => e_ne_zero _
  have b_ne : ∀ (p : Param n) (τ : ℂ) (i : Fin (n + 1)), b τ p i ≠ 0 := fun _ τ i =>
    Fin.cases (e_ne_zero τ) (fun _ => e_ne_zero _) i
  have qPochInf_eq : ∀ x q : ℂ, qPochInf x q = pochInf q x := fun _ _ => rfl
  have hq := e_ne_zero τ; have hb := b_ne p τ j; have hz := e_ne_zero z
  have hQ : pochInf (e τ) (e τ) ≠ 0 := pochInf_ne_zero hτ hτ
  have hc := column_eq hτ j R h2 hρ
  have ha' : ∀ i, pochInf (e τ) (columnA p τ j i) ≠ 0 := by
    intro i
    refine pochInf_ne_zero_of hτ fun m h => R.ab i (m + 1) ?_
    have := (sub_eq_zero.1 h).symm
    unfold columnA at this
    rw [div_mul_eq_mul_div, div_eq_one_iff_eq hb] at this
    rw [zpow_add_one₀ hq, zpow_natCast, ← this]; ring
  have hb' : ∀ i, pochInf (e τ) (columnB p τ j i) ≠ 0 := fun i => pochInf_ne_zero_of hτ (R.bb i)
  set P' := ∏ i, pochInf (e τ) (columnB p τ j i) / pochInf (e τ) (columnA p τ j i) with hP'
  have hP0 : P' ≠ 0 := prod_ne_zero_iff.2 fun i _ => div_ne_zero (hb' i) (ha' i)
  set P := ∏ i, pochInf (e τ) (a p i) / pochInf (e τ) (b τ p i) with hP
  -- the prefactor of the column
  have hpre : Bconst j p τ * jacobiTheta ((e τ)⁻¹ * b τ p j * e z) (e τ) =
      if j = 0 then jacobiTheta (e z) (e τ) else
        P * P' * (pochInf (e τ) (e τ)) ^ 3 * e z * jacobiTheta (b τ p j * e z) (e τ) / jacobiTheta (b τ p j) (e τ) := by
    split_ifs with h
    · subst h
      unfold Bconst
      simp only [if_true]
      rw [one_mul, show b τ p 0 = e τ from rfl, inv_mul_cancel₀ hq, one_mul]
    · unfold Bconst
      simp only [h, if_false, qPochInf_eq]
      have ht := R.bt h
      rw [show (e τ)⁻¹ * b τ p j * e z = (e τ)⁻¹ * (b τ p j * e z) by ring, theta_div hτ (mul_ne_zero hb hz), theta_div hτ hb]
      have : ∏ i, pochInf (e τ) (a p i) * pochInf (e τ) (e τ * b τ p i / b τ p j) /
          (pochInf (e τ) (e τ * a p i / b τ p j) * pochInf (e τ) (b τ p i)) = P * P' := by
        rw [hP, hP', ← prod_mul_distrib]
        refine prod_congr rfl fun i _ => ?_
        change _ = _ * (pochInf (e τ) (e τ * b τ p i / b τ p j) / pochInf (e τ) (e τ * a p i / b τ p j))
        rw [div_mul_div_comm]; congr 1; ring
      rw [this, div_mul_eq_mul_div, div_eq_div_iff (mul_ne_zero (neg_ne_zero.2 hb) ht) ht]; ring
  have hser : seriesAtZero (e τ) (columnA p τ j) (columnB p τ j) (e z) = (∑ l, residueConst (e τ) (a p) (b τ p) l *
      (-(pochInf (e τ) (e τ)) ^ 3 / jacobiTheta (e τ * a p l / b τ p j) (e τ)) *
      jacobiTheta (e τ * a p l / b τ p j * e z) (e τ) *
      seriesAtInfinity (e τ) (a p) (b τ p) l ((∏ i, b τ p i / a p i) / e z)) / (P' * jacobiTheta (e z) (e τ)) := by
    rw [eq_div_iff (mul_ne_zero hP0 hθ), ← hc]; ring
  rw [fSol_eq, hser, hpre, sum_div, mul_sum]
  refine sum_congr rfl fun l _ => ?_
  rw [gSol_eq z p hτ l, ← hP]
  have hab : jacobiTheta (a p l / b τ p j) (e τ) ≠ 0 := by
    intro h
    obtain ⟨k, hk⟩ := theta_zero hq hτ (div_ne_zero (a_ne p l) hb) h
    apply R.ab l (-k)
    rw [zpow_neg, ← hk, inv_div, mul_div_cancel₀ _ (a_ne p l)]
  have nn : ∀ X T : ℂ, X ≠ 0 → T = -X⁻¹ * (-X * T) := fun X T h => by
    rw [← mul_assoc, neg_mul_neg, inv_mul_cancel₀ h, one_mul]
  have s1 : jacobiTheta (e τ * a p l / b τ p j) (e τ) = -(e τ * (a p l / b τ p j))⁻¹ * jacobiTheta (a p l / b τ p j) (e τ) := by
    have y0 := div_ne_zero (a_ne p l) hb
    rw [theta_shift hq hτ y0, mul_div_assoc]; exact nn _ _ (mul_ne_zero hq y0)
  have s2 : jacobiTheta (e τ * a p l / b τ p j * e z) (e τ) =
      -(e τ * (a p l / b τ p j * e z))⁻¹ * jacobiTheta (a p l / b τ p j * e z) (e τ) := by
    have y0 := mul_ne_zero (div_ne_zero (a_ne p l) hb) hz
    rw [theta_shift hq hτ y0, mul_div_assoc, mul_assoc (e τ)]; exact nn _ _ (mul_ne_zero hq y0)
  have hla := R.al l
  have hz' := hat l
  have hM : Mexp z p τ l j = if j = 0 then 1 else
      pochInf (e τ) (e τ) ^ 3 * jacobiTheta (b τ p j * e z) (e τ) *
          jacobiTheta (a p l / b τ p j * e z) (e τ) * jacobiTheta (a p l) (e τ) /
        (jacobiTheta (e z) (e τ) * jacobiTheta (a p l * e z) (e τ) * jacobiTheta (b τ p j) (e τ) *
          jacobiTheta (a p l / b τ p j) (e τ)) := rfl
  rw [hM]
  by_cases h : j = 0
  · subst h
    have hb0 : b τ p 0 = e τ := rfl
    simp only [if_true, mul_one]
    have hPP : P * P' = 1 := by
      rw [hP, hP', ← prod_mul_distrib]
      refine prod_eq_one fun i _ => ?_
      have r1 : columnB p τ 0 i = b τ p i := by unfold columnB; rw [hb0, mul_div_cancel_left₀ _ hq]
      have r2 : columnA p τ 0 i = a p i := by unfold columnA; rw [hb0, mul_div_cancel_left₀ _ hq]
      have h3 := ha' i; have h4 := hb' i
      rw [r2] at h3; rw [r1] at h4
      rw [r1, r2, div_mul_div_comm, mul_comm (pochInf _ _), div_self (mul_ne_zero h4 h3)]
    rw [hb0, mul_div_cancel_left₀ _ hq, div_self hθ, one_mul, div_eq_iff (mul_ne_zero hP0 hθ)]
    have := div_mul_cancel₀ (residueConst (e τ) (a p) (b τ p) l * (-(pochInf (e τ) (e τ)) ^ 3 / jacobiTheta (a p l) (e τ)) *
      jacobiTheta (a p l * e z) (e τ)) hθ
    linear_combination (-(seriesAtInfinity (e τ) (a p) (b τ p) l ((∏ i, b τ p i / a p i) / e z)) * P * P') * this -
      (residueConst (e τ) (a p) (b τ p) l * (-(pochInf (e τ) (e τ)) ^ 3 / jacobiTheta (a p l) (e τ)) *
      jacobiTheta (a p l * e z) (e τ) * seriesAtInfinity (e τ) (a p) (b τ p) l ((∏ i, b τ p i / a p i) / e z)) * hPP
  · have hbt := R.bt h
    simp only [h, if_false]
    rw [s1, s2]
    have ha := a_ne p l
    generalize seriesAtInfinity (e τ) (a p) (b τ p) l ((∏ i, b τ p i / a p i) / e z) = S
    generalize residueConst (e τ) (a p) (b τ p) l = Rc
    generalize pochInf (e τ) (e τ) = Q at *
    generalize jacobiTheta (a p l / b τ p j * e z) (e τ) = T1
    generalize jacobiTheta (a p l / b τ p j) (e τ) = T2 at *
    generalize jacobiTheta (b τ p j * e z) (e τ) = T3
    generalize jacobiTheta (b τ p j) (e τ) = T4 at *
    generalize jacobiTheta (a p l * e z) (e τ) = T5 at *
    generalize jacobiTheta (a p l) (e τ) = T6 at *
    generalize jacobiTheta (e z) (e τ) = T7 at *
    clear_value P P'
    generalize a p l = A at *
    generalize b τ p j = B at *
    generalize e τ = q at *
    generalize e z = t at *
    clear hser hc hpre s1 s2 hP hP' ha' hb' R
    field_simp

end QOU.QCalculus.GaroufalidisWheelerHypergeometricConnection

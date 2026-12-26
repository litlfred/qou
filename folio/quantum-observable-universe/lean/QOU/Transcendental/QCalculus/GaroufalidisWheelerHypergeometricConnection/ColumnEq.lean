import QOU.Transcendental.QCalculus.GaroufalidisWheelerHypergeometricConnection.ConnectionDisk

/-!
# `GaroufalidisWheelerHypergeometricConnection`, step 50 of 61: `column_eq`

One archimedean step per module; the overview is in
`GaroufalidisWheelerHypergeometricConnection.lean`.

Archimedean step: T2 column_eq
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

/-- The connection formula for the parameters of column `j`. -/
theorem column_eq (hτ : ‖e τ‖ < 1) (j : Fin (n + 1)) (R : NonResonant p τ j) (h2 : ‖e z‖ < 1)
    (hρ : ‖(∏ i, b τ p i / a p i) / e z‖ < 1) :
    (∏ i, pochInf (e τ) (columnB p τ j i) / pochInf (e τ) (columnA p τ j i)) * seriesAtZero (e τ) (columnA p τ j) (columnB p τ j) (e z) *
      jacobiTheta (e z) (e τ) =
    ∑ l, residueConst (e τ) (a p) (b τ p) l * (-(pochInf (e τ) (e τ)) ^ 3 / jacobiTheta (e τ * a p l / b τ p j) (e τ)) *
      jacobiTheta (e τ * a p l / b τ p j * e z) (e τ) *
      seriesAtInfinity (e τ) (a p) (b τ p) l ((∏ i, b τ p i / a p i) / e z) := by
  have a_ne : ∀ (p : Param n) (i : Fin (n + 1)), a p i ≠ 0 := fun _ _ => e_ne_zero _
  have b_ne : ∀ (p : Param n) (τ : ℂ) (i : Fin (n + 1)), b τ p i ≠ 0 := fun _ τ i =>
    Fin.cases (e_ne_zero τ) (fun _ => e_ne_zero _) i
  have hq := e_ne_zero τ; have hb := b_ne p τ j; have hz := e_ne_zero z
  have G : Generic (e τ) (columnA p τ j) (columnB p τ j) :=
    { q0 := hq, q1 := hτ
      a0 := fun i => div_ne_zero (mul_ne_zero hq (a_ne p i)) hb
      b0 := fun i => div_ne_zero (mul_ne_zero hq (b_ne p τ i)) hb
      inj := fun i k r m h => R.aa i k r m (by
        unfold columnA at h
        rw [div_mul_eq_mul_div, div_mul_eq_mul_div, div_left_inj' hb, mul_assoc, mul_assoc] at h
        exact mul_left_cancel₀ hq h) }
  have hl : ∀ i (s : ℤ), 1 - columnA p τ j i * e τ ^ s ≠ 0 := by
    intro i s h
    refine R.ab i (s + 1) ?_
    have := (sub_eq_zero.1 h).symm
    unfold columnA at this
    rw [div_mul_eq_mul_div, div_eq_one_iff_eq hb] at this
    rw [zpow_add_one₀ hq, ← this]; ring
  have hr : ∏ i, columnB p τ j i / columnA p τ j i = ∏ i, b τ p i / a p i :=
    prod_congr rfl fun i _ => ratio_scale hq hb _ _
  have h := connection_disk G hl R.bb (j0 := j) (mul_div_cancel_right₀ _ hb) h2
    (by rw [hr]; rwa [norm_div, div_lt_one (norm_pos_iff.2 hz)] at hρ)
  rw [h, hr]
  refine sum_congr rfl fun l _ => ?_
  have e1 : residueConst (e τ) (columnA p τ j) (columnB p τ j) l = residueConst (e τ) (a p) (b τ p) l := by
    unfold residueConst
    have r1 : ∀ i, columnB p τ j i / columnA p τ j l = b τ p i / a p l := fun i => ratio_scale hq hb _ _
    have r2 : ∀ i, columnA p τ j i / columnA p τ j l = a p i / a p l := fun i => ratio_scale hq hb _ _
    simp only [r1, r2]
  have e2 : coeffAtInfinity (e τ) (columnA p τ j) (columnB p τ j) l = coeffAtInfinity (e τ) (a p) (b τ p) l :=
    (coeffAtInfinity_scale hb (a p) (b τ p) l).resolve_right hq
  unfold seriesAtInfinity
  rw [e1, e2]; rfl

end QOU.QCalculus.GaroufalidisWheelerHypergeometricConnection

import QOU.Transcendental.QCalculus.FiveTwoResurgence.JumpFamilies
import QOU.Transcendental.QCalculus.FiveTwoResurgence.ThirdPlus
import QOU.Transcendental.QCalculus.FiveTwoResurgence.ThirdMinus
import QOU.Transcendental.QCalculus.FiveTwoResurgence.AxisThird
import QOU.Transcendental.QCalculus.FiveTwoResurgence.AxisPoints

/-!
# The jumps of the third function as sums over three saddle points

One step towards the Borel transform of the state integral of the knot `5₂`.

Archimedean step: T3 third_sum
-/

set_option autoImplicit false

namespace QOU.QCalculus.FiveTwoResurgence

open Complex Set Filter Topology MeasureTheory
open Complex.Faddeev
open FigureEightResurgence (nrm)

open QCalculus.FiveTwoStokesQSeries (third_zero realSelf realOne realTwo realSelf' realOne' realTwo') in
/-- **The jumps of the third function across `iℝ₊`**, for `5₂` and its mirror image, as sums over the three saddle points. -/
theorem third_sum {G G' : ℂ → ℂ → ℂ} (hG : IsPower 2 1 G) (hG' : IsPower 1 2 G') (z : ℂ) (c : ℝ) : ∃ ρ > 0,
    (∀ j, (Summable fun n => ‖((facR j n : ℤ) : ℂ)‖ * ρ ^ n) ∧ Summable fun n => ‖((facR' j n : ℤ) : ℂ)‖ * ρ ^ n) ∧
    ∀ t : ℝ, 0 < t → t < 1 → Real.exp (-(2 * Real.pi / t)) ≤ ρ →
      (∃ v : Fin 3 → ℂ, (∀ j, HasSum (fun n => ((facR j n : ℤ) : ℂ) * (Real.exp (-(2 * Real.pi / t)) : ℂ) ^ n) (v j)) ∧
        lf G (-1) (I * thirdExpo c) (t * I) - secT G' (I * thirdExpo c) (t * I) =
          ∑ j, v j * (exp (I * cenR z c j * (t : ℂ)⁻¹) * fnR G G' z c j (t * (((sgnR j : ℤ) : ℂ) * I)))) ∧
      ∃ v : Fin 3 → ℂ, (∀ j, HasSum (fun n => ((facR' j n : ℤ) : ℂ) * (Real.exp (-(2 * Real.pi / t)) : ℂ) ^ n) (v j)) ∧
        lf G' 1 (-(I * thirdExpo c)) (t * I) - (starRingEnd ℂ) (secT G' (I * thirdExpo c) (-(t * I))) =
          ∑ j, v j * (exp (I * cenR' z c j * (t : ℂ)⁻¹) * fnR' G G' z c j (t * (((sgnR j : ℤ) : ℂ) * I))) := by
  obtain ⟨ρ, ρ0, hs, hj⟩ := axis_third hG hG'
  obtain ⟨⟨z1, -, -⟩, z4, z5, z6⟩ := third_zero ℤ
  simp only [← PowerSeries.coeff_zero_eq_constantCoeff_apply] at z1 z4 z5 z6
  have sh : ∀ P : PowerSeries ℤ, (Summable fun n => ‖((PowerSeries.coeff n P : ℤ) : ℂ)‖ * ρ ^ n) →
      Summable fun n => ‖((PowerSeries.coeff (n + 1) P : ℤ) : ℂ)‖ * ρ ^ n := fun P h => by
    refine (((summable_nat_add_iff 1).2 h).mul_right ρ⁻¹).congr fun n => ?_
    rw [pow_succ]; field_simp
  refine ⟨ρ, ρ0, fun j => ?_, fun t t0 t1 hx => ?_⟩
  · fin_cases j
    · exact ⟨sh _ (hs _ (by simp)), sh _ (hs _ (by simp))⟩
    · exact ⟨hs _ (by simp), sh _ (hs _ (by simp))⟩
    · exact ⟨hs _ (by simp), sh _ (hs _ (by simp))⟩
  obtain ⟨b, hb, p1, sq', im, n1, cb, -⟩ := axis_points t0 t1
  obtain ⟨⟨u, v, w, h1, h2, h3, e⟩, u', v', w', h1', h2', h3', e'⟩ := hj t b t0 t1 p1 sq' hx
  have j0 := (st_conj (by norm_num) one_ne_zero two_ne_zero hG' hG 0 p1 n1).2
  have j1 := (st_conj (by norm_num) one_ne_zero two_ne_zero hG' hG 1 p1 n1).2
  have j0' := (st_conj (by norm_num) two_ne_zero one_ne_zero hG hG' 0 p1 n1).2
  have j1' := (st_conj (by norm_num) two_ne_zero one_ne_zero hG hG' (-1) p1 n1).2
  rw [neg_zero] at j0 j0'
  rw [neg_neg] at j1'
  obtain ⟨x, hx'⟩ : ∃ x : ℂ, x = (Real.exp (-(2 * Real.pi / t)) : ℂ) := ⟨_, rfl⟩
  have x0 : x ≠ 0 := by rw [hx']; exact_mod_cast (Real.exp_pos _).ne'
  rw [← hx'] at h1 h2 h3 h1' h2' h3' ⊢
  have k1 := shift_series (a := fun n => PowerSeries.coeff n (realSelf ℤ)) z1 x0 h1
  have k4 := shift_series (a := fun n => PowerSeries.coeff n (realSelf' ℤ)) z4 x0 h1'
  have k5 := shift_series (a := fun n => PowerSeries.coeff n (realOne' ℤ)) z5 x0 h2'
  have k6 := shift_series (a := fun n => PowerSeries.coeff n (realTwo' ℤ)) z6 x0 h3'
  exact ⟨⟨![u / x, v, w], Fin.forall_fin_succ.2 ⟨k1, Fin.forall_fin_succ.2 ⟨h2, Fin.forall_fin_succ.2 ⟨h3, fun j => j.elim0⟩⟩⟩,
    third_plus t0 hx' x0 hb cb j1' j0' e⟩, ![u' / x, v' / x, w' / x],
    Fin.forall_fin_succ.2 ⟨k4, Fin.forall_fin_succ.2 ⟨k5, Fin.forall_fin_succ.2 ⟨k6, fun j => j.elim0⟩⟩⟩,
    third_minus t0 hx' x0 hb cb j1 j0 e'⟩

end QOU.QCalculus.FiveTwoResurgence

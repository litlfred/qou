import QOU.Transcendental.MassTheory.CrewPartialTheta.RationalTwist.TendstoVertical

/-!
# Resurgence of partial theta series: twists by a quadratic phase, and the limits at rational points

A step of `Theorem12`.

Archimedean step: T2 EvenPeriodic.mean_of_limit
-/

set_option autoImplicit false

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum
open QOU.MassTheory.McSpiritRolenModularResurgence (HasGerm)
open scoped Real

namespace MathlibExt.PartialTheta

variable {N : ℕ} {g : ℤ → ℂ}

/-- **A limit along the vertical direction at a rational point forces mean value zero.** -/
theorem EvenPeriodic.mean_of_limit (h : EvenPeriodic N g) (r : ℚ) {L : ℂ}
    (hL : Tendsto (fun t : ℝ => partialTheta g (r + I * t)) (𝓝[>] 0) (𝓝 L)) :
    ∑ m ∈ Finset.range (N * r.den), PartialTheta.twist g r m = 0 := by
  by_contra hA
  set P := N * r.den with hP
  set G := PartialTheta.twist g r with hG
  set A := ∑ m ∈ Finset.range P, G m with hAd
  have hG0 : G 0 = 0 := twist_zero h r
  have hP2 : 2 ≤ P := by
    have : 0 < P := Nat.mul_pos h.pos r.den_pos
    by_contra h2
    have : P = 1 := by omega
    exact hA (by rw [hAd, this]; simp [hG0])
  have hP1 : ((P : ℂ) - 1) ≠ 0 := by
    have : (P : ℂ) ≠ 1 := by exact_mod_cast (by omega : P ≠ 1)
    exact sub_ne_zero.2 this
  have hoff : ∑ m ∈ Finset.range P, offMult P m = (P : ℂ) - 1 := by
    obtain ⟨Q, hQ⟩ : ∃ Q, P = Q + 1 := ⟨P - 1, by omega⟩
    rw [hQ, Finset.sum_range_succ', ← hQ]
    have : ∀ m ∈ Finset.range Q, offMult P ((m + 1 : ℕ) : ℤ) = 1 := fun m hm => by
      refine if_neg fun h2 => ?_
      have := Nat.le_of_dvd (Nat.succ_pos m) (Int.natCast_dvd_natCast.1 h2)
      have := Finset.mem_range.1 hm
      omega
    rw [Finset.sum_congr rfl this, hQ]
    simp [offMult]
  have hoffb : ∀ n, ‖offMult P n‖ ≤ 1 := fun n => by rw [offMult]; split_ifs <;> simp
  have hoffq : QCoeff (sq (offMult P)) := qCoeff_sq zero_le_one hoffb (by simp [offMult])
  have hE : EvenPeriodic P (fun n => G n - A / (P - 1) * offMult P n) :=
    { pos := by omega
      per := fun n => by
        rw [hG, hP, twist_per h.per r n, ← hP]
        simp only [offMult, dvd_add_self_right]
      even := fun n => by rw [hG, twist_even h.even r n]; simp only [offMult, dvd_neg]
      zero := by simp [hG0, offMult]
      mean := by rw [Finset.sum_sub_distrib, ← Finset.mul_sum, hoff]; field_simp; simp [hAd] }
  have h1 := (hE.tendsto_partialTheta one_pos le_rfl).comp (tendsto_vertical le_rfl)
  have h2 := (hL.sub h1).const_mul ((P - 1) / A)
  refine offMult_unbounded hP2 hoffq _ (h2.congr' (eventually_nhdsWithin_of_forall fun t ht => ?_))
  have ht' : 0 < (I * t : ℂ).im := by simpa using ht
  rw [h.partialTheta_add r ht', Function.comp_apply, ← hG]
  have e1 := hasSum_partialTheta hE.qCoeff ht'
  have e2 := hasSum_partialTheta (PartialTheta.qCoeff_twist h r) ht'
  have e3 := hasSum_partialTheta hoffq ht'
  have e4 := e1.unique ((e2.sub (e3.mul_left (A / (P - 1)))).congr_fun fun n => by ring)
  rw [e4, ← hG]; field_simp; ring

end MathlibExt.PartialTheta

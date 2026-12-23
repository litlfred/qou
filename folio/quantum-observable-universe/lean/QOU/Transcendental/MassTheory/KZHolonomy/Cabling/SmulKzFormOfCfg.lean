import QOU.Transcendental.MassTheory.KZHolonomy.Cabling.AnalyticAtRadCoef

/-!
# The KZ form in the radial direction

Archimedean step: T3 `smul_kzFormOf_cfg`
-/

set_option autoImplicit false

namespace KZHolonomy.Cabling

open Set Filter Topology General

variable {N n : ℕ} {b : Fin N → Fin n} {ζ : Fin N → ℝ}
  {A : Type*} [NormedRing A] [NormedAlgebra ℂ A]
  {Ω : Fin N → Fin N → A}

/-- For `ε ≠ 0`, `radCoef ε = ε ω(cfg ε)(ζ)`. -/
theorem smul_kzFormOf_cfg (hb : IsClustering b ζ) (κ : ℂ) {ε : ℂ} (hε : ε ≠ 0) :
    ε • kzFormOf Ω κ (cfg b ζ ε) (fun x => (ζ x : ℂ)) = radCoef b ζ Ω κ ε := by
  rw [kzFormOf_apply, radCoef, smul_comm]
  congr 1
  simp only [General.kzOpOf, Finset.smul_sum, smul_smul]
  refine Finset.sum_congr rfl fun x _ => Finset.sum_congr rfl fun y _ => ?_
  congr 1
  unfold dlogPair cfg
  split_ifs with h1 h2
  · simp [h2]
  · have hne : (ζ x : ℂ) - ζ y ≠ 0 := by
      rw [sub_ne_zero, Ne, Complex.ofReal_inj]
      rcases lt_or_gt_of_ne h2 with h | h
      · exact (hb.lt x y h1 h).ne
      · exact (hb.lt y x h1.symm h).ne'
    rw [h1, add_sub_add_left_eq_sub, ← mul_sub]
    field_simp
  · rw [← mul_div_assoc]; congr 1; ring

end KZHolonomy.Cabling

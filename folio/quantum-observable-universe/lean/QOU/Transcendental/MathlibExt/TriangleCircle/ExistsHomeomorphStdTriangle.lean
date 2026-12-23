import QOU.Transcendental.MathlibExt.TriangleCircle.MemCarrierStdTriangle

/-!
# A triangle is a round circle: `exists_homeomorph_stdTriangle`

One archimedean statement per module (transcendental per-theorem strangler); the overview is in
`QOU.Transcendental.MathlibExt.TriangleCircle`.

Archimedean step: T3 `exists_homeomorph_stdTriangle`
-/

set_option autoImplicit false

open Metric Set Topology
open QOU.MathlibExt.PL

namespace MathlibExt.SphereChart

/-- `ℝ³` as the plane times the line. -/
noncomputable def planeLine : (Fin 3 → ℝ) ≃ₜ ℂ × ℝ where
  toFun x := (⟨x 0, x 1⟩, x 2)
  invFun y := ![y.1.re, y.1.im, y.2]
  left_inv x := by funext i; fin_cases i <;> rfl
  right_inv y := rfl
  continuous_toFun := by
    have h0 : Continuous fun x : Fin 3 → ℝ => (x 0, x 1) := by fun_prop
    have h : Continuous fun x : Fin 3 → ℝ => (⟨x 0, x 1⟩ : ℂ) := Complex.equivRealProdCLM.symm.continuous.comp h0
    exact h.prodMk (continuous_apply 2)
  continuous_invFun := by
    refine continuous_pi fun i => ?_
    fin_cases i
    · exact Complex.continuous_re.comp continuous_fst
    · exact Complex.continuous_im.comp continuous_fst
    · exact continuous_snd

/-- **A homeomorphism of `ℝ³` carries the triangle to the unit circle in the plane `x₂ = 0`.** -/
theorem exists_homeomorph_stdTriangle : ∃ h : (Fin 3 → ℝ) ≃ₜ (Fin 3 → ℝ),
    ∀ x, x ∈ (stdTriangle 0).carrier ↔ h x 2 = 0 ∧ h x 0 ^ 2 + h x 1 ^ 2 = 1 := by
  obtain ⟨g, hg⟩ := exists_homeomorph_triangle
  refine ⟨(planeLine.trans (g.prodCongr (Homeomorph.refl ℝ))).trans planeLine.symm, fun x => ?_⟩
  have e : ((planeLine.trans (g.prodCongr (Homeomorph.refl ℝ))).trans planeLine.symm) x =
      ![(g ⟨x 0, x 1⟩).re, (g ⟨x 0, x 1⟩).im, x 2] := rfl
  rw [mem_carrier_stdTriangle, e, ← g.injective.mem_set_image, hg, mem_sphere_zero_iff_norm,
    ← pow_eq_one_iff_of_nonneg (norm_nonneg _) two_ne_zero, Complex.sq_norm, Complex.normSq_apply]
  simp [sq]

end MathlibExt.SphereChart

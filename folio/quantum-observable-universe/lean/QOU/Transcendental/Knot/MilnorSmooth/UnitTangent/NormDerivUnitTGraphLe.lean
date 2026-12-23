import QOU.Transcendental.Knot.MilnorSmooth.UnitTangent.NormDerivUnitTLe
import QOU.Transcendental.Knot.MilnorSmooth.UnitTangent.NormSqGraph

/-!
# The turning speed of a unit tangent: `norm_deriv_unitT_graph_le`

Part of `QOU.Transcendental.Knot.MilnorSmooth.UnitTangent`.

Archimedean step: T3 `norm_deriv_unitT_graph_le`

-- Ref: [milnor1950] J. Milnor, On the total curvature of knots, Ann. of Math. 52 (1950) 248–257.
-/

set_option autoImplicit false

open Set Filter Topology

namespace QOU.Transcendental.Knot.MilnorSmooth

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
local notation "⟪" x ", " y "⟫" => inner ℝ x y

lemma norm_deriv_unitT_graph_le {u : V} {φ : ℝ → ℝ} {e : ℝ → V} {φ' : ℝ} {e' : V} {t : ℝ}
    (hu : ‖u‖ = 1) (he : ‖e t‖ = 1) (hue : ⟪u, e t⟫ = 0) (hφ : HasDerivAt φ φ' t)
    (he' : HasDerivAt e e' t) :
    ‖deriv (unitT fun s => φ s • u + e s) t‖ ≤ |φ'| / (1 + φ t ^ 2) + ‖e'‖ := by
  have hg : HasDerivAt (fun s => φ s • u + e s) (φ' • u + e') t := (hφ.smul_const u).add he'
  have hP : 0 < 1 + φ t ^ 2 := by positivity
  have hn2 : ‖φ t • u + e t‖ ^ 2 = 1 + φ t ^ 2 := by
    have := norm_sq_graph hu he hue (φ t) 1
    rw [one_smul] at this
    rw [this]; ring
  set N := ‖φ t • u + e t‖
  have hN1 : 1 ≤ N := by
    have h0 : 0 ≤ N := norm_nonneg _
    nlinarith [sq_nonneg (φ t)]
  have hne : φ t • u + e t ≠ 0 := norm_pos_iff.1 (by linarith : 0 < N)
  refine (norm_deriv_unitT_le hg hne (φ' * φ t / (1 + φ t ^ 2))).trans ?_
  have e1 : φ' • u + e' - (φ' * φ t / (1 + φ t ^ 2)) • (φ t • u + e t)
      = (φ' / (1 + φ t ^ 2)) • ((1 : ℝ) • u + (-φ t) • e t) + e' := by
    have : φ' = φ' / (1 + φ t ^ 2) * (1 + φ t ^ 2) := (div_mul_cancel₀ _ hP.ne').symm
    have h2 : φ' • u = (φ' / (1 + φ t ^ 2) * (1 + φ t ^ 2)) • u := by rw [← this]
    rw [h2]
    module
  have e2 : ‖(1 : ℝ) • u + (-φ t) • e t‖ = N := by
    have := norm_sq_graph hu he hue 1 (-φ t)
    rw [one_pow, neg_sq, ← hn2] at this
    exact (pow_left_inj₀ (norm_nonneg _) (norm_nonneg _) two_ne_zero).1 this
  rw [e1, div_le_iff₀ (by linarith)]
  calc _ ≤ ‖(φ' / (1 + φ t ^ 2)) • ((1 : ℝ) • u + (-φ t) • e t)‖ + ‖e'‖ := norm_add_le _ _
    _ = |φ'| / (1 + φ t ^ 2) * N + ‖e'‖ := by
        rw [norm_smul, e2, Real.norm_eq_abs, abs_div, abs_of_pos hP]
    _ ≤ (|φ'| / (1 + φ t ^ 2) + ‖e'‖) * N := by nlinarith [norm_nonneg e']

end QOU.Transcendental.Knot.MilnorSmooth

import QOU.Transcendental.BringsSurface.CurveTriangulation.SignOfReflection

/-!
# The signs of the three reflections

Archimedean step: T3 `IsModel.sign_reflection`
-/

set_option autoImplicit false

namespace QOU.Brings.CurveChambers

open Filter Topology Equiv Set ComplexConjugate
open QOU.Brings.QuinticRoots QOU.Brings.TriangleFold QOU.Brings.TriangleSides

variable {X : Type*} [TopologicalSpace X] {E : X → Fin 5 → ℂ}

/-- The reflection along the first side is odd, along the two others even. -/
theorem IsModel.sign_reflection (h : IsModel E) (S : Symmetries E) {σ : Perm (Fin 5)} {x : X} {e : Fin 3} (hx : shape (E x) ∈ side ℝ e)
    (hσ : S.kappa x = S.act σ x) : Perm.sign σ = if e = 0 then -1 else 1 := by
  obtain ⟨c, hc, h1⟩ := S.kappa_spec x
  obtain ⟨d, hd, h2⟩ := S.act_spec σ x
  have h3 : conjugate (E x) = (c⁻¹ * d) • (E x ∘ (σ⁻¹ : Perm (Fin 5))) := by
    have h2' : E (S.kappa x) = d • (E x ∘ (σ⁻¹ : Perm (Fin 5))) := by rw [hσ]; exact h2
    rw [h1] at h2'
    rw [mul_smul, ← h2', smul_smul, inv_mul_cancel₀ hc, one_smul]
  have hB := h.isB x
  have hn := hB.forms_ne (h.ne x)
  have hp := perim_pos hn
  obtain ⟨z1, z2, z3⟩ := forms_zero hB (h.ne x)
  obtain ⟨s1, s2, s3⟩ := sides hn
  obtain ⟨ht, h0, hpos⟩ := hx
  have ha : area (formP (E x)) (formQ (E x)) = 0 := by
    have := h.orient_eq_zero (prod_zero h0)
    exact (div_eq_zero_iff.1 this).resolve_right (pow_ne_zero 2 hp.ne')
  have hre := re_cross (formP (E x)) (formQ (E x))
  change 2 * ‖formP (E x)‖ = _ * (shape (E x) 1 + shape (E x) 2) at s1
  change 2 * ‖formQ (E x)‖ = _ * (shape (E x) 0 + shape (E x) 2) at s2
  change 2 * ‖formP (E x) - formQ (E x)‖ = _ * (shape (E x) 0 + shape (E x) 1) at s3
  set S := perim (formP (E x)) (formQ (E x))
  set t := shape (E x)
  have key : 4 * (‖formQ (E x)‖ ^ 2 - (formP (E x) * conj (formQ (E x))).re) =
      S ^ 2 * (t 0 * (t 0 + t 1 + t 2) - t 1 * t 2) := by
    linear_combination -2 * hre + (‖formQ (E x)‖ + S * (t 0 + t 2) / 2) * s2 - (‖formP (E x)‖ + S * (t 1 + t 2) / 2) * s1 +
      (‖formP (E x) - formQ (E x)‖ + S * (t 0 + t 1) / 2) * s3
  have hS2 := pow_pos hp 2
  have n0 := ht.1 0
  have n1 := ht.1 1
  have n2 := ht.1 2
  have hQ : formQ (E x) ≠ 0 := fun k => by
    have := z2.1 k
    fin_cases e
    · have := hpos 2 (by decide); linarith
    · have := hpos 2 (by decide); linarith
    · have := hpos 0 (by decide); linarith
  have hsg := sign_of_reflection hB hQ ha (mul_ne_zero (inv_ne_zero hc) hd) h3
  rw [Perm.sign_inv] at hsg
  fin_cases e
  · refine hsg.2 ?_
    have a := mul_pos (hpos 1 (by decide)) (hpos 2 (by decide))
    have h0' : t 0 = 0 := h0
    have := mul_pos hS2 a
    rw [h0'] at key; nlinarith
  · refine hsg.1 ?_
    have a := hpos 0 (by decide)
    have h0' : t 1 = 0 := h0
    have := mul_pos hS2 (mul_pos a a)
    have := mul_nonneg hS2.le (mul_nonneg a.le n2)
    rw [h0'] at key; nlinarith
  · refine hsg.1 ?_
    have a := hpos 0 (by decide)
    have h0' : t 2 = 0 := h0
    have := mul_pos hS2 (mul_pos a a)
    have := mul_nonneg hS2.le (mul_nonneg a.le n1)
    rw [h0'] at key; nlinarith

end QOU.Brings.CurveChambers

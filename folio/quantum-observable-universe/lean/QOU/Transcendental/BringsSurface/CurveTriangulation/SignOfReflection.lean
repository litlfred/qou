import QOU.Transcendental.BringsSurface.CurveTriangulation.SqEqOne

/-!
# The sign of a reflection

Archimedean step: T3 `sign_of_reflection`
-/

set_option autoImplicit false

namespace QOU.Brings.CurveChambers

open Filter Topology Equiv Set ComplexConjugate
open QOU.Brings.QuinticRoots QOU.Brings.TriangleFold QOU.Brings.TriangleSides

variable {X : Type*} [TopologicalSpace X] {E : X → Fin 5 → ℂ}

/-- **The sign of a reflection.** -/
theorem sign_of_reflection {v : Fin 5 → ℂ} (hB : IsB v) (hQ : formQ v ≠ 0) (ha : area (formP v) (formQ v) = 0)
    {τ : Perm (Fin 5)} {l : ℂ} (hl : l ≠ 0) (hv : conjugate v = l • (v ∘ τ)) :
    (0 < ‖formQ v‖ ^ 2 - (formP v * conj (formQ v)).re → Perm.sign τ = 1) ∧
      (‖formQ v‖ ^ 2 - (formP v * conj (formQ v)).re < 0 → Perm.sign τ = -1) := by
  have h5 : e5 v ≠ 0 := fun h0 => hQ (formQ_eq_zero.2 h0)
  have c5 : conj (e5 v) = l ^ 5 * e5 v := by
    have := congrArg e5 hv
    rw [e5_smul, e5_comp] at this
    rw [← this]; simp [e5, conjugate]
  have cd : conj (delta v) = l ^ 10 * (((Perm.sign τ : ℤ) : ℂ) * delta v) := by
    have := congrArg delta hv
    rw [delta_smul, delta_comp] at this
    rw [← this]; simp only [delta, conjugate, map_mul, map_sub]
  set z := delta v / e5 v ^ 2 with hz
  have cz : conj z = ((Perm.sign τ : ℤ) : ℂ) * z := by
    rw [hz, map_div₀, map_pow, c5, cd]; field_simp
  set R := ‖formQ v‖ ^ 2 - (formP v * conj (formQ v)).re with hR
  have hreal : formP v * conj (formQ v) = (((formP v * conj (formQ v)).re : ℝ) : ℂ) :=
    Complex.ext (by simp) (by rw [Complex.ofReal_im]; exact ha)
  have hz2 : z ^ 2 * ((‖formQ v‖ ^ 2 : ℝ) : ℂ) = ((3125 * R : ℝ) : ℂ) := by
    have hd := hB.delta_sq h5
    have hn : ((‖formQ v‖ ^ 2 : ℝ) : ℂ) = formQ v * conj (formQ v) := by
      rw [Complex.mul_conj, Complex.normSq_eq_norm_sq]
    have h1 : ((3125 * R : ℝ) : ℂ) = 3125 * (formQ v * conj (formQ v) - formP v * conj (formQ v)) := by
      rw [← hn, hreal, hR]; push_cast; ring
    have h2 : z ^ 2 * formQ v = 3125 * (formQ v - formP v) := by
      rw [hz, div_pow, hd]
      have : formQ v = 3125 * e5 v ^ 4 := rfl
      nth_rewrite 2 [this]
      field_simp
    rw [h1, hn]; linear_combination conj (formQ v) * h2
  have hq : 0 < ‖formQ v‖ ^ 2 := pow_pos (norm_pos_iff.2 hQ) 2
  rcases Int.units_eq_one_or (Perm.sign τ) with hs | hs
  · refine ⟨fun _ => hs, fun hneg => ?_⟩
    rw [hs] at cz
    have him : z.im = 0 := by
      have := congrArg Complex.im cz
      simp at this; linarith
    have := congrArg Complex.re hz2
    rw [Complex.re_mul_ofReal, Complex.ofReal_re, pow_two, Complex.mul_re, him] at this
    nlinarith [mul_nonneg (mul_self_nonneg z.re) hq.le]
  · refine ⟨fun hpos => ?_, fun _ => hs⟩
    rw [hs] at cz
    have him : z.re = 0 := by
      have := congrArg Complex.re cz
      simp at this; linarith
    have := congrArg Complex.re hz2
    rw [Complex.re_mul_ofReal, Complex.ofReal_re, pow_two, Complex.mul_re, him] at this
    nlinarith [mul_nonneg (mul_self_nonneg z.im) hq.le]

end QOU.Brings.CurveChambers

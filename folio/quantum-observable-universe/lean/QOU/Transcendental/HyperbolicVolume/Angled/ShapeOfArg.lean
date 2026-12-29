import QOU.Transcendental.HyperbolicVolume.Angled.ShapeTriangle
import QOU.Core.AngledGluingTangent
import QOU.Transcendental.HyperbolicVolume.Angled.Statement

/-!
# Shapes that solve the edge equations come from an angle structure

Archimedean step: T3 isAngled_arg

-- Ref: [futer-gueritaud-angled] D. Futer, F. Guéritaud, From angled triangulations to hyperbolic
--   structures, equation (2.1), Definition 2.4.
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Angled

open QOU.Core.IdealGluingCombinatorics QOU.Core.AngledGluing

/-- **Shape parameters of ideal tetrahedra** with positive imaginary part: the three pairs of opposite edges of a tetrahedron
have the parameters `w`, `1 / (1 - w)`, `(w - 1) / w` (equation (2.1) of the source). -/
def IsShape {n : ℕ} (z : Fin n × Fin 3 → ℂ) : Prop :=
  ∀ i, 0 < (z (i, 0)).im ∧ z (i, 1) = 1 / (1 - z (i, 0)) ∧ z (i, 2) = (z (i, 0) - 1) / z (i, 0)

/-- **The arguments of shapes that solve the edge equations are an angle structure**, and the shapes with these angles are
the given ones. -/
theorem isAngled_arg {n : ℕ} {G : Gluing n} {z : Fin n × Fin 3 → ℂ} (hz : IsShape z) (hE : EdgeEquations G z) :
    IsAngled G Real.pi (fun x => Complex.arg (z x)) ∧ shape (fun x => Complex.arg (z x)) = z := by
  have him : ∀ i c, 0 < (z (i, c)).im := fun i c => by
    obtain ⟨h0, h1, h2⟩ := hz i
    obtain ⟨⟨p1, p2⟩, -⟩ := shape_triangle h0
    fin_cases c
    · exact h0
    · exact h1 ▸ p1
    · exact h2 ▸ p2
  have hrot : ∀ i c, z (i, c + 1) = 1 / (1 - z (i, c)) ∧ z (i, c + 2) = (z (i, c) - 1) / z (i, c) := fun i c => by
    obtain ⟨h0, h1, h2⟩ := hz i
    have n0 : z (i, 0) ≠ 0 := fun h => by rw [h] at h0; simp at h0
    have n1 : 1 - z (i, 0) ≠ 0 := fun h => by
      have := congrArg Complex.im h
      simp at this
      exact h0.ne' this
    have n2 : z (i, 0) - 1 ≠ 0 := fun h => n1 (by linear_combination -h)
    fin_cases c
    · exact ⟨h1, h2⟩
    · change z (i, 2) = 1 / (1 - z (i, 1)) ∧ z (i, 0) = (z (i, 1) - 1) / z (i, 1)
      rw [h1, h2]
      constructor
      · have e : 1 - 1 / (1 - z (i, 0)) = -z (i, 0) / (1 - z (i, 0)) := by
          rw [one_sub_div n1]; ring
        rw [e, one_div_div, div_neg, ← neg_div, neg_sub]
      · field_simp
        ring
    · change z (i, 0) = 1 / (1 - z (i, 2)) ∧ z (i, 1) = (z (i, 2) - 1) / z (i, 2)
      rw [h1, h2]
      constructor
      · field_simp; ring
      · rw [div_sub_one n0, div_div_div_cancel_right₀ n0, show z (i, 0) - 1 - z (i, 0) = -1 by ring,
          show z (i, 0) - 1 = -(1 - z (i, 0)) by ring, neg_div_neg_eq]
  refine ⟨⟨fun i c => ?_, fun i => ?_, fun φ hφ => ?_⟩, funext fun x => ?_⟩
  · exact (Complex.arg_nonneg_iff.2 (him i c).le).lt_of_ne fun h =>
      (him i c).ne' (Complex.arg_eq_zero_iff.1 h.symm).2
  · obtain ⟨h0, h1, h2⟩ := hz i
    rw [Fin.sum_univ_three, h1, h2]
    exact (shape_triangle h0).2.1
  · have h1 := congrArg Complex.im (hE φ hφ)
    rw [edgeSum_eq_sum] at h1 ⊢
    rw [Complex.im_sum] at h1
    simpa [Complex.log_im] using h1
  · obtain ⟨i, c⟩ := x
    have h1 := (shape_triangle (him i c)).2.2
    rw [← (hrot i c).1, ← (hrot i c).2] at h1
    rw [shape, h1]
    exact Complex.norm_mul_exp_arg_mul_I _

end QOU.HyperbolicVolume.Angled

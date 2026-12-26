import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.ConeSign
import QOU.Core.HyperbolicVolume.Det4Perm

/-!
# Signed cones: symmetry and scaling: `mem_cone_iff`

A step of `ConeSymmetry.lean`.

Archimedean step: T3 mem_cone_iff
-/

set_option autoImplicit false

open MeasureTheory Set QOU.FluidDynamics

namespace QOU.HyperbolicVolume

/-- A point given in the coordinates of a basis is in the cone when the coordinates are
nonnegative. -/
theorem mem_cone_iff {X : Fin 4 → ℝ × ℂ × ℝ} (h : det4 X ≠ 0) {p : H3} {μ : Fin 4 → ℝ}
    (hp : liftH p = ∑ i, μ i • X i) : p ∈ cone X ↔ ∀ i, 0 ≤ μ i := by
  refine ⟨?_, fun hμ => ⟨μ, hμ, hp⟩⟩
  rintro ⟨ν, hν, h'⟩ i
  have e : ν = μ := by
    funext k
    have h1 : ∀ ρ : Fin 4 → ℝ, liftH p = ∑ i, ρ i • X i →
        det4 (Function.update X k (liftH p)) = ρ k * det4 X := by
      intro ρ hρ
      rw [hρ, Fin.sum_univ_four]
      fin_cases k <;> simp only [det4, d4, Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk,
        Function.update_self, ne_eq, Fin.reduceEq, not_false_eq_true, Function.update_of_ne,
        Prod.fst_add, Prod.snd_add, Prod.smul_fst, Prod.smul_snd, smul_eq_mul, Complex.add_re,
        Complex.add_im, Complex.smul_re, Complex.smul_im] <;> ring
    exact mul_right_cancel₀ h ((h1 ν h').symm.trans (h1 μ hp))
  rw [← e]; exact hν i

end QOU.HyperbolicVolume

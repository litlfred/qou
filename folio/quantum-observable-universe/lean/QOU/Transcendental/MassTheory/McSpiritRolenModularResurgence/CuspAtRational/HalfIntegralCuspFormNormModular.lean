import QOU.Transcendental.MassTheory.McSpiritRolenModularResurgence.CuspAtRational.HalfIntegralCuspFormHolo

/-!
# A half-integral weight cusp form at a cusp `-d/c`: `HalfIntegralCuspForm.norm_modular`

A step of `CuspAtRational`.

Archimedean step: T2 HalfIntegralCuspForm.norm_modular
-/

set_option autoImplicit false

namespace QOU.MassTheory.McSpiritRolenModularResurgence

open Complex Filter Topology Set MathlibExt.MedianSum
open scoped Real

variable {N m : ℕ} (F : HalfIntegralCuspForm N m)

/-- `|f(z)| = |cz + d|^{-k} |f(γz)|`, for both signs of `d`. -/
theorem HalfIntegralCuspForm.norm_modular {γ : SL2Z} (hγ : γ ∈ Gamma0 N) (z : ℂ) (hz : 0 < z.im) :
    ‖F.f z‖ = slashNorm F.f ((m : ℝ) + 1 / 2) γ z := by
  have pos : ∀ γ ∈ Gamma0 N, 0 < γ.d → ‖F.f z‖ = slashNorm F.f ((m : ℝ) + 1 / 2) γ z :=
    fun γ hγ hd => by
      have hne : (γ.c : ℂ) * z + γ.d ≠ 0 := norm_pos_iff.1 (autNorm_pos γ ⟨z, hz⟩)
      have h1 := congrArg norm (F.modular γ hγ z hz)
      rw [norm_mul, norm_mul, F.norm_nu hd, one_mul, show (-((m : ℂ) + 1 / 2)) =
        ((-((m : ℝ) + 1 / 2) : ℝ) : ℂ) by push_cast; ring, norm_cpow_real] at h1
      exact h1
  rcases lt_trichotomy γ.d 0 with hd | hd | hd
  · have e1 : (-γ).c = -γ.c := rfl
    have e2 : (-γ).d = -γ.d := rfl
    have e3 : (-γ).a = -γ.a := rfl
    have e4 : (-γ).b = -γ.b := rfl
    have h1 := pos (-γ) (by show (N : ℤ) ∣ (-γ).c; rw [e1]; exact hγ.neg_right) (by omega)
    rw [h1, slashNorm, slashNorm, autNorm, autNorm, moebius, moebius, e1, e2, e3, e4]
    push_cast
    rw [show -(γ.c : ℂ) * z + -γ.d = -(γ.c * z + γ.d) by ring,
      show -(γ.a : ℂ) * z + -γ.b = -(γ.a * z + γ.b) by ring, norm_neg, neg_div_neg_eq]
  · have := F.d_odd hγ; omega
  · exact pos γ hγ hd

end QOU.MassTheory.McSpiritRolenModularResurgence

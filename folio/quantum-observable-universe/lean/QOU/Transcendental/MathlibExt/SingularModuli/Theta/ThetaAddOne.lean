import QOU.Transcendental.MathlibExt.SingularModuli.Theta.NomeNe

/-!
# Theta nullvalues: `theta_add_one`

One step towards the integrality of singular moduli; see `SingularModuli.lean`.

Archimedean step: T2 `theta_add_one`
-/

set_option autoImplicit false
open Complex hiding I
open UpperHalfPlane hiding I
open Complex (I)
open Filter Topology
open scoped Real MatrixGroups ModularForm

namespace MathlibExt.SingularModuli

noncomputable section

/-- The nullvalue `θ₃`. -/
def th3 (τ : ℂ) : ℂ := jacobiTheta₂ 0 τ
/-- The nullvalue `θ₄`. -/
def th4 (τ : ℂ) : ℂ := jacobiTheta₂ (1 / 2) τ
/-- The nullvalue `θ₂`. -/
def th2 (τ : ℂ) : ℂ := cexp (π * I * τ / 4) * jacobiTheta₂ (τ / 2) τ

/-- The nullvalues under the translation `τ ↦ τ + 1`. -/
theorem theta_add_one (τ : ℂ) : th2 (τ + 1) = cexp (π * I / 4) * th2 τ ∧ th3 (τ + 1) = th4 τ ∧
    th4 (τ + 1) = th3 τ := by
  have h3 : ∀ τ : ℂ, th3 (τ + 1) = th4 τ := fun τ => by
    refine tsum_congr fun n => ?_
    simp only [jacobiTheta₂_term]
    rw [exp_eq_exp_iff_exists_int]
    obtain ⟨m, hm⟩ := Int.even_mul_succ_self (n - 1)
    refine ⟨m, ?_⟩
    have h : ((n : ℂ) - 1) * n = m + m := by
      have := congrArg (Int.cast (R := ℂ)) hm
      push_cast at this
      linear_combination this
    linear_combination (π * I : ℂ) * h
  refine ⟨?_, h3 τ, ?_⟩
  · have h : jacobiTheta₂ ((τ + 1) / 2) (τ + 1) = jacobiTheta₂ (τ / 2) τ := by
      refine tsum_congr fun n => ?_
      simp only [jacobiTheta₂_term]
      rw [exp_eq_exp_iff_exists_int]
      obtain ⟨m, hm⟩ := Int.even_mul_succ_self n
      refine ⟨m, ?_⟩
      have h : (n : ℂ) * (n + 1) = m + m := by
        have := congrArg (Int.cast (R := ℂ)) hm
        push_cast at this
        exact this
      linear_combination (π * I : ℂ) * h
    rw [th2, th2, h, ← mul_assoc, ← Complex.exp_add]; ring_nf
  · rw [← h3, add_assoc, one_add_one_eq_two]; exact jacobiTheta₂_add_right _ _

end

end MathlibExt.SingularModuli

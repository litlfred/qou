import QOU.Transcendental.MathlibExt.SingularModuli.Theta.Th2Eq

/-!
# Theta nullvalues: `theta_ne`

One step towards the integrality of singular moduli; see `SingularModuli.lean`.

Archimedean step: T2 `theta_ne`
-/

set_option autoImplicit false
open Complex hiding I
open UpperHalfPlane hiding I
open Complex (I)
open Filter Topology
open scoped Real MatrixGroups ModularForm

namespace MathlibExt.SingularModuli

noncomputable section

variable {A : Subring ℂ}

/-- The nullvalues have no zeros in the upper half-plane. -/
theorem theta_ne {τ : ℂ} (h : 0 < τ.im) : th2 τ ≠ 0 ∧ th3 τ ≠ 0 ∧ th4 τ ≠ 0 := by
  have h3 : ∀ τ : ℂ, 0 < τ.im → th3 τ ≠ 0 := fun τ h => by
    have hn := norm_nome_lt h
    have h0 := nome_ne τ
    have hq : ‖nome τ ^ 2‖ < 1 := by rw [norm_pow]; exact pow_lt_one₀ (norm_nonneg _) hn two_ne_zero
    have key := MathlibExt.JacobiTripleProductAnalytic.jacobiTripleProduct (-(nome τ)⁻¹)
      (nome τ ^ 2)
      (neg_ne_zero.2 (inv_ne_zero h0)) (pow_ne_zero 2 h0) hq
    have e1 : th3 τ = MathlibExt.QPochhammerTheta.jacobiTheta (-(nome τ)⁻¹) (nome τ ^ 2) := by
      refine tsum_congr fun k => ?_
      have h1 : (k * k + k : ℤ) = MathlibExt.QPochhammerTheta.tri k * 2 := by
        have := Int.even_mul_succ_self k
        simp only [MathlibExt.QPochhammerTheta.tri]; rw [Int.ediv_mul_cancel]; · ring
        exact this.two_dvd
      have h2 : (-1 : ℂ) ^ k * (-(nome τ)⁻¹) ^ k = (nome τ) ^ (-k) := by
        rw [← mul_zpow, neg_one_mul, neg_neg, inv_zpow']
      have h3 : (nome τ ^ 2) ^ MathlibExt.QPochhammerTheta.tri k = nome τ ^ (k * k + k) := by
        rw [h1, mul_comm, zpow_mul]; rfl
      rw [MathlibExt.QPochhammerTheta.jacobiThetaTerm, mul_right_comm, h2, h3, ← zpow_add₀ h0,
        jacobiTheta₂_term, nome, ← Complex.exp_int_mul]
      congr 1; push_cast; ring
    rw [e1, key]
    have hp : ∀ x : ℂ, ‖x‖ < 1 → MathlibExt.QPochhammerTheta.qPochInf x (nome τ ^ 2) ≠ 0 :=
      fun x hx => MathlibExt.QEulerSeries.pochInf_ne_zero hq hx
    have e2 : nome τ ^ 2 * -(nome τ)⁻¹ = -nome τ := by field_simp
    refine mul_ne_zero (mul_ne_zero (hp _ ?_) (hp _ ?_)) (hp _ hq)
    · rw [e2, norm_neg]; exact hn
    · rw [inv_neg, inv_inv, norm_neg]; exact hn
  have h4 : ∀ τ : ℂ, 0 < τ.im → th4 τ ≠ 0 := fun τ h => by
    rw [← (theta_add_one τ).2.1]; exact h3 _ (by simpa using h)
  have h0 : τ ≠ 0 := fun e => by simp [e] at h
  have hi : 0 < (-1 / τ).im := by
    rw [neg_div, neg_im, one_div, inv_im, neg_div, neg_neg]
    exact div_pos h (normSq_pos.2 h0)
  refine ⟨?_, h3 τ h, h4 τ h⟩
  rw [th2_inv h0]
  refine mul_ne_zero (one_div_ne_zero ?_) (h4 _ hi)
  rw [Ne, cpow_eq_zero_iff]
  simp [h0]

end

end MathlibExt.SingularModuli

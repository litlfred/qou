import QOU.Transcendental.HeckeTemperleyLieb.KZHolonomy.BraidRepScalarExp
import QOU.Transcendental.MathlibExt.KZHolonomy.LinearODE.IsFundSolCommute

/-!
# The same scalar on the right

If moreover `e Ω_ab = r e` and `e P(s_j) = e`, then `e θ(σ_j) = e^{2πiκr} e` as well. `e` commutes
with every residue, hence with the KZ coefficient along `γ_j`, hence with its transport `T_j`
(`IsFundSol.commute`). From `θ(σ_j) e = P(s_j) T_j e = e^{2πiκr} e` and `P(s_j)² = 1`,
`T_j e = e^{2πiκr} e`, and `e θ(σ_j) = e P(s_j) T_j = e T_j = T_j e`.

Step 2b of the higher-spin Drinfeld–Kohno plan
(`docs/audits/2026-12-20-drinfeld-kohno-higher-spin-plan.md`, bean `qou-86jb`).

Archimedean step: T3 mul_kzBraidRepOf_eq_exp
-/

open Set Complex

namespace KZHolonomy

open QOU.MathlibExt.Braid

variable {m : ℕ} {A : Type*} [NormedRing A] [NormedAlgebra ℂ A] [CompleteSpace A]
  {P : Equiv.Perm (Fin (m + 1)) →* A} {Ω : Fin (m + 1) → Fin (m + 1) → A}

/-- **The generator acts by `e^{2πiκr}` on the right too.** -/
theorem mul_kzBraidRepOf_eq_exp (hΩ : General.FourT Ω) (κ : ℂ) (hP : General.Equivariant P Ω)
    (j : Fin m) {e : A} {r : ℂ} (hΩe : ∀ a b, Ω a b * e = r • e) (heΩ : ∀ a b, e * Ω a b = r • e)
    (hPe : P (adjSwap j) * e = e) (hePe : e * P (adjSwap j) = e) :
    e * (kzBraidRepOf hΩ κ hP (σ j) : A) = Complex.exp (2 * Real.pi * I * κ * r) • e := by
  have hleft := kzBraidRepOf_mul_eq_exp hΩ κ hP j hΩe hPe
  rw [kzBraidRepOf_σ] at hleft ⊢
  have hcomm : ∀ t ∈ Icc (0:ℝ) 1, Commute e (kzFormOf Ω κ (genPath j t) (genPath' j t)) := by
    intro t _
    rw [kzFormOf_apply, General.kzOpOf]
    refine Commute.smul_right (Commute.sum_right _ _ _ fun a _ =>
      Commute.sum_right _ _ _ fun b _ => Commute.smul_right ?_ _) _
    exact (heΩ a b).trans (hΩe a b).symm
  have hT := IsFundSol.commute (continuousOn_genCoeffOf hΩ κ j) (genFundOf_spec hΩ κ j) hcomm 1
    ⟨zero_le_one, le_rfl⟩
  have hsq : P (adjSwap j) * P (adjSwap j) = 1 := by
    rw [← map_mul, show adjSwap j * adjSwap j = 1 from Equiv.swap_mul_self _ _, map_one]
  have hTe : genFundOf hΩ κ j 1 * e = Complex.exp (2 * Real.pi * I * κ * r) • e := by
    have h2 := congrArg (P (adjSwap j) * ·) hleft
    simp only [← mul_assoc, hsq, one_mul, mul_smul_comm, hPe] at h2
    exact h2
  rw [← mul_assoc, hePe, hT.eq, hTe]

end KZHolonomy

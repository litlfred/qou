import BraidKnotOctonion.BMWCasimirResidue
import QOU.Transcendental.BraidKnotOctonion.KohnoBCDVectorMonodromy

/-!
# Kohno, Theorem 1.2.8 in types B, C, D: the transport equation of the KZ connection

`IsKZTransport X Y κ j U` says that `U` solves the transport equation of the KZ connection
`κ Σ_{a ≠ b} Ω_ab d log(z_a - z_b)` along the half-turn `γ_j`, with `U(0) = 1` and
`Ω_ab = Σ_c X_c^{(a)} Y_c^{(b)}` on `(ℂ^N)^{⊗(n+2)}`. For a spanning family `X` of `so(N)` or
`sp(N)` with trace-dual family `Y`, the coefficient is the KZ form with residues `½ (P_ab - K_ab)`
(`kzFormOf_casimir`).

-- Ref: [kohno1987] T. Kohno, Ann. Inst. Fourier 37 (1987) 139–160, Thm 1.2.8.

Archimedean step: T3 `kzFormOf_casimir`
-/

set_option autoImplicit false

namespace QOU.Mass.KohnoThm128

attribute [local instance 100] LieRing.ofAssociativeRing LieAlgebra.ofAssociativeAlgebra

open Set KZHolonomy KZHolonomy.General QOU.MathlibExt.Braid
open QOU.KohnoBCD QOU.KohnoBCD.BMWTensor QOU.KohnoBCD.RMatrixBraid
open HeckeTemperleyLieb.YangBaxterBraidAction

variable {N n : ℕ}

/-- The flip of the factors `j`, `j + 1`. -/
noncomputable def flipAt (N n : ℕ) (j : Fin (n + 1)) : Op N n :=
  opA N n (strand (TensorProduct.comm ℂ (Fin N → ℂ) (Fin N → ℂ)).toLinearMap n j)

/-- `U` is a transport along the half-turn `γ_j` of the KZ connection with residues
`Ω_ab = Σ_c X_c^{(a)} Y_c^{(b)}`: `U(0) = 1` and
`U' = κ Σ_{a ≠ b} (γ_a' - γ_b') / (γ_a - γ_b) Ω_ab U` on `[0, 1]`. -/
def IsKZTransport {r : ℕ} (X Y : Fin r → Module.End ℂ (Fin N → ℂ)) (κ : ℂ) (j : Fin (n + 1))
    (U : ℝ → Op N n) : Prop :=
  U 0 = 1 ∧ ∀ t ∈ Icc (0 : ℝ) 1, HasDerivWithinAt U
    ((∑ a, ∑ b, if a = b then 0 else
      (κ * ((genPath' j t a - genPath' j t b) / (genPath j t a - genPath j t b))) •
        opA N n (casimirAt (n + 2) X Y a b)) * U t) (Icc 0 1) t

/-- The KZ form with residues `½ (P_ab - K_ab)`, along a half-turn, in terms of the Casimir. -/
lemma kzFormOf_casimir {ε : ℤˣ} {d : ℂˣ → Fin N → ℂˣ} (h : IsVectorFamily ε d) {r : ℕ}
    {X Y : Fin r → Module.End ℂ (Fin N → ℂ)} (hY : ∀ a, Y a ∈ formLie (d 1))
    (hspan : (formLie (d 1)).toSubmodule ≤ Submodule.span ℂ (range X))
    (hdual : ∀ a b, LinearMap.trace ℂ _ (X a * Y b) = if a = b then 1 else 0) (κ : ℂ)
    (j : Fin (n + 1)) (t : ℝ) :
    kzFormOf (brauerRes (permIn (opA N n)) ((sgn ℂ ε : ℂ) •
        opA N n (strand (capCup (cupT (d 1)) (capT (d 1))) n 0)) (2 : ℂ)⁻¹) κ
        (genPath j t) (genPath' j t) =
      ∑ a, ∑ b, if a = b then 0 else
        (κ * ((genPath' j t a - genPath' j t b) / (genPath j t a - genPath j t b))) •
          opA N n (casimirAt (n + 2) X Y a b) := by
  have h0 {A : Type} [AddCommGroup A] [Module ℂ A] (x : A) : κ • (0 : ℂ) • x = 0 := by
    rw [zero_smul, smul_zero]
  rw [kzFormOf_apply, General.kzOpOf, Finset.smul_sum]
  refine Finset.sum_congr rfl fun a _ => ?_
  rw [Finset.smul_sum]
  refine Finset.sum_congr rfl fun b _ => ?_
  by_cases hab : a = b
  · subst hab
    rw [if_pos rfl, dlogPair_self]
    exact h0 _
  · rw [if_neg hab, casimir_site_eq_brauerRes h (mul_inv_cancel₀ two_ne_zero) hY hspan hdual _ hab,
      smul_smul]
    rfl

end QOU.Mass.KohnoThm128

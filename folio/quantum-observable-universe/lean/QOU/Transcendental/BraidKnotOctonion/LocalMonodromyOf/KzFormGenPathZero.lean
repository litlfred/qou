import QOU.Transcendental.BraidKnotOctonion.LocalMonodromyOf.CseriesMc

/-!
# Local monodromy for any residues, step 4: the KZ coefficient along `γ₀`

For symmetric residues, `ω(γ₀(t))(γ₀'(t)) = iπ · M(e^{iπt})`.

Archimedean step: T2 kzFormOf_genPath_zero
-/

set_option autoImplicit false

namespace KZHolonomy.LocalMonodromyOf

open Set Complex Finset _root_.KZHolonomy QOU.MathlibExt.Braid QOU.KZ.FuchsianFormal
  QOU.KZ.FuchsianAnalytic QOU.KZ.KZComplex QOU.Mass.KZTwoStrandHecke
open KZHolonomy.LocalMonodromy (aSp three_le_norm_aSp aSp_ne_zero norm_inv_aSp_le spec
  spec_ne_zero spec_ne_one formalSol_sym norm_eArc)

variable {A : Type*} [NormedRing A] [NormedAlgebra ℂ A]
variable {m : ℕ} (Ω : Fin (m + 2) → Fin (m + 2) → A) (κ : ℂ)

open KZHolonomy.LocalMonodromy (dkl d01 d0k d1k)

section Path
variable (t : ℝ)
local notation "Z" => genPath (0 : Fin (m + 1)) t
local notation "Z'" => genPath' (0 : Fin (m + 1)) t

/-- **The KZ coefficient along `γ₀`**: `ω(γ₀(t))(γ₀'(t)) = iπ · M(e^{iπt})`. -/
theorem kzFormOf_genPath_zero (hΩ : ∀ a b, Ω a b = Ω b a) :
    kzFormOf Ω κ (genPath (0 : Fin (m + 1)) t) (genPath' (0 : Fin (m + 1)) t) =
      ((Real.pi : ℂ) * I) • Xf Ω κ (eArc t) := by
  rw [kzFormOf_apply]
  have hop : General.kzOpOf Ω (dlogPair Z Z') = ∑ a, ∑ b, dlogPair Z Z' a b • Ω a b := rfl
  rw [hop]
  simp only [Fin.sum_univ_succ, Fin.succ_zero_eq_one, dlogPair_self, zero_smul, zero_add]
  have hs : ∀ k : Fin m, (k.succ.succ : Fin (m + 2)) = spec k := fun _ => rfl
  simp only [hs, dkl, zero_smul, Finset.sum_const_zero, add_zero]
  rw [dlogPair_comm Z Z' 1 0, hΩ 1 0, d01]
  simp only [fun k => dlogPair_comm Z Z' (spec k) 0, fun k => dlogPair_comm Z Z' (spec k) 1,
    fun k => hΩ (spec k) 0, fun k => hΩ (spec k) 1, d0k, d1k, Finset.sum_add_distrib]
  set U0 := ∑ k : Fin m, (eArc t / (eArc t + aSp k)) • Ω 0 (spec k)
  set U1 := ∑ k : Fin m, (eArc t / (eArc t - aSp k)) • Ω 1 (spec k)
  have e0 : ∑ k : Fin m, (Real.pi * I * (eArc t / (eArc t + aSp k))) • Ω 0 (spec k) =
      ((Real.pi : ℂ) * I) • U0 := by
    simp only [U0, Finset.smul_sum, smul_smul]
  have e1 : ∑ k : Fin m, (Real.pi * I * (eArc t / (eArc t - aSp k))) • Ω 1 (spec k) =
      ((Real.pi : ℂ) * I) • U1 := by
    simp only [U1, Finset.smul_sum, smul_smul]
  have eX : Xf Ω κ (eArc t) = (2 * κ) • Ω 0 1 + (2 * κ) • U0 + (2 * κ) • U1 := by
    simp only [Xf, U0, U1, smul_add, Finset.smul_sum, Finset.sum_add_distrib, add_assoc]
  rw [e0, e1, eX]
  module

end Path

end KZHolonomy.LocalMonodromyOf

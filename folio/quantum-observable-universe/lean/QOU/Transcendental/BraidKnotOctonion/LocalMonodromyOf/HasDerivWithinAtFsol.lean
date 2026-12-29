import QOU.Transcendental.BraidKnotOctonion.LocalMonodromyOf.U2Spec

/-!
# Local monodromy for any residues, step 6: `F` solves the transport equation along `γ₀`

Archimedean step: T2 hasDerivWithinAt_Fsol
-/

set_option autoImplicit false

namespace KZHolonomy.LocalMonodromyOf

open Set Complex Finset _root_.KZHolonomy QOU.MathlibExt.Braid QOU.KZ.FuchsianFormal
  QOU.KZ.FuchsianAnalytic QOU.KZ.KZComplex QOU.Mass.KZTwoStrandHecke
open KZHolonomy.LocalMonodromy (aSp three_le_norm_aSp aSp_ne_zero norm_inv_aSp_le spec
  spec_ne_zero spec_ne_one formalSol_sym norm_eArc)

variable {A : Type*} [NormedRing A] [NormedAlgebra ℂ A]
variable {m : ℕ} (Ω : Fin (m + 2) → Fin (m + 2) → A) (κ : ℂ)
variable [CompleteSpace A]

lemma hasDerivWithinAt_Fsol (hΩ : ∀ a b, Ω a b = Ω b a) (hNR : NonResonant (Mc Ω κ 0)) (t : ℝ)
    (ht : t ∈ Icc (0 : ℝ) 1) :
    HasDerivWithinAt (Fsol Ω κ hNR)
      (kzFormOf Ω κ (genPath (0 : Fin (m + 1)) t) (genPath' (0 : Fin (m + 1)) t) *
        Fsol Ω κ hNR t) (Icc 0 1) t := by
  have hbH := boundedOn_Hc Ω κ hNR
  have hbM := boundedOn_Mc Ω κ 2 (by norm_num)
  have he2 : ‖eArc t‖ < 2 := by rw [norm_eArc]; norm_num
  have he3 : ‖eArc t‖ < 3 := by rw [norm_eArc]; norm_num
  have hH := (hasDerivAt_cseries hbH he2).scomp t (hasDerivAt_eArc t)
  have hU := (U2_spec Ω κ).2 t ht
  have hprod := hH.hasDerivWithinAt.mul hU
  unfold Fsol
  convert hprod using 1
  all_goals try (funext w; rfl)
  have hg := gauge_cseries hbM hbH (formalSol_isFormalGauge (Mc Ω κ) hNR) he2
  rw [← smul_deriv_cseries] at hg
  have hD : eArc' t • ∑' n : ℕ, ((n : ℂ) * eArc t ^ (n - 1)) • Hc Ω κ hNR n =
      ((Real.pi : ℂ) * I) • (cseries (Mc Ω κ) (eArc t) * cseries (Hc Ω κ hNR) (eArc t) -
        cseries (Hc Ω κ hNR) (eArc t) * Mc Ω κ 0) := by
    rw [eArc'_eq, mul_smul, eq_sub_of_add_eq hg]
  have hR : θk κ • Ω 0 1 = ((Real.pi : ℂ) * I) • Mc Ω κ 0 := by
    simp only [θk, Mc, McGenOf, smul_smul]; congr 1; ring
  rw [kzFormOf_genPath_zero Ω κ t hΩ, ← cseries_Mc Ω κ _ he3, Function.comp_apply, hD, hR]
  simp only [sub_mul, smul_mul_assoc, mul_smul_comm, mul_assoc]
  module

end KZHolonomy.LocalMonodromyOf

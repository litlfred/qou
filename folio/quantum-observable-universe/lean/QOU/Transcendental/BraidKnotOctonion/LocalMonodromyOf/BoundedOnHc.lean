import QOU.Transcendental.BraidKnotOctonion.LocalMonodromyOf.BoundedOnMc

/-!
# Local monodromy for any residues: `H` is bounded on `|u| < 2`

Archimedean step: T2 boundedOn_Hc
-/

set_option autoImplicit false

namespace KZHolonomy.LocalMonodromyOf

open Set Complex Finset _root_.KZHolonomy QOU.MathlibExt.Braid QOU.KZ.FuchsianFormal
  QOU.KZ.FuchsianAnalytic QOU.KZ.KZComplex QOU.Mass.KZTwoStrandHecke
open KZHolonomy.LocalMonodromy (aSp three_le_norm_aSp aSp_ne_zero norm_inv_aSp_le spec
  spec_ne_zero spec_ne_one formalSol_sym norm_eArc)

variable {A : Type*} [NormedRing A] [NormedAlgebra ℂ A]
variable {m : ℕ} (Ω : Fin (m + 2) → Fin (m + 2) → A) (κ : ℂ)

open QOU.KZ.FuchsianConvergence in
lemma boundedOn_Hc (hNR : NonResonant (Mc Ω κ 0)) : BoundedOn (Hc Ω κ hNR) 2 := by
  intro s hs0 hs
  exact bounded_weighted (Mc Ω κ) _ (formalSol_zero _ hNR) (formalSol_isFormalGauge _ hNR)
    (Cb Ω κ) (1 / 3) s (Cb_nonneg Ω κ) (by norm_num) hs0 (by linarith) (norm_Mc_le Ω κ)


end KZHolonomy.LocalMonodromyOf

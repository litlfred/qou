import QOU.Transcendental.BraidKnotOctonion.LocalMonodromyOf.HasSumMc

/-!
# Local monodromy for any residues, step 3: `cseries M = M(u)`

Archimedean step: T2 cseries_Mc
-/

set_option autoImplicit false

namespace KZHolonomy.LocalMonodromyOf

open Set Complex Finset _root_.KZHolonomy QOU.MathlibExt.Braid QOU.KZ.FuchsianFormal
  QOU.KZ.FuchsianAnalytic QOU.KZ.KZComplex QOU.Mass.KZTwoStrandHecke
open KZHolonomy.LocalMonodromy (aSp three_le_norm_aSp aSp_ne_zero norm_inv_aSp_le spec
  spec_ne_zero spec_ne_one formalSol_sym norm_eArc)

variable {A : Type*} [NormedRing A] [NormedAlgebra ℂ A]
variable {m : ℕ} (Ω : Fin (m + 2) → Fin (m + 2) → A) (κ : ℂ)

lemma cseries_Mc [CompleteSpace A] (u : ℂ) (hu : ‖u‖ < 3) : cseries (Mc Ω κ) u = Xf Ω κ u :=
  (hasSum_Mc Ω κ u hu).tsum_eq

end KZHolonomy.LocalMonodromyOf

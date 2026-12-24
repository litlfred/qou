import QOU.Transcendental.BraidKnotOctonion.LocalMonodromyOf.ConjOfNonResonant
import QOU.Transcendental.BraidKnotOctonion.LocalMonodromyOf.ContinuousKzBraidRepOfSigma
import BraidKnotOctonion.SpectralRootDefect

/-!
# Local monodromy for any residues: root defects with continuous roots are continuous

Archimedean step: T2 continuous_rootDefect
-/

set_option autoImplicit false

namespace KZHolonomy.LocalMonodromyOf

open Set Complex Finset _root_.KZHolonomy QOU.MathlibExt.Braid QOU.KZ.FuchsianFormal
  QOU.KZ.FuchsianAnalytic QOU.KZ.KZComplex QOU.Mass.KZTwoStrandHecke
open KZHolonomy.LocalMonodromy (aSp three_le_norm_aSp aSp_ne_zero norm_inv_aSp_le spec
  spec_ne_zero spec_ne_one formalSol_sym norm_eArc)

variable {A : Type*} [NormedRing A] [NormedAlgebra ℂ A]
variable {m : ℕ} (Ω : Fin (m + 2) → Fin (m + 2) → A) (κ : ℂ)

open QOU.KohnoBCD.RootDefect

variable [CompleteSpace A]

lemma continuous_rootDefect {d : ℕ} {f : ℂ → A} (hf : Continuous f) (r : Fin d → ℂ → ℂ)
    (hr : ∀ i, Continuous (r i)) : Continuous fun κ => rootDefect (fun i => r i κ) (f κ) := by
  induction d with
  | zero => simp only [rootDefect_zero]; exact continuous_const
  | succ d ih =>
    simp only [rootDefect_succ]
    exact (hf.sub ((algebraMapCLM ℂ A).continuous.comp (hr 0))).mul
      (ih (fun i => r i.succ) fun i => hr i.succ)


end KZHolonomy.LocalMonodromyOf

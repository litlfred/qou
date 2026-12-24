import QOU.Transcendental.BraidKnotOctonion.LocalMonodromyOf.RootDefectAll
import QOU.Transcendental.BraidKnotOctonion.KZTwoStrandSpectral.SpecSolIsFundSol

/-!
# Local monodromy for any residues: the two-point transport of a spectral residue

Archimedean step: T2 U2_eq_specSol
-/

set_option autoImplicit false

namespace KZHolonomy.LocalMonodromyOf

open Set Complex Finset _root_.KZHolonomy QOU.MathlibExt.Braid QOU.KZ.FuchsianFormal
  QOU.KZ.FuchsianAnalytic QOU.KZ.KZComplex QOU.Mass.KZTwoStrandHecke
open KZHolonomy.LocalMonodromy (aSp three_le_norm_aSp aSp_ne_zero norm_inv_aSp_le spec
  spec_ne_zero spec_ne_one formalSol_sym norm_eArc)

variable {A : Type*} [NormedRing A] [NormedAlgebra ℂ A]
variable {m : ℕ} (Ω : Fin (m + 2) → Fin (m + 2) → A) (κ : ℂ)

open KZHolonomy.TwoStrandSpectral

variable [CompleteSpace A]

/-- The two-point transport of a spectral residue is the spectral exponential. -/
lemma U2_eq_specSol {ι : Type*} [Fintype ι] [DecidableEq ι] (lam : ι → ℂ) {e : ι → A}
    (he1 : ∑ j, e j = 1) (hee : ∀ i j, e i * e j = if i = j then e j else 0)
    (hspec : Ω 0 1 = ∑ j, lam j • e j) : U2 Ω κ 1 = specSol lam e (θk κ) 1 := by
  have h := U2_spec Ω κ
  rw [hspec] at h
  exact h.eqOn continuousOn_const (specSol_isFundSol lam (θk κ) he1 hee) ⟨zero_le_one, le_rfl⟩


end KZHolonomy.LocalMonodromyOf

import QOU.Transcendental.BraidKnotOctonion.LocalMonodromyOf.U2EqSpecSol
import BraidKnotOctonion.NonResonantSpectral

/-!
# Local monodromy for any residues: the resonant couplings of a spectral residue are countable

Archimedean step: T2 countable_resonant_spectral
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

/-- The resonant couplings of a spectral residue form a countable set. -/
lemma countable_resonant_spectral {ι : Type*} [Fintype ι] [DecidableEq ι] (lam : ι → ℂ)
    {e : ι → A} (he1 : ∑ j, e j = 1) (hee : ∀ i j, e i * e j = if i = j then e j else 0)
    (hspec : Ω 0 1 = ∑ j, lam j • e j) : {κ : ℂ | ¬ NonResonant (Mc Ω κ 0)}.Countable := by
  refine (Set.countable_range
    (fun p : ℕ × ι × ι => (p.1 : ℂ) / (2 * (lam p.2.1 - lam p.2.2)))).mono ?_
  intro κ hκ
  by_contra hne
  apply hκ
  have hM : Mc Ω κ 0 = ∑ j, (2 * κ * lam j) • e j := by
    simp only [Mc, McGenOf, hspec, Finset.smul_sum, smul_smul]
  rw [hM]
  refine nonResonant_spectral _ he1 hee fun k hk i j => isUnit_iff_ne_zero.2 fun h => hne ?_
  have hd : lam i - lam j ≠ 0 := by
    intro h0
    have : (k : ℂ) = 0 := by linear_combination h + 2 * κ * h0
    exact hk.ne' (by exact_mod_cast this)
  refine ⟨(k, i, j), ?_⟩
  simp only
  rw [div_eq_iff (mul_ne_zero two_ne_zero hd)]
  linear_combination h


end KZHolonomy.LocalMonodromyOf

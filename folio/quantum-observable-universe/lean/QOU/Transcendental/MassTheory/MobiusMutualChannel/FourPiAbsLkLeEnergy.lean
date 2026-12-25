import QOU.Transcendental.MassTheory.MobiusMutualChannel.GaussIntegrandLeMutualIntegrand
import QOU.MassTheory.MobiusEnergy
import MathlibExt.CrossingModelPairLocality
import Mathlib.MeasureTheory.Integral.IntervalIntegral.Basic
import QOU.Core.MobiusMutualChannelAlgebra

/-!
# `MobiusMutualChannel`, step 14 of 25: `four_pi_abs_lk_le_energy`

Split from `QOU.Transcendental.MassTheory.MobiusMutualChannel` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 four_pi_abs_lk_le_energy
-/

set_option autoImplicit false


namespace QOU

open MeasureTheory
namespace MobiusMutualChannel
variable {M : Type*}

/-- **`4π |lk| ≤ E_mutual`** — the link analogue of BFHW's Theorem D.

    Hypotheses, all visible and none of them the conclusion:

    * `hmono` / `hneg` — the integral is monotone and odd. Standard properties
      of the Lebesgue integral; abstracted so this statement does not depend on
      which integral is used.
    * `hgauss` — **Gauss's integral formula** `∫ gauss = 4π·lk`. Classical, and
      the one genuinely assumed input.
    * `hdom` — the pointwise domination, **proved** in §9b for the ℝ³
      integrands.

    The derivation is `|∫ g| ≤ ∫ |g| ≤ ∫ e`; the content is that `hdom` is
    available at all, and that is §9b's determinant estimate. -/
theorem four_pi_abs_lk_le_energy {Ω : Type*}
    (I : (Ω → ℝ) → ℝ) (gauss energy : Ω → ℝ) (lk : ℝ)
    (hmono : ∀ f g : Ω → ℝ, (∀ x, f x ≤ g x) → I f ≤ I g)
    (hneg : ∀ f : Ω → ℝ, I (fun x => -f x) = - I f)
    (hgauss : I gauss = 4 * Real.pi * lk)
    (hdom : ∀ x, |gauss x| ≤ energy x) :
    4 * Real.pi * |lk| ≤ I energy := by
  have hup : I gauss ≤ I energy :=
    hmono _ _ fun x => le_trans (le_abs_self _) (hdom x)
  have hdown : - I gauss ≤ I energy := by
    rw [← hneg]
    exact hmono _ _ fun x => le_trans (neg_le_abs _) (hdom x)
  have hpi : (0 : ℝ) < 4 * Real.pi := by positivity
  calc 4 * Real.pi * |lk| = |4 * Real.pi * lk| := by
        rw [abs_mul, abs_of_pos hpi]
    _ = |I gauss| := by rw [hgauss]
    _ ≤ I energy := abs_le.mpr ⟨by linarith, hup⟩

/-! ### §9d  The bound is empty on a pairwise-unlinked pair -/


end MobiusMutualChannel

end QOU

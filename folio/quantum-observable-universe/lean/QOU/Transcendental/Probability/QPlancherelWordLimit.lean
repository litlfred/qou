import BraidKnotOctonion.QPlancherelWordLaw
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Analysis.Normed.Module.Basic

/-!
# The shape of a word of geometric letters has the q-Plancherel law

As the alphabet `0, …, m-1` grows, the mean over words of a function of the insertion shape tends
to its mean under `M_{n,q}`.

Archimedean step: T3 tendsto_sum_words

Reference: V. Féray, P.-L. Méliot, *Asymptotics of q-Plancherel measures*, arXiv 1001.2180v2.
-/

set_option autoImplicit false

open Finset Filter Topology QOU.Mathlib

namespace QOU.QPlancherelProcess

/-- **The shape of a random word has the q-Plancherel law.** -/
-- Ref: [feray-meliot2012] Definition 1
theorem tendsto_sum_words {q : ℝ} (h0 : 0 < q) (h1 : q < 1) {E : Type*} [NormedAddCommGroup E]
    [NormedSpace ℝ E] {n : ℕ} (f : Level n → E) :
    Tendsto (fun m => ∑ w : Fin n → Fin m, wordWeight q w • f (wordShape w)) atTop
      (𝓝 (∑ μ : Level n, qPlancherel q μ.1 • f μ)) := by
  have hq : ∀ k, 0 < k → IsUnit (qnum q k) := fun k hk => (qnum_pos h0 hk).ne'.isUnit
  simp only [sum_words_shape]
  refine tendsto_finset_sum _ fun μ _ => Tendsto.smul_const ?_ _
  have hz : Tendsto (fun m : ℕ => 1 - (1 - q ^ m) ^ n) atTop (𝓝 0) := by
    have := ((tendsto_pow_atTop_nhds_zero_of_lt_one h0.le h1).const_sub 1).pow n |>.const_sub 1
    simpa using this
  have h := squeeze_zero (fun m => sub_nonneg.mpr (wordMass_le h0 h1 hq m μ))
    (fun m => qPlancherel_sub_wordMass_le h0 h1 hq m μ) hz
  simpa using h.const_sub (qPlancherel q μ.1)

end QOU.QPlancherelProcess

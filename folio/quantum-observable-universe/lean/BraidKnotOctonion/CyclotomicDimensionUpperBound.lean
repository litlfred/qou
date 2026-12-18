import Mathlib.LinearAlgebra.Dimension.RankNullity
import Mathlib.LinearAlgebra.Finsupp.LinearCombination
import Mathlib.LinearAlgebra.Quotient.Basic
import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas

set_option autoImplicit false

/-!
# Upper bound for the cyclotomic dimension count

The counting step behind `prop:cyclotomic-dimension-upper-bound`: in a
`ℚ`-vector space `W` (for the folio, `ℝ` viewed over `ℚ`), take a subspace
`L` (the Tate line plus the `ζ(n)` line) and two families `re`, `im`
indexed by the `m = (K - 1)/2` conjugate pairs. If every wrong-parity value
`im j` lies in `L`, the image of the span of all `2m` values in `W ⧸ L`
has dimension at most `m`; if moreover the orbit sum `∑ re j` lies in `L`,
it has dimension at most `m - 1`. The analytic inputs (Jonquière
Tate-rationality and the orbit sum) enter only as the two hypotheses.
-/

namespace QOU.BraidKnot.CyclotomicDimensionUpperBound

open Submodule

variable {W : Type*} [AddCommGroup W] [Module ℚ W] (L : Submodule ℚ W)

/-- The `ℚ`-linear map `c ↦ ∑ c_j • [re j]` into `W ⧸ L`. -/
noncomputable def comb {m : ℕ} (re : Fin m → W) : (Fin m → ℚ) →ₗ[ℚ] W ⧸ L :=
  Fintype.linearCombination ℚ (fun j => L.mkQ (re j))

/-- The image of the candidate span in `W ⧸ L`. -/
noncomputable def newSpan {m : ℕ} (re im : Fin m → W) : Submodule ℚ (W ⧸ L) :=
  map L.mkQ (span ℚ (Set.range re ∪ Set.range im))

lemma newSpan_le_range {m : ℕ} (re im : Fin m → W) (him : ∀ j, im j ∈ L) :
    newSpan L re im ≤ LinearMap.range (comb L re) := by
  rw [newSpan, map_span, span_le]
  rintro _ ⟨w, hw | hw, rfl⟩
  · obtain ⟨j, rfl⟩ := hw
    refine ⟨Pi.single j 1, ?_⟩
    simp [comb, Fintype.linearCombination_apply_single]
  · obtain ⟨j, rfl⟩ := hw
    have : L.mkQ (im j) = 0 := (Submodule.Quotient.mk_eq_zero L).mpr (him j)
    simp [this]

/-- Wrong-parity values in `L` leave at most `m` new dimensions. -/
theorem finrank_newSpan_le {m : ℕ} (re im : Fin m → W) (him : ∀ j, im j ∈ L) :
    Module.finrank ℚ (newSpan L re im) ≤ m := by
  calc Module.finrank ℚ (newSpan L re im)
      ≤ Module.finrank ℚ (LinearMap.range (comb L re)) :=
        Submodule.finrank_mono (newSpan_le_range L re im him)
    _ ≤ Module.finrank ℚ (Fin m → ℚ) := LinearMap.finrank_range_le _
    _ = m := by simp

/-- With the orbit sum in `L` as well, at most `m - 1` new dimensions. -/
theorem finrank_newSpan_le_pred {m : ℕ} (re im : Fin m → W) (him : ∀ j, im j ∈ L)
    (hsum : ∑ j, re j ∈ L) :
    Module.finrank ℚ (newSpan L re im) ≤ m - 1 := by
  rcases Nat.eq_zero_or_pos m with rfl | hm
  · exact (finrank_newSpan_le L re im him).trans (by simp)
  have hker : (fun _ => (1 : ℚ)) ∈ LinearMap.ker (comb L re) := by
    rw [LinearMap.mem_ker, comb, Fintype.linearCombination_apply]
    simp only [one_smul]
    rw [← map_sum]
    exact (Submodule.Quotient.mk_eq_zero L).mpr hsum
  have hne : (fun _ : Fin m => (1 : ℚ)) ≠ 0 := by
    intro h
    have := congrFun h ⟨0, hm⟩
    simp at this
  have hk : 1 ≤ Module.finrank ℚ (LinearMap.ker (comb L re)) := by
    rw [Nat.one_le_iff_ne_zero, Ne, Submodule.finrank_eq_zero]
    intro h
    apply hne
    have : (fun _ : Fin m => (1 : ℚ)) ∈ (⊥ : Submodule ℚ (Fin m → ℚ)) := h ▸ hker
    simpa using this
  have hrn := LinearMap.finrank_range_add_finrank_ker (comb L re)
  have hdim : Module.finrank ℚ (Fin m → ℚ) = m := by simp
  have : Module.finrank ℚ (LinearMap.range (comb L re)) ≤ m - 1 := by omega
  exact (Submodule.finrank_mono (newSpan_le_range L re im him)).trans this

end QOU.BraidKnot.CyclotomicDimensionUpperBound

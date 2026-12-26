import Mathlib.Data.Finset.Powerset
import Mathlib.Algebra.BigOperators.Group.Finset.Basic

/-!
# Sums over the faces of a finite complex

A sum over the nonempty vertex sets that lie in some face of `F` equals the sum over the nonempty
subsets of the faces (`sum_subfaces`). The second form is a sum over a small explicit set, which
the kernel can evaluate when `F` is given by a table.
-/

set_option autoImplicit false

namespace MathlibExt.FaceCount

variable {V : Type*} [Fintype V] [DecidableEq V]

theorem sum_subfaces (F : Finset (Finset V)) (g : Finset V → ℤ) :
    ∑ T ∈ (Finset.univ : Finset V).powerset, (if T.Nonempty ∧ ∃ f ∈ F, T ⊆ f then g T else 0) =
      ∑ T ∈ (F.biUnion Finset.powerset).filter Finset.Nonempty, g T := by
  rw [← Finset.sum_filter]
  congr 1
  ext T
  simp only [Finset.mem_filter, Finset.mem_powerset, Finset.subset_univ, true_and,
    Finset.mem_biUnion]
  constructor
  · rintro ⟨hT, f, hf, hTf⟩
    exact ⟨⟨f, hf, hTf⟩, hT⟩
  · rintro ⟨⟨f, hf, hTf⟩, hT⟩
    exact ⟨hT, f, hf, hTf⟩

end MathlibExt.FaceCount

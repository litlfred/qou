import QOU.Transcendental.MassTheory.KZHolonomy.ConfGeneric.ExistsAvoidSubmodules

/-!
# `ConfGeneric`, step 4 of 9: `tieSub_ne_top`

Split from `QOU.Transcendental.MassTheory.KZHolonomy.ConfGeneric` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ConfGeneric.lean`.

Archimedean step: T1 tieSub_ne_top
-/

set_option autoImplicit false
namespace KZHolonomy

open Set Complex MeasureTheory Metric

variable {m : ℕ}
/-- The subspace `L₁ = L₂ = 0` of a pair of pairs. -/
noncomputable def tieSub (q : PairPair m) : Submodule ℝ (Fin (m + 1) → ℂ) :=
  LinearMap.ker (tieL q.1.1 q.1.2.1) ⊓ LinearMap.ker (tieL q.1.2.2.1 q.1.2.2.2)

lemma tieSub_ne_top (q : PairPair m) : tieSub q ≠ ⊤ := by
  obtain ⟨hab, hcd, hne⟩ := q.2
  obtain ⟨e, he, -⟩ := exists_sep hab hcd hne
  intro h
  have : e ∈ tieSub q := h ▸ Submodule.mem_top
  have := (Submodule.mem_inf.1 this).1
  rw [LinearMap.mem_ker, he] at this
  exact one_ne_zero this

end KZHolonomy

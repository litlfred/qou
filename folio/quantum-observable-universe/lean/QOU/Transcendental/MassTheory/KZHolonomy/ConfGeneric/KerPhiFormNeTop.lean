import QOU.Transcendental.MassTheory.KZHolonomy.ConfGeneric.PhiFormApply

/-!
# `ConfGeneric`, step 7 of 9: `ker_phiForm_ne_top`

Split from `QOU.Transcendental.MassTheory.KZHolonomy.ConfGeneric` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ConfGeneric.lean`.

Archimedean step: T1 ker_phiForm_ne_top
-/

set_option autoImplicit false
namespace KZHolonomy

open Set Complex MeasureTheory Metric

variable {m : ℕ}
lemma ker_phiForm_ne_top {x : Fin (m + 1) → ℂ} (hx : Generic x) (q : PairPair m) :
    LinearMap.ker (phiForm x q) ≠ ⊤ := by
  obtain ⟨hab, hcd, hne⟩ := q.2
  obtain ⟨e₁, he₁, he₁'⟩ := exists_sep hab hcd hne
  have hne' : ¬ ((q.1.2.2.1 = q.1.1 ∧ q.1.2.2.2 = q.1.2.1) ∨
      (q.1.2.2.1 = q.1.2.1 ∧ q.1.2.2.2 = q.1.1)) := by
    rintro (⟨h1, h2⟩ | ⟨h1, h2⟩)
    · exact hne (Or.inl ⟨h1.symm, h2.symm⟩)
    · exact hne (Or.inr ⟨h2.symm, h1.symm⟩)
  obtain ⟨e₂, he₂, he₂'⟩ := exists_sep hcd hab hne'
  intro htop
  have h1 : phiForm x q e₁ = 0 := LinearMap.mem_ker.1 (htop ▸ Submodule.mem_top)
  have h2 : phiForm x q e₂ = 0 := LinearMap.mem_ker.1 (htop ▸ Submodule.mem_top)
  rw [phiForm_apply, he₁, he₁'] at h1
  rw [phiForm_apply, he₂, he₂'] at h2
  apply hx q
  constructor <;> linarith

end KZHolonomy

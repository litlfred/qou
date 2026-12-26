import QOU.Transcendental.Representations.SU2Irreducibles.Alg

/-!
# The irreducible representations of `SU(2)` are the `V(n)`: `generators_mem`

Part of `QOU.Transcendental.Representations.SU2Irreducibles`.

Archimedean step: T3 `generators_mem`

-- Ref: [fulton-harris1991] Fulton, Harris, "Representation Theory", Lecture 11
-- Ref: [kassel1995] Kassel, "Quantum Groups", Ch. V
-/

set_option autoImplicit false

open TensorProduct Sl2Mod MeasureTheory SL2

namespace QOU.SU2

variable {G : Type*} [Group G] [TopologicalSpace G] (q : G →* SL2 ℂ)
variable {q}

namespace IsSU2

variable (h : IsSU2 q)
include h

lemma generators_mem : h.fa ∈ h.alg ∧ h.fb ∈ h.alg ∧ star h.fa ∈ h.alg ∧ star h.fb ∈ h.alg := by
  have e0 : ∀ g : SL2 ℂ, repV 1 g (vn ℂ 1 0) 0 = g.a := fun g => by rw [repV_vn_zero]; simp
  have e1 : ∀ g : SL2 ℂ, repV 1 g (vn ℂ 1 0) 1 = g.c := fun g => by rw [repV_vn_zero]; simp
  have e3 : ∀ g : SL2 ℂ, repV 1 g (vn ℂ 1 1) 1 = g.d := fun g => by
    have := congrFun (form_repV 1 g (vn ℂ 1 1)) (0, 1)
    rw [subst_apply, form_vn, form_apply] at this
    simpa [Fin.sum_univ_two] using this
  have e2 : ∀ g : SL2 ℂ, repV 1 g (vn ℂ 1 1) 0 = g.b := fun g => by
    rw [repV_zero, form_vn]; simp
  have ma : h.fa ∈ h.alg := by
    have : h.fa = h.coeff 1 (LinearMap.proj 0) (vn ℂ 1 0) := by ext x; exact (e0 _).symm
    rw [this]; exact h.coeff_mem _ _ _
  have mb : h.fb ∈ h.alg := by
    have : h.fb = h.coeff 1 (LinearMap.proj 0) (vn ℂ 1 1) := by ext x; exact (e2 _).symm
    rw [this]; exact h.coeff_mem _ _ _
  have mc : star h.fb ∈ h.alg := by
    have : star h.fb = h.coeff 1 (-LinearMap.proj 1) (vn ℂ 1 0) := by
      ext x
      change star (q x).b = -(repV 1 (q x) (vn ℂ 1 0) 1)
      rw [e1, (h.mem x).2, neg_neg]
    rw [this]; exact h.coeff_mem _ _ _
  have md : star h.fa ∈ h.alg := by
    have : star h.fa = h.coeff 1 (LinearMap.proj 1) (vn ℂ 1 1) := by
      ext x
      change star (q x).a = repV 1 (q x) (vn ℂ 1 1) 1
      rw [e3, (h.mem x).1]
    rw [this]; exact h.coeff_mem _ _ _
  exact ⟨ma, mb, md, mc⟩

end IsSU2

end QOU.SU2

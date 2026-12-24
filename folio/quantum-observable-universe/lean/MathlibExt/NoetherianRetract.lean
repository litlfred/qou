/-
Copyright (c) 2026 Carl Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.

# Noetherian retracts

`Subring.isNoetherianRing_of_retraction`: a subring with an additive retraction
that is right linear over it inherits left Noetherianity. Typical use: the
weight-zero part of a group-graded left Noetherian ring (here, a Segre product
inside a twisted tensor product) is left Noetherian.
-/
import Mathlib.RingTheory.Noetherian.Basic

namespace Subring

/-- **The Segre product inherits Noetherianity.** The Segre product
`⊕ₖ Aₖ ⊗ Bₖ` is the weight-zero part of the twisted tensor product `A ⊗_ψ B`
for the grading `deg(V) = 1`, `deg(W) = −1`, and the weight-zero projection `π`
is right linear over it. Abstractly: a subring `S` of a left Noetherian ring
`R` with an additive retraction `π : R → S` satisfying `π (r s) = π r · s` is
left Noetherian (`I ↦ R I` is a strict embedding of left ideals). So the
coloured strand algebra is Noetherian as soon as `A ⊗_ψ B` is; for a diagonal
crossing `ψ` this is a quantum affine 5-space, an iterated Ore extension. -/
theorem isNoetherianRing_of_retraction {R : Type*} [Ring R] (S : Subring R) (π : R →+ R)
    (hmem : ∀ r, π r ∈ S) (hS : ∀ s ∈ S, π s = s) (hlin : ∀ r, ∀ s ∈ S, π (r * s) = π r * s)
    [IsNoetherianRing R] : IsNoetherianRing S := by
  let F : Ideal S → Ideal R := fun I => Ideal.span ((fun s : S => (s : R)) '' I)
  have key : ∀ I : Ideal S, ∀ x ∈ F I, ∀ r : R, (⟨π (r * x), hmem _⟩ : S) ∈ I := by
    intro I x hx
    induction hx using Submodule.span_induction with
    | mem y hy =>
      obtain ⟨s, hs, rfl⟩ := hy
      intro r
      have : (⟨π (r * s), hmem _⟩ : S) = ⟨π r, hmem r⟩ * s := by
        ext; simp [hlin r s s.2]
      rw [this]; exact I.mul_mem_left _ hs
    | zero =>
      intro r
      have : (⟨π (r * 0), hmem _⟩ : S) = 0 := by ext; simp
      rw [this]; exact I.zero_mem
    | add x y _ _ hx hy =>
      intro r
      have : (⟨π (r * (x + y)), hmem _⟩ : S) = ⟨π (r * x), hmem _⟩ + ⟨π (r * y), hmem _⟩ := by
        ext; simp [mul_add]
      rw [this]; exact I.add_mem (hx r) (hy r)
    | smul a x _ hx =>
      intro r
      simpa [mul_assoc] using hx (r * a)
  have back : ∀ I : Ideal S, ∀ s : S, (s : R) ∈ F I → s ∈ I := by
    intro I s hs
    have := key I s hs 1
    simpa [hS s s.2] using this
  have mono : StrictMono F := by
    intro I J hIJ
    refine lt_of_le_of_ne (Ideal.span_mono (Set.image_mono hIJ.le)) ?_
    intro h
    obtain ⟨s, hsJ, hsI⟩ := Set.exists_of_ssubset hIJ
    exact hsI (back I s (h ▸ Ideal.subset_span ⟨s, hsJ, rfl⟩))
  rw [isNoetherianRing_iff, isNoetherian_iff']
  exact mono.wellFoundedGT

end Subring

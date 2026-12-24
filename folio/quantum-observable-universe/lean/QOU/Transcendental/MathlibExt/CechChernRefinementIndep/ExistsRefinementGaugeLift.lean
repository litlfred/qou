import QOU.Transcendental.MathlibExt.CechChernRefinementIndep.ExpπLogSection
import QOU.Transcendental.MathlibExt.CechChernClassH2
import QOU.Transcendental.MathlibExt.CechChernClassH2.CechChernEqOneIff
import QOU.Transcendental.MathlibExt.CechRealLiftRefinement.ExistsRefinementIsRealLift

/-!
# `CechChernRefinementIndep`, step 3 of 5: `exists_refinement_gaugeLift`

Split from `QOU.Transcendental.MathlibExt.CechChernRefinementIndep` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 exists_refinement_gaugeLift
-/


open CategoryTheory Opposite TopologicalSpace Filter Topology CentralExtension.CechGerbe

namespace CentralExtension


namespace Cech

variable {X : Type} [TopologicalSpace X]


/-- **Real logarithms of a 0-cochain after refinement.** For any family of
opens `W` covering `X` and any `U(1)`-valued 0-cochain `h`, there is an open
refinement `x ↦ Nₓ ∋ x` on which every `h` has a continuous real logarithm. -/
theorem exists_refinement_gaugeLift {K : Type} {W : K → Opens X} (hW : ∀ x, ∃ p, x ∈ W p)
    (h : ∀ p, (contPresheaf X _root_.Circle).obj (op (W p))) :
    ∃ (N : X → Opens X) (P : X → K) (g : ∀ x, N x ⟶ W (P x))
      (s : ∀ x, (contPresheaf X (Multiplicative ℝ)).obj (op (N x))),
      (∀ x, x ∈ N x) ∧
        ∀ x, (expExtension X).π.app (op (N x)) (s x) =
          (contPresheaf X _root_.Circle).map (g x).op (h (P x)) := by
  choose P hP using hW
  have hO : ∀ x, ∃ t : Set X, t ⊆ {z | ∃ hz : z ∈ W (P x),
      ‖(sec (h (P x)) ⟨z, hz⟩ : ℂ) - sec (h (P x)) ⟨x, hP x⟩‖ < 1 / 2} ∧ IsOpen t ∧ x ∈ t :=
    fun x => mem_nhds_iff.1 (nhds_close (W (P x)) (sec (h (P x))) ⟨x, hP x⟩)
  choose t ht hto hxt using hO
  let N : X → Opens X := fun x => ⟨t x, hto x⟩
  let g : ∀ x, N x ⟶ W (P x) := fun x => homOfLE fun z hz => (ht x hz).1
  have hf : ∀ x (z : N x),
      sec ((contPresheaf X _root_.Circle).map (g x).op (h (P x))) z ≠
        _root_.Circle.exp Real.pi * sec (h (P x)) ⟨x, hP x⟩ := by
    intro x z
    obtain ⟨_, hz⟩ := ht x z.2
    exact circle_ne_neg _ _ hz
  exact ⟨N, P, g, fun x => logSection _ _ (hf x), hxt, fun x => expπ_logSection _ _ _⟩

/-! ### Step 4: assembly -/

section Indep

variable (𝒰 : Cover.{0} (⊤ : Opens X))
  (γ : PresheafOfGroups.OneCocycle (contPresheaf X _root_.Circle) 𝒰.obj)


end Indep
end Cech
end CentralExtension

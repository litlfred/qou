import QOU.Transcendental.MathlibExt.CechChernRefinementIndep
import QOU.Transcendental.MathlibExt.CechChernClassH2
import QOU.Transcendental.MathlibExt.CechChernClassH2.CechChernEqOneIff
import QOU.Transcendental.MathlibExt.CechRealLiftRefinement

/-!
# `CechChernRefinementIndep`, step 2 of 5: `expπ_logSection`

Split from `QOU.Transcendental.MathlibExt.CechChernRefinementIndep` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 expπ_logSection
-/


open CategoryTheory Opposite TopologicalSpace Filter Topology CentralExtension.CechGerbe

namespace CentralExtension


namespace Cech

variable {X : Type} [TopologicalSpace X]


theorem expπ_logSection {T : Opens X} (w : _root_.Circle)
    (f : (contPresheaf X _root_.Circle).obj (op T)) (hf : ∀ x, sec f x ≠ w) :
    (expExtension X).π.app (op T) (logSection w f hf) = f := by
  apply ContinuousMap.ext
  intro x
  change _root_.Circle.exp (Multiplicative.toAdd (Multiplicative.ofAdd
    (Circle.localLog w (sec f x)))) = sec f x
  rw [toAdd_ofAdd]
  exact Circle.exp_localLog _ _


end Cech
end CentralExtension

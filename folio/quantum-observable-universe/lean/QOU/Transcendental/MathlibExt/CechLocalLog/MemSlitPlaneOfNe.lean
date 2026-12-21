import QOU.Transcendental.MathlibExt.CechChernClassReal
import QOU.Transcendental.MathlibExt.CechChernClassReal.ExistsNthRootIff
import Mathlib.Analysis.SpecialFunctions.Complex.Arg

/-!
# `CechLocalLog`, step 1 of 2: `mem_slitPlane_of_ne`

Split from `QOU.Transcendental.MathlibExt.CechLocalLog` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 mem_slitPlane_of_ne
-/

open CategoryTheory Opposite TopologicalSpace Complex
namespace CentralExtension
namespace Circle

/-- A point of the circle other than `-1 = e^{iπ}` lies in the slit plane. -/
theorem mem_slitPlane_of_ne (h : _root_.Circle) (hh : h ≠ _root_.Circle.exp Real.pi) :
    (h : ℂ) ∈ slitPlane := by
  rw [mem_slitPlane_iff_arg]
  refine ⟨fun harg => hh ?_, _root_.Circle.coe_ne_zero h⟩
  rw [← _root_.Circle.exp_arg h, harg]

end Circle

namespace Cech

variable {X : Type} [TopologicalSpace X] {I : Type} {U : I → Opens X}

/-- Each transition function `γᵢⱼ` misses the point `wᵢⱼ` of the circle, on
every test open. -/
def AvoidsPoints (γ : PresheafOfGroups.OneCocycle (contPresheaf X _root_.Circle) U)
    (w : I → I → _root_.Circle) : Prop :=
  ∀ (i j : I) ⦃T : Opens X⦄ (a : T ⟶ U i) (b : T ⟶ U j) (x : T), sec (γ.ev i j a b) x ≠ w i j
end Cech
end CentralExtension

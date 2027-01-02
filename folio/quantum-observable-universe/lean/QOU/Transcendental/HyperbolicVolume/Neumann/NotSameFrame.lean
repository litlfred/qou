import QOU.Core.SlTwoEntries
import QOU.Transcendental.HyperbolicVolume.Neumann.DensityComp
import QOU.Transcendental.HyperbolicVolume.Neumann.LinkComplementDense
import QOU.Transcendental.HyperbolicVolume.Neumann.PoincareExtJacobian

/-!
# Different frames stay different nearby

Archimedean step: T3 eventually_not_sameFrame
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open QOU.Core.SlTwoEntries
open Filter Topology Set
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume

attribute [local instance] mobiusAction

variable {Γ : Subgroup SL2C}

/-- Two matrices do not give the same frame on an open set. -/
theorem eventually_not_sameFrame {X : Type*} [TopologicalSpace X] {u v : X → SL2C} {p : X} (hu : ∀ i j, ContinuousAt (fun q => u q i j) p)
    (hv : ∀ i j, ContinuousAt (fun q => v q i j) p) (h : ¬ SameFrame (u p) (v p)) : ∀ᶠ q in 𝓝 p, ¬ SameFrame (u q) (v q) := by
  obtain ⟨h1, h2⟩ := not_or.1 h
  obtain ⟨i, j, hij⟩ : ∃ i j, u p i j - v p i j ≠ 0 := by
    by_contra hc
    push_neg at hc
    exact h1 (sl_ext fun i j => sub_eq_zero.1 (hc i j))
  obtain ⟨k, l, hkl⟩ : ∃ k l, u p k l + v p k l ≠ 0 := by
    by_contra hc
    push_neg at hc
    exact h2 (sl_ext fun i j => eq_neg_of_add_eq_zero_left (hc i j))
  filter_upwards [((hu i j).sub (hv i j)).eventually_ne hij, ((hu k l).add (hv k l)).eventually_ne hkl] with q h3 h4
  rintro (h5 | h5)
  · exact h3 (sub_eq_zero.2 (congrFun₂ (congrArg Subtype.val h5) i j))
  · exact h4 (eq_neg_iff_add_eq_zero.1 (congrFun₂ (congrArg Subtype.val h5) k l))

end QOU.HyperbolicVolume.Neumann

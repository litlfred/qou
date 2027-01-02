import QOU.Core.SlTwoEntries
import QOU.Transcendental.HyperbolicVolume.Neumann.DensityComp
import QOU.Transcendental.HyperbolicVolume.Neumann.LinkComplementDense
import QOU.Transcendental.HyperbolicVolume.Neumann.PoincareExtJacobian
import QOU.Transcendental.HyperbolicVolume.Neumann.NotSameFrame

/-!
# Two continuous maps with the same frame agree up to a constant sign

Archimedean step: T3 eventually_eq_or_neg
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open QOU.Core.SlTwoEntries
open Filter Topology Set
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume

attribute [local instance] mobiusAction

variable {Γ : Subgroup SL2C}

/-- The sign between two continuous lifts of a frame field is locally constant. -/
theorem eventually_eq_or_neg {X : Type*} [TopologicalSpace X] {u v : X → SL2C} {p : X} (hu : ∀ i j, ContinuousAt (fun q => u q i j) p)
    (hv : ∀ i j, ContinuousAt (fun q => v q i j) p) (h : ∀ᶠ q in 𝓝 p, SameFrame (u q) (v q)) :
    (∀ᶠ q in 𝓝 p, u q = v q) ∨ ∀ᶠ q in 𝓝 p, u q = -v q := by
  obtain ⟨i, j, hij⟩ : ∃ i j, v p i j ≠ 0 := by
    by_contra hc
    push_neg at hc
    have h1 := sl_det (v p)
    rw [hc, hc 0 1, zero_mul, zero_mul, sub_zero] at h1
    exact zero_ne_one h1
  rcases h.self_of_nhds with h0 | h0
  · left
    have h1 : ∀ᶠ q in 𝓝 p, u q i j + v q i j ≠ 0 := ((hu i j).add (hv i j)).eventually_ne (by
      change u p i j + v p i j ≠ 0
      rw [h0, ← two_mul]; exact mul_ne_zero two_ne_zero hij)
    filter_upwards [h, h1] with q h2 h3
    refine h2.resolve_right fun h4 => h3 ?_
    rw [h4]; exact neg_add_cancel _
  · right
    have h1 : ∀ᶠ q in 𝓝 p, u q i j - v q i j ≠ 0 := ((hu i j).sub (hv i j)).eventually_ne (by
      change u p i j - v p i j ≠ 0
      rw [h0]
      show -(v p i j) - v p i j ≠ 0
      rw [← neg_add', ← two_mul]; exact neg_ne_zero.2 (mul_ne_zero two_ne_zero hij))
    filter_upwards [h, h1] with q h2 h3
    refine h2.resolve_left fun h4 => h3 ?_
    rw [h4]; exact sub_self _

end QOU.HyperbolicVolume.Neumann

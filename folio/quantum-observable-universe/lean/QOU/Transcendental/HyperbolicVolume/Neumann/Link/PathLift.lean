import QOU.BraidsAndKnots.NeumannFrames.SameFrame
import QOU.Transcendental.HyperbolicVolume.Neumann.EqOrNeg
import QOU.Transcendental.MathlibExt.FreeQuotientCovering
import Mathlib.Analysis.Convex.Contractible
import Mathlib.Topology.Homotopy.Lifting
import Mathlib.Topology.Instances.Matrix
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.PathLift.ExistsPathLift

/-!
# A path of frames has a smooth lift

Archimedean step: T2 eq_or_neg_of_path
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicManifoldVolume

/-- A path that is periodic up to sign has one sign. -/
theorem eq_or_neg_of_path {F G : ℝ → SL2C} (hF : ∀ i j, Continuous fun x => F x i j) (hG : ∀ i j, Continuous fun x => G x i j)
    (h : ∀ x, SameFrame (F x) (G x)) : (∀ x, F x = G x) ∨ ∀ x, F x = -G x := by
  have hop : ∀ {F G : ℝ → SL2C}, (∀ i j, Continuous fun x => F x i j) → (∀ i j, Continuous fun x => G x i j) →
      (∀ x, SameFrame (F x) (G x)) → IsOpen {x | F x = G x} := fun {F G} hF hG h => isOpen_iff_mem_nhds.2 fun x hx => by
    rcases eventually_eq_or_neg (fun i j => (hF i j).continuousAt) (fun i j => (hG i j).continuousAt) (Eventually.of_forall h) with h1 | h1
    · exact h1
    · exact absurd ((show F x = G x from hx).symm.trans h1.self_of_nhds) (ne_neg_sl _)
  have h1 := hop hF hG h
  have h2 : IsOpen {x | F x = G x}ᶜ := isOpen_iff_mem_nhds.2 fun x hx => by
    rcases eventually_eq_or_neg (fun i j => (hF i j).continuousAt) (fun i j => (hG i j).continuousAt) (Eventually.of_forall h) with h1 | h1
    · exact (hx h1.self_of_nhds).elim
    · filter_upwards [h1] with y hy hy' using ne_neg_sl _ ((show F y = G y from hy').symm.trans hy)
  rcases isClopen_iff.1 ⟨⟨h2⟩, h1⟩ with h3 | h3
  · exact Or.inr fun x => (h x).resolve_left fun h4 => (h3 ▸ (show x ∈ {x | F x = G x} from h4) : x ∈ (∅ : Set ℝ))
  · exact Or.inl fun x => (h3 ▸ Set.mem_univ x : x ∈ {x | F x = G x})

end QOU.HyperbolicVolume.Neumann

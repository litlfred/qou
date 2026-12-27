import QOU.Core.CuspLinkClosedClass
import QOU.Transcendental.HyperbolicVolume.Angled.SimplePairAt

/-!
# Two simple closed curves for each cusp

Let ideal tetrahedra be placed as in Poincaré's theorem, so the metric is complete. Each component of the vertex links has two
simple closed normal curves with holonomy zero, and all these curves together span the homology of the links.

## Why

The two curves at a cusp are in `exists_simple_pair`. The class of a closed curve does not change when it starts at another corner
of its cusp, so it is an integer combination of the classes of the two.

Archimedean step: T3 exists_simple_pairs

-- Ref: [futer-gueritaud-angled] D. Futer, F. Guéritaud, From angled triangulations to hyperbolic
--   structures, Definition 2.4.
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Angled

open QOU.Core.IdealGluingCombinatorics QOU.Core.PlacedTetSides QOU.Core.CuspWalk QOU.Core.AngledGluing
open QOU.Core.QuaternionPoincare QOU.Core.EdgeCycleDevelop QOU.Core.CuspLinkTiles QOU.Core.CuspLinkCoord
open QOU.Core QOU.Core.CuspLinkCuspGroup QOU.Core.CuspLinkLabel QOU.Core.CuspLinkCurve QOU.Core.CuspLinkCusp
open QOU.Core.CuspLinkLine QOU.Archimedean.IdealPoincare QOU.Archimedean.IdealPoincare.PlacedIdealGluing
open QOU.Archimedean.IdealPoincareGlobalStep

/-- **Two simple closed curves for each cusp**, with holonomy zero, span the homology of the links. -/
theorem exists_simple_pairs {n : ℕ} [NeZero n] {D : PlacedIdealGluing n} (hC : D.Conditions)
    (hp : IsAngled D.toGluing Real.pi D.angleOf) :
    ∃ σ : Cusp D.toGluing → Fin 2 → (ℕ → Seg n) × ℕ,
      (∀ c b, IsClosedCurve D.toGluing (σ c b).1 (σ c b).2 ∧
        cuspOf D.toGluing (((σ c b).1 0).tet, ((σ c b).1 0).v) = c ∧
        (∃ e w, IsSimpleCurve D.toGluing (σ c b).1 (σ c b).2 e w) ∧
        holonomy (fun x => Complex.log (shape D.angleOf x)) (σ c b).1 (σ c b).2 = 0) ∧
      Spans D.toGluing {x | ∃ c b, σ c b = x} := by
  choose σ hσ hspan using exists_simple_pair hC hp
  have hout : ∀ c : Cusp D.toGluing, cuspOf D.toGluing (Quot.out c) = c := fun c => Quot.out_eq c
  refine ⟨fun c => σ (Quot.out c), fun c b => ?_, spans_of_pairs hC.wellFormed hC.pair_partner _ hout _ fun c => hspan _⟩
  obtain ⟨h1, h2, h3⟩ := hσ (Quot.out c) b
  exact ⟨h1, h2.trans (hout c), h3⟩

end QOU.HyperbolicVolume.Angled

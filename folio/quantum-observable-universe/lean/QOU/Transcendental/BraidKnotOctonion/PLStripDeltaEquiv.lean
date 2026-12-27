/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.BraidKnotOctonion.PLPerturb.DeltaEquivOfPreconnected
import BraidKnotOctonion.PLImageStraight

/-!
# Δ-equivalence across a strip of times (issue #8902, step 3b)

Step 3b of `docs/audits/2026-12-27-pl-isotopy-to-delta-plan.md`. On an open strip of times between
crossing times, a PL isotopy moves a (refined) link `L x` by injective maps `g x` that keep each edge
straight (steps 2-3a). The image vertex lists `g x ∘ W x` then realise the image links
(`PolygonalLink.imageStraight`), so if they move continuously, all the image links on the strip are
Δ-equivalent (`deltaEquiv_of_preconnected`).

## What is a THEOREM here

* `deltaEquiv_imageStraight_of_preconnected` — over a preconnected parameter space, a family of
  links `L x` realised by vertex lists `W x`, moved by injective edge-straight maps `g x` so that the
  image vertices `g x (W x i j)` vary continuously, gives Δ-equivalent image links at any two
  parameters.

What is left for step 3 is to build `W`, `g` and `L` from a PL isotopy on a strip: the refined
vertex lists of steps 2a-2b, `g x = H_x`, and the edge condition from step 3a.
-/

set_option autoImplicit false

namespace QOU.MathlibExt.PL

open Set Topology

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

namespace PolygonalLink

variable {X : Type*} [TopologicalSpace X]

/-- The image vertex list `g ∘ W` realises the image link. -/
theorem realizes_imageStraight {k : ℕ} {N : Fin k → ℕ} {W : (i : Fin k) → Fin (N i + 3) → E}
    {L : PolygonalLink ℝ E} (hL : Realizes W L) (g : E → E) (hg : Function.Injective g)
    (hedge : ∀ m i, ((L.comp m).image g).edge i = g '' (L.comp m).edge i) :
    Realizes (fun i j => g (W i j)) (L.imageStraight g hg hedge) := by
  obtain ⟨hk, hc⟩ := hL
  refine ⟨hk, fun i => ?_⟩
  rw [imageStraight_comp, hc i]
  rfl

/-- **Δ-equivalence across a strip.** Links `L x` realised by vertex lists `W x`, moved by injective
maps `g x` that keep every edge straight, with image vertices continuous in `x` over a preconnected
space: the image links at any two parameters are Δ-equivalent. -/
theorem deltaEquiv_imageStraight_of_preconnected [PreconnectedSpace X] {k : ℕ} {N : Fin k → ℕ}
    (W : X → (i : Fin k) → Fin (N i + 3) → E) (L : X → PolygonalLink ℝ E)
    (hL : ∀ x, Realizes (W x) (L x)) (g : X → E → E) (hg : ∀ x, Function.Injective (g x))
    (hedge : ∀ x m i, (((L x).comp m).image (g x)).edge i = g x '' ((L x).comp m).edge i)
    (hcont : ∀ i, Continuous fun x => fun j => g x (W x i j)) (x y : X) :
    DeltaEquiv ((L x).imageStraight (g x) (hg x) (hedge x))
      ((L y).imageStraight (g y) (hg y) (hedge y)) :=
  deltaEquiv_of_preconnected (fun x i j => g x (W x i j)) hcont
    (fun x => ⟨_, realizes_imageStraight (hL x) (g x) (hg x) (hedge x)⟩) x y
    (realizes_imageStraight (hL x) (g x) (hg x) (hedge x))
    (realizes_imageStraight (hL y) (g y) (hg y) (hedge y))

end PolygonalLink

end QOU.MathlibExt.PL

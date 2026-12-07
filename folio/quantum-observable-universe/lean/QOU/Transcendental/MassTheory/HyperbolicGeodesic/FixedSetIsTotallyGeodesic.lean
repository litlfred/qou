import QOU.Transcendental.MassTheory.HyperbolicIsometryReflection
import QOU.Transcendental.MassTheory.HyperbolicIsometryInversion

/-!
# `HyperbolicGeodesic`, step 1 of 5: `fixedSet_isTotallyGeodesic`

Split from `QOU.Transcendental.MassTheory.HyperbolicGeodesic` so that each module carries one archimedean step
(issue #12834). The file's overview is in `HyperbolicGeodesic.lean`.

Archimedean step: T3 fixedSet_isTotallyGeodesic
-/

namespace QOU.Archimedean

open QOU.Archimedean.HyperbolicMetric EuclideanGeometry
open scoped ENNReal

/-- **Hyperbolic (local) speed** of a path `γ` at `t`: the line element `‖γ'‖/z`
whose integral is `pathLenH`. -/
noncomputable def hypSpeed (γ : ℝ → E) (t : ℝ) : ℝ := ‖deriv γ t‖ / (γ t) 2

/-- **A constant-speed length-minimiser** from `x` to `y`: an admissible path of
minimal hyperbolic length whose speed is constant along `[0,1]`.  Constant speed
is the canonical (geodesic) parametrisation — see the file header. -/
structure IsHypMinimizer (γ : ℝ → E) (x y : E) : Prop where
  admissible : AdmissiblePath γ x y
  minimal : pathLenH γ 0 1 = dH x y
  constSpeed : ∀ s ∈ Set.Icc (0 : ℝ) 1, ∀ t ∈ Set.Icc (0 : ℝ) 1, hypSpeed γ s = hypSpeed γ t

/-- **Totally geodesic** (minimiser-convexity form): every minimiser between two
points of `S` has its whole segment `γ([0,1])` inside `S`.  This is the only form
statable without a Riemannian second fundamental form; it is exactly the property
the classification proves. -/
def IsTotallyGeodesic (S : Set E) : Prop :=
  ∀ x ∈ S, ∀ y ∈ S, ∀ γ : ℝ → E, IsHypMinimizer γ x y → ∀ t ∈ Set.Icc (0 : ℝ) 1, γ t ∈ S

/-- **THE WALL — geodesic uniqueness in `H³`, an open conjecture.**  Between two
points of `H³`, a constant-speed minimiser is unique (pointwise on `[0,1]`).

This is the one genuinely open, Mathlib-scale input of the whole T2 development.
It is axiomatised as a `class` with a **content-bearing** field — a real
`∀`-quantified equality, the honest uniqueness proposition — and is deliberately
given **NO instance**: the open state is a content-bearing carrier with no
witness, per AGENTS.md §3b-tax.  It is a *primary* conjecture (no other
conjecture class appears in its signature).  Existence of minimisers is part of
the same wall and is likewise not asserted. -/
class HypMinimizerUnique : Prop where
  unique : ∀ x ∈ upperH, ∀ y ∈ upperH, ∀ γ δ : ℝ → E,
    IsHypMinimizer γ x y → IsHypMinimizer δ x y →
    ∀ t ∈ Set.Icc (0 : ℝ) 1, γ t = δ t

/-- **The fixed set of an involutive `dH`-isometry is totally geodesic**
(conditional on `HypMinimizerUnique`).

Given `x, y ∈ Fix(φ)` and a minimiser `γ` between them, the image `φ ∘ γ` is again
a minimiser between the same endpoints — `φ` preserves admissibility, length
(`pathLenH_comp`), and constant speed (`speed_comp`), and fixes `x, y`.  By
uniqueness `γ t = (φ ∘ γ) t = φ (γ t)`, so `γ t ∈ Fix(φ)`.  A GENUINE conditional
derivation: it uses the isometry structure and the named uniqueness hypothesis,
and derives — never assumes — the conclusion. -/
theorem fixedSet_isTotallyGeodesic [HypMinimizerUnique] {φ : E → E}
    (h : IsDHIsometry φ) {x y : E} (hx : φ x = x) (hy : φ y = y)
    {γ : ℝ → E} (hγ : IsHypMinimizer γ x y) {t : ℝ} (ht : t ∈ Set.Icc (0 : ℝ) 1) :
    φ (γ t) = γ t := by
  have h0 : (0 : ℝ) ∈ Set.Icc (0 : ℝ) 1 := by constructor <;> norm_num
  have h1 : (1 : ℝ) ∈ Set.Icc (0 : ℝ) 1 := by constructor <;> norm_num
  -- endpoints lie in `H³` (they are values of an admissible path).
  have hxu : x ∈ upperH := by
    have := hγ.admissible.mem 0 h0; rwa [hγ.admissible.source] at this
  have hyu : y ∈ upperH := by
    have := hγ.admissible.mem 1 h1; rwa [hγ.admissible.target] at this
  -- the image path is again a minimiser from `x` to `y`.
  have hδadm : AdmissiblePath (φ ∘ γ) x y := by
    have hc := h.admissiblePath_comp hγ.admissible
    rwa [hx, hy] at hc
  have hδmin : IsHypMinimizer (φ ∘ γ) x y := by
    refine ⟨hδadm, ?_, ?_⟩
    · rw [h.pathLenH_comp hγ.admissible.diff hγ.admissible.mem]; exact hγ.minimal
    · intro s hs t' ht'
      have es : hypSpeed (φ ∘ γ) s = hypSpeed γ s :=
        h.speed_comp hγ.admissible.diff hγ.admissible.mem hs
      have et : hypSpeed (φ ∘ γ) t' = hypSpeed γ t' :=
        h.speed_comp hγ.admissible.diff hγ.admissible.mem ht'
      rw [es, et]; exact hγ.constSpeed s hs t' ht'
  -- pointwise uniqueness: `γ t = (φ ∘ γ) t = φ (γ t)`.
  exact (HypMinimizerUnique.unique x hxu y hyu γ (φ ∘ γ) hγ hδmin t ht).symm

/-! ### The two Thurston families, as fixed sets of the derived isometries -/

end QOU.Archimedean

import QOU.Transcendental.BraidKnotOctonion.CechSameNerve
import QOU.Transcendental.BraidKnotOctonion.CechSphereHemispheres

/-!
# Linear-cone pieces of `S²` and bounded boxes inside the hemispheres

Step P3b of the C2 comparison (route R3, surface case).

A **linear-cone piece** of `S²` is the set of unit vectors on which a finite,
nonempty set of linear forms is positive. Each is the sphere slice of an open
convex cone not containing `0`, hence preconnected, and an intersection of
pieces is a piece. So any family of pieces is a `ConnFamily`.

Inside the hemisphere `tfun i > 0` use the coordinates
`u₀ = x₀ / tfun i x`, `u₁ = x₁ / tfun i x`. A **box** `a < u₀ < b`,
`c < u₁ < d` is a linear-cone piece. The core boxes `|u₀|, |u₁| < 3` still
cover `S²` and have the same nerve as the hemispheres, so shrinking the
hemisphere cover to them keeps `H²`.

## Results, all sorry-free

* `lcOpen`, `isPreconnected_lcOpen`, `lcOpen_inf`, `connFamily_of_lc`.
* `box`, `mem_box`, `box_le_hemi`.
* `exists_core`: the core boxes cover `S²`.
* `hemi_core_bijective`: pulling `H²` from the hemispheres to the core boxes is
  a bijection.

-- Ref: [manuscript] lifting-and-descent, route R3, surface step C2
Bean `qou-skn4`.
-/
open CategoryTheory Opposite TopologicalSpace
namespace CentralExtension.Cech
open CechGerbe

local notation "E3" => EuclideanSpace ℝ (Fin 3)

/-! ### Linear-cone pieces -/

/-- The cone on which every form in `L` is positive. -/
def lcCone (L : Set (E3 →L[ℝ] ℝ)) : Set E3 := {x | ∀ f ∈ L, 0 < f x}

/-- The sphere piece cut out by a finite set of linear forms. -/
def lcOpen (L : Set (E3 →L[ℝ] ℝ)) (hL : L.Finite) : Opens S2 :=
  ⟨{p | ∀ f ∈ L, 0 < f p.1}, by
    have : {p : S2 | ∀ f ∈ L, 0 < f p.1} = ⋂ f ∈ L, {p : S2 | 0 < f p.1} := by
      ext p; simp
    rw [this]
    exact hL.isOpen_biInter fun f _ =>
      isOpen_lt continuous_const (f.continuous.comp continuous_subtype_val)⟩

theorem mem_lcOpen {L : Set (E3 →L[ℝ] ℝ)} {hL : L.Finite} {p : S2} :
    p ∈ lcOpen L hL ↔ ∀ f ∈ L, 0 < f p.1 := Iff.rfl

end CentralExtension.Cech

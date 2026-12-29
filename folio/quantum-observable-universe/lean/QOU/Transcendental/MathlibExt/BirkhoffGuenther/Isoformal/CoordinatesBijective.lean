import QOU.Transcendental.MathlibExt.BirkhoffGuenther.Isoformal.PolyArrayBijective

/-!
# Isoformal classes with integral slopes form an affine space: `coordinates_bijective`

A step of `Isoformal`.

Archimedean step: T2 coordinates_bijective
-/

set_option autoImplicit false

namespace MathlibExt.BirkhoffGuenther

open HahnSeries

variable {ι R : Type*} [NormedCommRing R] {μ : ι → ℤ}

variable [Fintype ι] [DecidableEq ι]

/-- **Birkhoff–Guenther coordinates**: each class of modules with the graded part `B` has exactly
one
representative whose entries are polynomials in the windows. -/
theorem coordinates_bijective [CompleteSpace R] {q : Rˣ} (hq : ‖(↑q⁻¹ : R)‖ < 1) {a a' : ι → ι → R}
    (ha : ∀ i j, μ i ≠ μ j → a i j = 0) (h1 : blockMul a a' = blockOne) (h2 : blockMul a' a =
        blockOne) :
    Function.Bijective fun c : Place μ → R =>
      Quotient.mk (gaugeSetoid (convShift q) μ (diagPart μ a)) ⟨polyArray c,
          (polyArray_window c).1⟩ :=
  (levelRed hq ha h1 h2).normal_bijective.comp polyArray_bijective

end MathlibExt.BirkhoffGuenther

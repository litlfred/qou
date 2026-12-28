import QOU.Transcendental.MathlibExt.CyclicPoch.Defs

/-!
# The single sum of `5₂` as a function on a strip

Let `q = e^{2πi/N}`. The leading part of the Kashaev invariant of the knot `5₂` is the sum of `(q)_l² (q⁻¹)_l` over `l < N`. The quotient of two
successive terms is `step (l)`, where `step z = -q^{-z} (1 - q^z)³`. So the sum is `poly 0`, where `poly z = Σ_{l<N} ∏_{j ≤ l} step (z + j)` is entire.
The function `edge = gauss · interp³` satisfies `edge (z + 1) = edge z · step (z + 1)`. Hence `edge · poly` changes under `z ↦ z + 1` by an explicit
elementary factor, and `poly 0` is an integral over a strip of width one.

Archimedean step: none.
-/

set_option autoImplicit false

namespace QOU.Mass.FiveTwoVolume

open Complex Finset _root_.MathlibExt.CyclicPoch

/-- `(-1)^z q^{-z(z+1)/2}`. -/
noncomputable def gauss (N : ℕ) (z : ℂ) : ℂ := cexp (Real.pi * I * z - 2 * Real.pi * I / N * (z * (z + 1) / 2))

/-- The quotient of two successive terms, `-q^{-z} (1 - q^z)³`. -/
noncomputable def step (N : ℕ) (z : ℂ) : ℂ := -cexp (-(2 * Real.pi * I / N * z)) * (1 - cexp (2 * Real.pi * I / N * z)) ^ 3

/-- `Σ_{l<N} ∏_{j=1}^l step (z + j)`. -/
noncomputable def poly (N : ℕ) (z : ℂ) : ℂ := ∑ l ∈ range N, ∏ j ∈ range l, step N (z + (j + 1))

/-- The analytic interpolation of the summand on the strip `|Re z| < 1`. -/
noncomputable def edge (N : ℕ) (z : ℂ) : ℂ := gauss N z * interp N z ^ 3

/-- The summand on the upper half plane, up to a constant. -/
noncomputable def upper (N : ℕ) (z : ℂ) : ℂ := gauss N z * cexp (3 * upperLog N z)

/-- The summand on the lower half plane, up to a constant. -/
noncomputable def lower (N : ℕ) (z : ℂ) : ℂ :=
  gauss N z * (cexp (2 * Real.pi * I / N * ((z ^ 2 - (N - 1) * z) / 2)) * (starRingEnd ℂ) (cexp (upperLog N ((starRingEnd ℂ) z)))) ^ 3

/-- The integrand of the contour integral. -/
noncomputable def integrand (N : ℕ) (z : ℂ) : ℂ := edge N z * poly N z / (cexp (2 * Real.pi * I * z) - 1)

end QOU.Mass.FiveTwoVolume

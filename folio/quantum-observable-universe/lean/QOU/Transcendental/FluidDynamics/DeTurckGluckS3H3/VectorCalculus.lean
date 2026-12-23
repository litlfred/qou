import QOU.Transcendental.FluidDynamics.Sphere3.DeTurckGluck
import QOU.Transcendental.FluidDynamics.HyperbolicSpace3.DeTurckGluck

/-!
# Gradient, divergence and curl on the 3-sphere and in hyperbolic 3-space

Vector fields are read in the positive orthonormal frames `y i, y j, y k` of `S³` and `t ∂₁, t ∂₂, t ∂₃` of the upper half-space, so a field
is a map to `ℝ³`. A map on `S³` is of class `Cⁿ` when its extension to `ℝ⁴ \ 0`, constant on the rays, is; a map on `H³` when it is of
class `Cⁿ` in the coordinates.

`D V y a` is the derivative at `y` along the frame vector `a`, and `cov V y a` the covariant derivative for the Levi-Civita connection:
* on `S³` it is `D V y a + a × V(y)`, since the derivative in `ℝ⁴` of `y b` along `y a` is `y a b`, with the tangential part `y (a × b)`;
* on `H³` it is `H3.covDeriv`, which is metric and without torsion (`H3.covDeriv_torsion`).

Then `div V = ∑ i, ⟨e i, cov V (e i)⟩` and `curl V = ∑ i, e i × cov V (e i)`.

Archimedean step: T2 derivatives on `S³` and `H³`

-- Ref: [0406276v1] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §4.
-/

set_option autoImplicit false

open MeasureTheory Real
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics

variable {F : Type*} [NormedAddCommGroup F] [NormedSpace ℝ F]

/-- The standard basis of `ℝ³`. -/
noncomputable def bas (i : Fin 3) : EuclideanSpace ℝ (Fin 3) := EuclideanSpace.single i 1

namespace S3

/-- The point of `S³` on the ray through `x`; the value at `0` is arbitrary. -/
noncomputable def ray (x : E4) : S3 :=
  if h : x = 0 then ⟨EuclideanSpace.single 0 1, by simp⟩
  else ⟨‖x‖⁻¹ • x, by rw [norm_smul, norm_inv, norm_norm, inv_mul_cancel₀ (norm_ne_zero_iff.2 h)]⟩

/-- Maps of class `Cⁿ` on `S³`. -/
def CDiff (n : ℕ∞) (V : S3 → F) : Prop := ContDiffOn ℝ n (fun x => V (ray x)) {0}ᶜ

/-- The derivative at `y` along the frame vector `a`. -/
noncomputable def D (V : S3 → F) (y : S3) (a : T3) : F := fderiv ℝ (fun x => V (ray x)) y.v (frame y.v a)

/-- The gradient. -/
noncomputable def grad (f : S3 → ℝ) (y : S3) : T3 := ∑ i, D f y (bas i) • bas i

/-- The covariant derivative. -/
noncomputable def cov (V : S3 → T3) (y : S3) (a : T3) : T3 := D V y a + cross a (V y)

/-- The divergence. -/
noncomputable def div (V : S3 → T3) (y : S3) : ℝ := ∑ i, inner ℝ (bas i) (cov V y (bas i))

/-- The curl. -/
noncomputable def curl (V : S3 → T3) (y : S3) : T3 := ∑ i, cross (bas i) (cov V y (bas i))

end S3

namespace H3

/-- The point of `H³` with the given coordinates; the value outside the half-space is arbitrary. -/
noncomputable def ofPos (x : T3) : H3 := if h : 0 < x 2 then ⟨⟨x 0, x 1⟩, x 2, h⟩ else ⟨0, 1, one_pos⟩

/-- Maps of class `Cⁿ` on `H³`. -/
def CDiff (n : ℕ∞) (V : H3 → F) : Prop := ContDiffOn ℝ n (fun x => V (ofPos x)) {x | 0 < x 2}

/-- The derivative at `y` along the frame vector `a`. -/
noncomputable def D (V : H3 → F) (y : H3) (a : T3) : F := fderiv ℝ (fun x => V (ofPos x)) (pos' y) (y.t • a)

/-- The gradient. -/
noncomputable def grad (f : H3 → ℝ) (y : H3) : T3 := ∑ i, D f y (bas i) • bas i

/-- The covariant derivative. -/
noncomputable def cov (V : H3 → T3) (y : H3) (a : T3) : T3 := covDeriv a (V y) (D V y a)

/-- The divergence. -/
noncomputable def div (V : H3 → T3) (y : H3) : ℝ := ∑ i, inner ℝ (bas i) (cov V y (bas i))

/-- The curl. -/
noncomputable def curl (V : H3 → T3) (y : H3) : T3 := ∑ i, cross (bas i) (cov V y (bas i))

end H3

end QOU.FluidDynamics

import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeMul.SphDegMul

/-!
# The degree of maps into the 3-sphere is additive

`sphDeg_mul`: `deg (f g) = deg f + deg g` for continuously differentiable maps of the 3-torus into the unit quaternions. The proof
approximates the maps by smooth ones (`exists_approx`) in such a way that the first derivatives converge boundedly.

-- Ref: [dgkmsv2009] §2 and §3; L. Pontryagin, *A classification of mappings of the three-dimensional complex into the two-dimensional sphere*.
-/

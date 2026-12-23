import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.BiotSavart.Defs

/-!
# DeTurck–Gluck, Theorem 2: the Biot–Savart integrals on the 3-sphere and in hyperbolic 3-space

The statement. The source asks four properties of the operator `BS` on smooth, compactly supported fields: (1) `BS(V)` has finite energy;
(2) `div BS(V) = 0`; (3) `BS(∇f) = 0`; (4) `curl BS(V) = V` if `div V = 0`. The theorem says that the operator exists and is given by
* on `S³`, with left translation, `∫ L V(x) × ∇_y ϕ₀ dx - 1/(4π²) ∫ L V(x) dx + 2 ∇_y ∫ L V(x) · ∇_y ϕ₁ dx`, where
  `ϕ₀(α) = -(π - α) cot α / (4π²)` and `ϕ₁(α) = -α (2π - α)/(16π²)` (`S3.leftBS`);
* on `S³`, with parallel transport, `∫ P V(x) × ∇_y ϕ dx`, `ϕ(α) = -(π - α) csc α / (4π²)` (`biotSavartM sphereSpace`);
* on `H³`, with parallel transport, `∫ P V(x) × ∇_y ϕ dx`, `ϕ(α) = -csch α / (4π)` (`biotSavartM hyperbolicSpace`).

**What is stated here.**
* Fields of class `Cⁿ`, `n ≥ 1`, with `BS(V)` again of class `Cⁿ`; the source takes smooth fields.
* For all `V`, Maxwell's equation `curl BS(V) = V - ∇_y ∫ div V(x) ϕ₀ dx` of sections 6 and 7, which contains property (4).
* On `S³` the four properties determine the operator on smooth fields.
* On `H³` they determine `BS(V)` when `div V = 0`.

**Two corrections on `H³`.**
* Property (1) is stated for `div V = 0`. The kernel `ϕ'` decays as `e^{-α}` and the area of the sphere of radius `α` grows as `e^{2α}`. If
  `V` is a bump with a nearly constant direction, `|BS(V)|²` therefore has infinite integral (`H3.exists_infinite_energy`). If
  `div V = 0` the leading term cancels.
* The four properties do not determine the operator on all compactly supported fields. Let `h` be harmonic and not constant, and `W` a
  field of finite energy without divergence, not zero. Then `V ↦ (∫ div V · h) W` vanishes on fields without divergence and on gradients
  `∇f` of compact support, and it is not zero; so it can be added to the operator. The same holds in `ℝ³`.

-- Ref: [0406276v1] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, Theorem 2.
-/

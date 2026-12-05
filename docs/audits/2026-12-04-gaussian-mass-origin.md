# Where the Gaussian mass 4πt comes from (qou-l4t2)

**Date:** 2026-12-04 · Owner question: "we need to understand the Gaussian mass 4πt better. where is it coming from? what is the particle associated to this? relation to q?"

## 1. Where it comes from (proved)

M(t) = ∫_{ℝ²} e^{−|z|²/4t} dz = 4πt has two factors.

- **4t** is the heat-equation normalisation ∂_t = Δ. With ∂_t = ½Δ the same mass would be 2πt.
- **π** is the planar Gaussian ∫_{ℝ²} e^{−|z|²} = π. In polar coordinates it is ∫₀^∞ e^{−r²}·2πr dr: the 2π is the length of the circle S¹ (the rotation group U(1) of the plane), and the radial integral gives ½.

The divided-power half (`QOU/Core/HeatKernelDividedPower.lean`) shows that everything except the single mass M(t) is integer arithmetic: the heat flow is Σ γ_j(tΔ), and the moments are (2j)!/j!·tʲ·M(t).

## 2. Relation to q (proved, `GaussMassLatticeTheta.lean`)

π is the q → 1 cusp value of the theta function. With θ(s) = Σ_{n∈ℤ} e^{−πsn²} = Σ q^{n²}, where q = e^{−πs}:

- `thetaR_inv` (Jacobi/Poisson, from Mathlib's modular S-move): θ(1/s) = √s·θ(s).
- `abs_sqrt_mul_thetaR_sub_one_le`: |√s·θ(s) − 1| ≤ 2e^{−π/s}/(1 − e^{−π/s}). Equivalently (−log q)·θ₃(q)² → π as q → 1⁻, with error O(e^{−π²/(−log q)}).
- `gaussMass_lattice_cut`, `gaussMass2_lattice_cut`: with the heat nome q = e^{−h²/4t}, √(4πt) = h·Σ_n q^{n²} and 4πt = h²·Σ_{a,b} q^{a²+b²}, with exact exponentially small errors. The 2D sum is the Gauss circle count Σ r₂(n)qⁿ.

So "4πt" is the S-dual leftover of a q-series: the modular move ħ ↦ π²/ħ (ħ = −log q) is what produces π.

**At the QOU q₀ (probe numbers, not proofs).** q₀ > 1, so the theta nome is a negative power of q₀. With ħ = log q₀:
- 2ħ·θ₃(q₀⁻²)² = π·(1 + 1.2·10⁻²⁰)
- ħ·θ₃(q₀⁻¹)² = π·(1 + 3.3·10⁻⁴¹)

So μ₁ = 1/(8π) agrees with the pure q-series 1/(8·kħ·θ₃(q₀^{−k})²) far below the 1 ppQ compute goal, for each k. No k is chosen here: picking one would be a choice, not a derivation.

The same S-move links this to the two-loop jet: the leading Bloch-defect term 2ζ(2)·ħ = (π²/3)ħ and the theta error e^{−π²/ħ} are the two sides of ħ ↔ π²/ħ.

## 3. Which particle (conjecture only)

Mathematically, the π is the volume of U(1) = S¹ acting on the 2-surface (§1). In the α_EM chain, a₀ enters the per-loop measure μ₁ of the photon loop, and the photon's gauge group is U(1). **Conjecture (not proved, not adopted):** the 4π of a₀ is the U(1) (photon) orbit volume, 2π, times the heat normalisation 2t. This is an identification, not a theorem. It would need the Φ / R2 step (owner-gated 08a2) to connect it to μ₁.

## Literature

Jacobi (1829), Fundamenta nova; Mumford, Tata Lectures on Theta I, Ch. I §7 (the theta transformation via Poisson summation); Minakshisundaram–Pleijel (1949); Berline–Getzler–Vergne (1992) Ch. 2; Gauss circle problem: Hardy–Wright, Ch. XVI.

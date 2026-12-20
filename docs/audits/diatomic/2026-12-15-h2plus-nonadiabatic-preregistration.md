# H₂⁺ beyond Born–Oppenheimer, step 2: the nonadiabatic correction (preregistration, 2026-12-15, issue 14736)

Owner, 2026-12-15 14:17Z: "add (non-)adiabatic correxxtions". Written and committed **before** the code that computes it exists, and after the adiabatic step's result was seen (residuals in that step: ΔG_{1/2} +0.201 cm⁻¹, E(0,1) − E(0,0) +0.0023 cm⁻¹, D₀ −0.100 cm⁻¹). Scope (a), nothing wired, exploratory (to be carried into the certified chain).

## Method (fixed now): second-order nonadiabatic perturbation theory as R-dependent masses
Literature: Bunker and Moss (1977), Mol. Phys. 33, 417; Pachucki and Komasa (2008), J. Chem. Phys. 129, 034102 (nonadiabatic perturbation theory). With μ = M/2:
- vibrational mass: 1/(2μ_∥(R)) = 1/(2μ) − (1/μ²) W_∥(R), W_∥ = ⟨∂_Rψ|(H_el − E_el)′⁻¹|∂_Rψ⟩ (Σ_g response);
- rotational mass: 1/(2μ_⊥(R)) = 1/(2μ) − (1/μ²) W_⊥(R)/R², W_⊥ = ⟨L_xψ|(H_el − E_el)⁻¹|L_xψ⟩ (Π_g response).
Both resolvents by the Hylleraas functional in exact-rational bases (Σ_g: the James–Coolidge basis of `certified_ritz.py`; Π_g: e^{−aξ}ξ^iη^j √((ξ²−1)(1−η²)) sin φ, j odd), the right-hand sides ⟨φ_k|∂_Rψ⟩ and ⟨φ_k|L_xψ⟩ being polynomial-exponential integrals (the 1/(ξ²−η²) of the chain rule cancels against the volume element).
- Check fixed in advance (derived here, not looked up): as R → ∞, ∂_Rψ → −½∂_zψ_atom and (H − E)⁻¹∂_zψ = −zψ, so W_∥, W_⊥ → 1/8, giving μ_∥, μ_⊥ → M/2 + 1/4 = the reduced mass of H + p to first order.
- Levels: first order in the mass changes, δE = ⟨χ| −d/dR (δ(1/2μ_∥)) d/dR |χ⟩ + N(N+1)⟨χ|δ(1/2μ_⊥)/R²|χ⟩, χ the DVR eigenvectors of the adiabatic step (second order in W is below 10⁻⁷ relative).
- **Neglected, stated now:** the second-order nonadiabatic potential term δ𝓔_na(R) of Pachucki–Komasa (order (m_e/M)² E_h, about 0.07 cm⁻¹ in absolute size and mostly R-independent).

## Predictions
- **NA0 (check).** W_∥ and W_⊥ at R = 10 a₀ within 5 % of 1/8.
- **NA1.** |residual of ΔG_{1/2}| < 0.02 cm⁻¹ (from +0.201).
- **NA2.** |residual of E(0,1) − E(0,0)| < 0.0006 cm⁻¹ (from +0.0023).
- **NA3.** |residual of D₀| < 0.05 cm⁻¹ (from −0.100).
- **NA4.** |residual of G(2) − G(0)| < 0.04 cm⁻¹ (from +0.384).

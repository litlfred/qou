# H₂⁺ beyond Born–Oppenheimer, step 1: the adiabatic correction (preregistration, 2026-12-15, issue 14736)

Owner, 2026-12-15 14:17Z: "Born-Oppenheimer appeox? add (non-)adiabatic correxxtions", and 14:18Z: "and relaticits". This file covers the adiabatic (diagonal) correction only; the nonadiabatic and relativistic steps get their own preregistrations. Written and committed **before** the code that computes it exists. Scope (a), nothing wired. Exploratory (mpmath quadrature), to be carried into the certified chain afterwards.

## Formula (fixed now)
Nuclei of mass M = m_p/m_e each (CAL-2), μ = M/2, electron coordinates r relative to the nuclear midpoint. Separating the centre of mass, the kinetic energy is −∇²_R/(2μ) − (1/2 + 1/(8μ))∇²_r. For a Σ state ψ(r; R), normalised, the diagonal correction is
E_ad(R) = (1/(2μ)) [ ⟨∂_Rψ|∂_Rψ⟩ + ⟨L²⟩/R² ] + (1/(8μ)) ⟨−∇²_r⟩,
with ∂_R at fixed r and L the electronic angular momentum about the midpoint (for m = 0, L_x² + L_y² = L²). Check fixed in advance: as R → ∞, E_ad → 1/(12M) + 1/(6M) + 1/(4M) = 1/(2M), the first-order reduced-mass shift of the H atom.
- ψ: the Rayleigh–Ritz eigenvector of `certified_ritz.py` (James–Coolidge basis, exact rational matrices), ∂_Rψ by symmetric differences at fixed (ξ, η) plus the chain rule ξ_R = −ξ(ξ²−1)/(R(ξ²−η²)), η_R = −η(1−η²)/(R(ξ²−η²)); ⟨L²⟩ = ⟨|∂_θψ|²⟩, θ the polar angle about the midpoint; ⟨−∇²⟩ from the exact kinetic matrix.
- The nuclear levels are then solved, as before, in U(R) + E_ad(R); the dissociation limit is U(∞) + E_ad(∞) = −1/2 + 1/(2M).

## Targets
As in the Born–Oppenheimer preregistration (Korobov, arXiv:1706.10077, Table II, nonrelativistic three-body). The fully nonadiabatic target D₀ is relative to the finite-mass H atom, −M/(2(M+1)); the adiabatic limit differs from it by O(1/M²) ≈ 1.5 × 10⁻⁷ E_h (0.03 cm⁻¹), recorded as a known offset.

## Contamination
I know the Born–Oppenheimer errors of this probe (ΔG +0.92 cm⁻¹, N = 1 interval +0.033 cm⁻¹, D₀ −3.36 cm⁻¹). The adiabatic plus nonadiabatic corrections must account for them; how they split between the two is not known to me.

## Predictions
- **A0 (check).** E_ad(R) → 1/(2M) at large R to 1 % by R = 10 a₀; E_ad(2) lies between 1/(2M) and 2/M.
- **A1.** D₀ error shrinks from −0.016 % to within ±0.002 %.
- **A2.** ΔG_{1/2} error shrinks from +0.042 % and stays non-negative: in [0, +0.02 %] (the nonadiabatic step is expected to lower it further).
- **A3.** The N = 1 and N = 2 intervals: |error| < 0.03 %.
- **A4.** G(2) − G(0): error in [0, +0.02 %].

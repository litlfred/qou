# 4₁ ε-jet and optimal truncation probe (Dec 18 2026)

Exploratory probe, not part of any proof. It was run before this README was written (not preregistered).
Lean: `QOU/Core/FourOneEpsJet.lean` (algorithm, sorry-free) and
`QOU/Transcendental/BraidKnotOctonion/KashaevEpsJetCut.lean` (named hypothesis + cut).

- `jetfast.py K`: exact ε-jet a_0..a_K of Φ₁(h), h = 2π/N, in ℚ(√3) (same algorithm as the Lean file). `jet60.txt` = output for K = 60 (~1 min).
- `phi0.py M`: trivial-connection series Φ₀(h) = Σ_k ∏_{j≤k}(2 − 2cos jh), coefficients b_0..b_M of h^{2m}. `phi0.txt` = M = 40.
- `rich.py`: large order. a_n(2V)^n/Γ(n) → 3/(2π) (Stokes constant 3, Borel radius 2V); the resurgent form with Φ₁(−h) holds to 1e−19 at n = 60.
- `trunc3.py`: exact J_N (80 digits) vs both series truncated at their smallest term. The remainder divided by 3^{−1/4}N^{3/2}e^{−NV/2π} is at most 1 for N = 12..60.

Results: see `docs/audits/2026-12-18-fourone-eps-jet-truncation.md`.

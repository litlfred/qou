# Preregistration: derive the surface width σ of law H from the bond-range class (beans qou-fcct, qou-usft)

Date 2026-12-11, before code. Owner (relayed, 2026-12-04 23:26Z): *"Have siblings pursue all leads and keep trying to derive."*
Law H (PR on 2026-12-05, `docs/audits/2026-12-05-one-radius-law-two-moments.md`): one density = FCC core R₀ = c_fcc·λ̄_π·A^{1/3}
folded with one A-independent Gaussian of width σ; Coulomb uses Q² = R₀² + 5σ². There σ was **anchored** to c(3) = q₀²:
σ/λ̄_π = 0.5879 (rms-equivalent) or 0.630 (exact folded energy, post hoc). This file tries to **derive** σ so that c(3) ≈ q₀²
becomes a prediction.

**Not blind:** both anchor values and the Helm range (0.8–1.0 fm) are known. Candidates below are fixed from structure, not
chosen against those numbers. Matching rule: a Gaussian fold of width σ has ⟨r²⟩ = 3σ², so σ² = ⟨r²⟩_profile / 3.

Candidates (units of λ̄_π):
* **B1, ruled bond range, density = |amplitude|²:** amplitude e^{−r/λ̄_π} (owner ruling 2026-12-04, Lean hypothesis class),
  density ∝ e^{−2r/λ̄_π}. ⟨r²⟩ = 3, σ = 1.
* **B2, amplitude read as density:** density ∝ e^{−r/λ̄_π}. ⟨r²⟩ = 12, σ = 2. (Included for completeness; amplitude ≠ density.)
* **B3, Yukawa amplitude squared:** amplitude e^{−r/λ̄_π}/r (the Green's function of the pion range), density ∝ e^{−2r/λ̄_π}/r².
  ⟨r²⟩ = 1/2, σ = 1/√6 = 0.4082.
* **B4, FCC site cell:** uniform over the FCC Voronoi cell (rhombic dodecahedron) of volume (4π/3)c_fcc³; ⟨r²⟩ = 3·G·V^{2/3},
  G = 0.0787451 (normalised second moment of the rhombic dodecahedron, Conway–Sloane). σ = (G·V^{2/3})^{1/2}.

Predictions:
* **S1:** no candidate lands within ±15 % of the anchor 0.5879.
* **S2:** B3 is the closest, about −31 %.
* **S3:** with each candidate's σ in law H, the mirror median is worse than law H's anchored 4.85 % for all four.
* **S4:** c(3) predicted by B3 is below 1.05 (so ³H/³He ΔE_C overshoots by more than +15 %).
Nothing is wired. AME2020 is the comparison boundary only.

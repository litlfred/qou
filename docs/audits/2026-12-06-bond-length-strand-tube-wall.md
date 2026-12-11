# The contact class cannot fix the wall R_N: it moves the datum to the strand tube radius r_s (bean `qou-mbfv`)

**Date:** 2026-12-06 · follows PR #12349 · **Preregistration:** [`PREREGISTRATION.md`](../../computations/probes/bond_length_strand_tube_wall/PREREGISTRATION.md) (committed alone first) · **Probe:** `tube_probe.py`, witness `tube.witness.json` (mpmath 40 dps, proton pin). Scope (a); nothing wired, nothing Derived. The n–p EM band is a comparison column only.

## Literature first
`NucleonContactGeometry.lean` and the 2026-12-03 nucleon-cell audit: contact ball R_N³ = η R_cell³, three equal strand balls touching each other and the nucleon sphere give r_s = (2√3 − 3) R_N; the hypothesis `NucleonContactBall` has no instance. Three circles in a circle and contact numbers (Graham et al.; Bezdek–Reid) are metric, degree-one homogeneous. The EM n–p splitting band (−0.58 … −1.30 MeV, GL/BMW/WCM) is recorded in the 2026-12-03 audit. No held paper gives a nucleon or strand radius in pion units (2026-12-05 coulomb-bond literature review).

## Results
1. **S1 held (exact).** Every relation of the contact class is homogeneous of degree one in lengths, and r_s/R_N = 2√3 − 3 = 0.464102 exactly. The class alone fixes **no** ratio R_N/λ̄_π; it transfers the one datum from R_N to r_s.
2. **S2 held.** d = 2R_N = 2 r_s/(2√3 − 3) for eight corpus-flavoured links r_s: only 1/(2√2) lands within 3 % of 3/2 (+1.57 %); 1/(2q₀²) gives +16.6 %, 1/π −8.6 %, a/2 = 1/4 gives 1.077, a = 1/2 gives 2.155.
3. **S3 held.** d = 3/2 needs r_s = 0.34808 λ̄_π = 0.4921 fm; no q₀^a·p/r (a = −4…4, p, r ≤ 6) lands within 0.5 %.
4. **S4 held (comparison only).** −(11/30) αħc/r_s over the EM band maps to r_s ∈ [0.406, 0.910] fm, i.e. d ∈ [1.24, 2.77] λ̄_π: it contains d = 3/2 (E = −1.073 MeV) but spans a factor 2.2, so it is not selective.

## Post hoc observation, not preregistered, not used
r_s = q₀² − 1 gives d = 1.00001: i.e. q₀² − 1 = (2√3 − 3)/2 to 1.3 × 10⁻⁶ relative, equivalently **q₀² ≈ √3 − 1/2** (1.2320525 vs 1.2320508). It is **not** an identity: the gap is ~500 times the pin uncertainty (σ(q₀²) ~ 2 × 10⁻⁹ at the proton pin), and q₀ is itself pinned through a round trip with a selected integer (owner ruling 2026-11-18), so this is numerology until a derivation exists. It points at d = 1, not 3/2, so it does not rescue the 1 + 1/2 split. Recorded as a hazard so nobody mistakes it for a link.

## Reading
- R_N is not fixed. The datum is one ratio, the strand tube radius in pion units (0.348 λ̄ for d = 3/2); the contact class and the EM band cannot select it.
- Combined with PRs #12349 (Pauli kinetic term) and the wall-versus-stationary result: stationary balances are excluded, the wall is the nucleon diameter, and the nucleon diameter reduces to r_s. The remaining open object is a **dynamical link between the strand tube and the pion Compton length**, which the corpus does not contain.
- ε stays the U-1 premise.

## Not established
That no such link exists in the corpus beyond the eight tested; whether the 1.3 × 10⁻⁶ coincidence has a derivation. Next: search for a derivation of r_s from the strand's Yukawa profile (the tube radius as the radius at which the single-strand amplitude e^{−r/λ̄} equals a corpus normalisation).

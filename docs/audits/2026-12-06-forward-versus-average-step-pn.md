# Forward (one-sided) versus average step for the p/n pair (scope a, Conditional, nothing wired)

User question 2026-12-06: what happens if proton and neutron are desymmetrized with a forward step instead of an average step.
Reading chosen (stated first): R1, the anchoring of the pair (forward from m_p versus split about M_N); R2, the weak-vertex multiplier on Q,
with forward Euler, backward Euler and trapezoid analogues. Probe `computations/probes/forward_vs_average_step/` (PREREGISTRATION.md written first, exact mpmath, probe_out.txt).

## Literature first
Forward (explicit) Euler, backward (implicit) Euler and the trapezoid rule are textbook (Hairer–Wanner, Solving ODEs II). The trapezoid map
x ↦ (1+x/2)/(1−x/2) is the Cayley / bilinear transform. Held-library check of these titles was not done (no new ingest; arxiv blocked), so this is background, not a cited derivation.

## Results
1. **The scored pair is already forward.** m_p is the proton pin and m_n = m_p + Δ, so scored m_p offset is 0 and m_n offset +176.69 ppm. The step is already one-sided from the proton.
   With Q′ = Q(1+o)⁻² (PR 12419 class) the forward pair gives m_p 0, m_n −4.46 ppm.
2. **Average (midpoint) anchoring is worse.** Splitting Δ′ = 1.289137 MeV symmetrically about the scored M_N = 939.00176 gives m_p +90.70 ppm, m_n +86.11 ppm.
   It moves the proton off the pin that defines q₀ (breaks the round trip, a CAL-level change). Holding M_N′ = m_p + Δ′/2 instead is the forward pair again. Backward (hold scored m_n) gives m_p +181.40 ppm.
3. **The average step is exact where it is used.** (1+o)/(1−o) = q² exactly for o = tanh ln q (trapezoid in o is the Cayley transform of ln q²). So the symmetric average carries no hidden error; a trapezoid multiplier ((1−o/2)/(1+o/2))² sits −1.555 % from the needed F = 0.824945, no better than before.
4. **Euler analogues versus decoy null.** 8 of 20 analogues land within 1 % of F_req, against a decoy expectation of 0.75. But they are one family: x = λ, o, sinh λ, 2 sinh(λ/2) differ by ≤ 0.1 % and only two forms hit, 1/(1+2x) (+0.26 to +0.35 %) and (1+x)⁻² (−0.54 to −0.64 %). That is the same 2 hits as PR 12419; no new evidence. Backward Euler (1−x)² misses by −2.7 % to −2.8 %, trapezoid by −1.6 %, exp(−2x) by −1.5 to −1.6 %.
5. **Consumers.** Forward anchoring leaves m_p, binding B (does not read m_n), and the 1/m_N ladder as in `2026-12-06-shifted-nucleon-mass-consumers.md` (mass error 0.0622 % to 0.0522 %, binding byte-identical, composite β⁻ median 81.99 % to 84.64 %, mean 109.4 % to 103.4 %). The midpoint anchoring would instead change every Z·m_p term (about +90 ppm) and was not run through the tables.

## Standing
Scope (a), Conditional. The forward step is a fact about the anchor (already in force), not a derivation; the exponent 2 and the replace-the-average step remain underived. Euler analogues add no independent hit. No Lean class added (nothing wired; the existing `OneSidedVertexNormalised` class carries the Conditional row). ACCURACY.md unchanged.

Recommendation (judgement): keep the forward anchoring as is; do not adopt midpoint anchoring (it breaks the proton pin by +90.7 ppm). If the owner wants the Euler/Cayley picture recorded, it is a remark on the average step being the exact bilinear transform.

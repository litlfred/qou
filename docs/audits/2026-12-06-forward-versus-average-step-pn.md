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

## Appendix: trapezoid (midpoint) anchoring run through the mass tables (user chose the trapezoid step, 2026-12-06)
Probe `tables.py` (exact mpmath; reproduces the forward-column figures of `2026-12-06-shifted-nucleon-mass-consumers.md`). Mass column = Z m_p + N m_n − B, so a re-anchoring shifts it by Z·dp + N·dn; binding B is byte-identical in every scenario (B does not read m_p or m_n).
Midpoint = M_N held at the scored 939.00176 MeV, pair split ±Δ′/2; trapezoid multiplier F = ((1−o/2)/(1+o/2))², Q′ = Q·F.

| scenario | dm_p / dm_n (ppm) | m_symbolic mean / median err (2542) | m_ruled mean / median | composite β⁻ median / mean, m_ruled (1009) |
|---|---|---|---|---|
| scored (forward, F=1) | 0 / 0 | 0.06224 % / 0.05798 % | 0.6078 % / 0.6188 % | 81.99 % / 109.44 % |
| forward, F=(1+o)⁻² | 0 / −181.1 | 0.05224 % / 0.04754 % | 0.5973 % / 0.6083 % | 84.64 % / 103.43 % |
| midpoint, F=(1+o)⁻² | +90.7 / −90.6 | 0.06095 % / 0.05653 % | 0.6064 % / 0.6174 % | 84.64 % / 103.43 % |
| forward, F=trapezoid | 0 / −189.6 | 0.05179 % / 0.04703 % | 0.5968 % / 0.6078 % | 84.80 % / 103.16 % |
| midpoint, F=trapezoid | +95.0 / −94.8 | 0.06089 % / 0.05646 % | 0.6064 % / 0.6173 % | 84.80 % / 103.16 % |

Reading. (1) Composite β⁻ depends only on the step Δ′, not on the anchoring (Q shifts by dn − dp), so forward and midpoint give identical β rows; the trapezoid multiplier is a hair worse on the free neutron (−1.56 % vs −0.54 % from the needed Q) but the β median moves 0.16 pt differently (84.80 vs 84.64 %). (2) Midpoint anchoring keeps about 10 % of the forward mass gain (m_symbolic 0.0622 → 0.0610 vs 0.0522) because it spends half of dm on the protons, which are +90 ppm off the pin; it improves nothing that forward does not improve more, and breaks the proton pin. (3) The ladder spacing reads M_N: midpoint leaves it at the scored value (no ladder change); forward lowers it by 0.0851 MeV (+0.0005 pt, as audited). (4) Decoy null: unchanged, one correlated family, expected 0.75 hits against 8 of 20 correlated. Negative result: the trapezoid (average) step as an explicit desymmetrization is not preferred over the forward step on any row, and the composite β⁻ median worsens in every one-sided/trapezoid scenario (81.99 → 84.6–84.8 %).
Checks: `scripts/precision-gates.sh --changed` was started but did not finish in this container (it needed `pip install -e tools/qou-substrate` and then ran over 2 min; known from sibling threads); it did not complete, so it is not green. The probe computes in mpmath; float() is used for display and for the 1 % hit threshold comparison in probe.py (a count, not a result).

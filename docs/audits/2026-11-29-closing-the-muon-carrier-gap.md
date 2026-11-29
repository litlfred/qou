# Closing the 211 ppb muon carrier gap: three routes (2026-11-29)

Owner, 2026-11-29: *"Try all. Dispatch agents"* (13:51Z), then *"Yes, keep all options open."* (14:00Z). This note records what was tested. **No route is closed**: every negative below is scope (a), meaning the tested objects alone do not close the gap, and each route stays open for a better-motivated candidate.

Full reports, pre-registrations and scripts: `/mnt/project-files/lepton-ratio-2026-11-29/close-211ppb/` (`prereg-C1.md`, `report-C1.md`, `prereg-C2.md`, `report-C2.md`, `prereg-C3.md`, `report-C3.md`, directories `c1/`, `c2/`, `c3/`). Every candidate was written down before any evaluation at q₀. q₀ is the proton pin and is used as given, never derived. mpmath ran at 60 to 400 dps.

## The gap

- At q₀ = 1.10997858275138080759…, the carrier gives m_μ/m_e = Vol(4₁)/ℏ_q² = 206.768326370674.
- CODATA 2022 is 206.7682827(46). The carrier is +2.112e-7 above it (9.49σ on the ratio).
- The gap is equivalently the 11.6 ppb separation between the proton and muon pins.
- To close it, M must lose 4.4e-5 relative to Vol/ℏ_q².

## Route 1: the Li₂ side (q-products on the connector g = μe⁻¹)

- **Positive, symbolic-exact.** −log(x; p)_∞ = Li₂^J(x)/ℏ_q, with p = q⁻¹ and Li₂^J the Jackson dilogarithm of step ℏ_q. So two tetrahedra at ζ₆ give Vol/ℏ_q exactly as the singular term in the ℏ_q chart. This is a cleaner origin for the carrier's leading term than the t chart plus Â(t)².
- **Negative, scope (a).** The Jackson pair and the Faddeev-symmetric pair add +0.027 and +0.27 at order ℏ⁰. That is wrong in sign and 600 to 6000 times too large.
- **Scope (b), for this one-parameter family only.** No common real shift makes the pair exact through ℏ². The invariant is the pair of Bernoulli conditions at orders t¹ and t³, which would force Vol = √3(13 ± 3√21)/10.
- **Diagnostic.** In the Nahm sum on the real chart, Vol(4₁) appears as an oscillation frequency (zero spacing → π/Vol), not as exponential growth.

## Route 2: a 4₁ partition function with a₁ = Vol/12

- **Positive, symbolic-exact.** κ ∈ ½ℤ forces the ℏ_q = 1 − q⁻¹ chart: the t, q − 1 and 2 sinh(t/2) charts fail at order ℏ⁻¹.
- **Negative, scope (a).** Every 4₁ object on record fails the one-loop test b₁ = Vol/12: the Kashaev invariant and the Andersen–Kashaev state integrals at levels 1–3, with twists and conjugates. The best reaches 52 %.
- **Proved at levels 1–2.** The two-loop term is a nonzero rational (1/54 at level 1) where 0 is needed.
- **Family-wide.** The coefficients lie in the trace field ℚ(√−3, ζ_k). An exclusion of the whole family is therefore conditional on Vol(4₁) being transcendental, which is open.
- **Framing point.** A Z that made the carrier exact would not close the gap, because the carrier itself overshoots. A real 4₁-sized two-loop term moves M by about 1e-5, which is 40 to 100 times the gap.

## Route 3: derive the proton constant 12

- Three lifts 12 → 2·S(q) with S(1) = 6 were tested: [3]_q!, [3]_q!/q³ and F_Bor(q).
- They move q₀ by −6,254, +79,225 and +79,561 ppb, against a gap of 11.6 ppb. Each is a scope-(a) negative.
- The proton side would need S(q₀) = 6 − 3.7e-5, an order-h⁶ departure. Any lift would have to vanish through h⁴, and no known object does.

## What stays open (owner: keep all options open)

- Route 1: a ratio of partition functions as the mass functional, so that the ℚ(√−3) one-loop data cancel. This needs a corpus reason first.
- Route 1: a phase-based reading of the Nahm-sum oscillation.
- Route 2: Garoufalidis–Zagier descendants and the rational-point series Φ_α. These were not computed.
- Route 3: a bar-even S = 6 + O(h⁶). This is admissible only if a structural reason for flatness through h⁴ is found without looking at q₀.

Default: the CAL-2 carrier stays the calibration, with its 9.49σ residual reported as is.

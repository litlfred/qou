# Gap 1: origin of the slot functional f (F9, 2026-11-30)

Pre-registered with the M_tower lead before compute. Target: f(x) = h Σ_m ln(1 + x q^{−(2m+1)}) = h ln E(x).
The def (def:mass-identity) is linear and log-free. f is assembled in four named steps; each has a verdict.

| step | content | verdict | evidence |
|---|---|---|---|
| S1 levels | K_m = q^{−(2m+1)} (Verma weight λ = −1 = −ρ) | **DERIVED, given the identification (a): radial level m = one-strand framing of writhe m** | Lean `levels_forced_by_stabilisation`: invariance of (1+q²)ⁿ q^{an+bw} τ under both Markov stabilisations at z_D forces a = −1, b = −2, hence level q^{a+bm} = q^{−(2m+1)}, with **no bar hypothesis**. So P_f is not needed for the levels: they come from stabilisation (a ruled principle) plus convention D. Identification (a) is F3f R1 (exponents agree); that the levels ARE the framings is not derived (CHOSEN). |
| S2 statistic | exclusion, 1 + xK (fermionic), rather than (1 − xK)⁻¹ (bosonic) | **CHOSEN** | Both statistics give bar-invariant coefficients over the same levels, the same normalisation and a q-difference equation; the bosonic functional is Li₂^q(x) = −f(−x) (probe). So P_f, the levels, the log and h do not select the statistic: it is the sign of the fugacity. Naive def route REFUTED-(a): binary TL states on identical kinks give a binomial (1 + y)^m, not E(x), which needs a distinct weight per level (probe: x² coefficients differ). |
| S3 log | ln enters | **DERIVED from the ruled extensivity principle (ii)** | Lean `log_of_mul_add`: a continuous F with F(e^{t+s}) = F(e^t) + F(e^s) is c·log. The def's value is multiplicative over independent levels (a trace on a tensor product); extensivity makes the mass additive; Cauchy forces c·ln. This is the named step where the logarithm enters. |
| S4 normalisation | h = 1/Tr K | **DERIVED given S1–S3** (state normalisation, per unit radial weight) | Lean `verma_qdim_hasSum` (SuqHaar) / `radial_weights_hasSum` |

**Net:** f is derived from def:mass-identity + the ruled principles (Markov stabilisation, convention D, extensivity) **except** two choices:
(a) the radial levels are the one-strand framings, and (S2) the exclusion statistic (equivalently the sign of the fugacity x).
Under these, P_f is a **consequence** (λ = −1 forces bar-invariant coefficients), not a premise.
No paper change; if wanted, this comes back as a card (restate conj:mtower-verma-origin as the two choices (a), (S2)).

Files: probe `gap1_slot_origin_probe.py` (+ `.out.txt`); Lean `QOU/MassTheory/MTower/SlotOrigin.lean`
(`levels_forced_by_stabilisation`, `log_of_mul_add`, `rpow_inj`); lean-direct exit 0; no sorry; standard axioms.

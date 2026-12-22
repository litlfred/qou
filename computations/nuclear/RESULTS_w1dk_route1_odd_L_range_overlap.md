# Results: odd/even strength ratio from range and exchange overlap (bean qou-w1dk, route 1, step 4)

Preregistration `PREREGISTRATION_w1dk_route1_odd_L_from_range_overlap.md` (committed before the run). Probe `w1dk_route1_odd_L_range_overlap_probe.py`, output `w1dk-route1-odd-L-range-overlap.result.json`. 60 dps, proton q₀, `selected = "none"`, scope (a), nothing wired, no data.

ρ(ξ) = (1−S)/(1+S), S = exp(−d/ξ), d = (3/2) λ̄_π; target r = q₀²/(q₀⁴+q₀²+1) = 0.328547 (the H₂ sector fraction of step 2).

| ξ (corpus length) | S | ρ | ρ/r − 1 |
|---|---|---|---|
| λ̄ | 0.2231 | 0.6351 | +93.3 % |
| a = λ̄/2 | 0.0498 | 0.9051 | +175.5 % |
| d = 3λ̄/2 | 0.3679 | 0.4621 | +40.7 % |
| 2λ̄ | 0.4724 | 0.3584 | **+9.07 %** |
| λ̄/4 | 0.0025 | 0.9951 | +202.9 % |

**Predictions.** P1 holds: exactly one candidate (ξ = 2λ̄) lies within 10 % of r, and it misses at 9.07 %. P2 holds: none lies within 1 %. P3 holds: both the proportional-coupling premise and the identification of ξ with a corpus length are premises.

**Disposition (scope a negative).** The odd/even ratio is **not derivable** from range and overlap with the corpus lengths: the localisation length ξ is not in the corpus (its own bond-length probes say the same for ħω), and the ξ = 2λ̄ near-hit is a selection hazard of the kind the preregistration names, not evidence. Route 1 therefore reduces to a single missing datum, the nucleon localisation length, shared with bean qou-mbfv. Nothing is wired and the H₂ sector fraction r stays the only derived odd-L quantity.

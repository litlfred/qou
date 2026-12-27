# Result: the norm and trace readouts worsen the tension by six orders of magnitude (2026-12-27)

Preregistration: commit 366f482abe6, before the run. Output: `result.json` (mpmath, 50 digits).

| Readout | q_μ | q_p | proton miss at q_μ | Verdict |
|---|---|---|---|---|
| R0, as now | 1.10997860 | 1.10997858 | −244 ppb | reference |
| R1, norm √(x x̄) | 1.10411 | 1.12302 | +3.7 × 10⁸ ppb (+37 %) | worsens |
| R2, trace (x + x̄)/2 | 1.10438 | 1.12487 | +3.9 × 10⁸ ppb (+39 %) | worsens |

The muon's chiral factor is q¹ and the proton's leading term carries q⁻². Any readout that treats a chiral element through its conjugate mixes q^±1 for the muon and q^±2 for the proton, while the −12 stays fixed. That breaks the balance the present laws were calibrated on. So among these readouts, only R0, the present one, is near the data.

## Certified re-run, 2026-12-27

The root finds are replaced by exact methods; no number changed beyond the 40th digit. Every value in `result.json` is now an interval with a proof:
- Vol(4₁) is enclosed by its Bernoulli series with a proved tail bound.
- Each muon equation is solved in closed form (a square root or a quadratic).
- Each proton equation is enclosed by a certified sign-change bisection (intermediate value theorem).
- The complex solution, where this probe has one, is enclosed and proved unique in its box by the Krawczyk test.

The helpers are in `computations/probes/_certified.py`. The targets are still the measured values, as exact rationals, so this is a measured-inverse readout. It is certified arithmetic, not a derivation.

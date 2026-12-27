# Result: the norm and trace readouts worsen the tension by six orders of magnitude (2026-12-27)

Preregistration: commit 366f482abe6, before the run. Output: `result.json` (mpmath, 50 digits).

| Readout | q_μ | q_p | proton miss at q_μ | Verdict |
|---|---|---|---|---|
| R0, as now | 1.10997860 | 1.10997858 | −244 ppb | reference |
| R1, norm √(x x̄) | 1.10411 | 1.12302 | +3.7 × 10⁸ ppb (+37 %) | worsens |
| R2, trace (x + x̄)/2 | 1.10438 | 1.12487 | +3.9 × 10⁸ ppb (+39 %) | worsens |

The muon's chiral factor is q¹ and the proton's leading term carries q⁻². Any readout that treats a chiral element through its conjugate mixes q^±1 for the muon and q^±2 for the proton, while the −12 stays fixed. That breaks the balance the present laws were calibrated on. So among these readouts, only R0, the present one, is near the data.

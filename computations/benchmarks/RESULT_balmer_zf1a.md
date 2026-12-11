# Result: hydrogen Balmer colour check (bean qou-zf1a)

Run 2026-12-11 after the preregistration commit 95fe09145. Script `computations/benchmarks/balmer_colour_zf1a.py`,
witness `computations/benchmarks/balmer-colour-zf1a.witness.json`. **All preregistered tests pass.**

Comparison target: NIST ASD v5.12, H I (Kramida 2010), accessed 2026-12-11. ASD gives relative intensities only for the
unresolved n -> 2 lines (fine structure unresolved), so by the preregistered rule those single lines are the targets
(Ritz vacuum wavelength, observed wavelength reported beside it). Cite: Kramida, Ralchenko, Reader and NIST ASD Team
(2024), doi:10.18434/T4W30F.

| Line | QOU vacuum λ (nm) | ASD Ritz λ (nm) | O1 ratio residual | O2 λ residual (Ritz) | O2 (observed) | Band |
|---|---|---|---|---|---|---|
| Hα (3→2) | 656.46961 | 656.4632 ± 0.0007 | 0 (reference) | +9.76e-6 | +1.46e-5 | red, in band |
| Hβ (4→2) | 486.27378 | 486.2691 ± 0.0003 | +1.29e-7 | +9.63e-6 | +5.72e-6 | cyan, in band |
| Hγ (5→2) | 434.17302 | 434.1691 ± 0.0003 | +7.30e-7 | +9.03e-6 | +8.80e-6 | violet, in band |
| Hδ (6→2) | 410.29350 | 410.28991 ± 0.00024 | +1.00e-6 | +8.76e-6 | +1.05e-5 | violet, in band |

Tolerance (fixed in advance): α² = 5.33e-5. Largest residual 1.46e-5.

## Reading

- The colours match: Hα red, Hβ cyan, Hγ and Hδ violet, so hydrogen's visible spectrum comes out right with zero fitting.
- The ratios O1 are exact rationals from the 1/n² ladder and agree to about 1e-6.
- Every absolute wavelength is long by about 9e-6. The sign is uniform, as expected from the fine structure and Lamb shift
  the route leaves out. They bind n = 2 more than n ≥ 3, which shortens every Balmer line. This residual is about 10⁴ times
  larger than the ppb-level difference between the Form C and CODATA Rydberg, so this check does not test Form C. It
  tests the ladder and the reduced mass. Closing the 9e-6 needs bean qou-zf1b (Dirac / Sommerfeld levels).

## Erratum to the preregistration

The preregistration lists the n = 6 ratio as 32/25. The rule it states, (1/4 − 1/n²)/(5/36), gives 8/5, and the script
uses the rule. The listed value was an arithmetic slip made before any data were read. No test changed.

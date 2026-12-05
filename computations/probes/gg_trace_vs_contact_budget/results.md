# Results (scope (a), nothing wired)

Preregistration commit `2266629b1`, pushed before computing. Producer `gg_trace_vs_contact_budget_probe.py`, witness `gg-trace-vs-contact-budget.witness.json`, 1/1 assertions. No new Hecke trials; the 8 rows come from the committed `h2-gg-atom` witness (V³ and V⁶ nucleons, T_w0 electron, bond K = V³, s = 4, 5, orders pe and ep). Proton pin, convention D.

| Quantity | Value |
|---|---|
| b_pair (production) | 2.2783 MeV |
| ²H contact budget (one edge at s = 1/2) | 1.1391 MeV |
| ²H AME | 2.2246 MeV |
| −ln ρ, pe, s = 4 | 0.002608 |
| −ln ρ, pe, s = 5 | 0.001504 (V³) / 0.001554 (V⁶) |
| −ln ρ, ep, s = 4 | 0.002608 |
| −ln ρ, ep, s = 5 | 0 (ρ = 1 to 20 digits) |

- Q1/Q2: the largest −ln ρ is 0.0026, so by the preregistered thresholds this is outcome (ii). The implied normaliser α = B/(−ln ρ) is about 853 MeV at s = 4, which is about 374 times b_pair, and 1431–1479 MeV (629–649 times b_pair) at s = 5 (pe). A natural normaliser would have to be hundreds of times the production pair weight.
- Q3: the trace ratio depends on the order and on the bond site (ep, s = 5 gives no drop at all). The γγ bond is not one number.
- V³ and V⁶ nucleons agree at s = 4 and differ slightly at s = 5.

## What it says
The γγ trace bond is about 0.26% at most. A Markov trace ratio alone does not give a deuteron-size bond; the contact count and the trace route are far apart unless an extensive normaliser (qou-brng) of order 10³ MeV is derived. This does not show the contact count is right: it shows the trace route does not currently reproduce it. Which of the cap, the weights or the braiding is wrong is NOT decided here.

## Not done
- ³H (nine strands, two bond sites) is a new compute and was not run.
- The colour-singlet weight (PR 12113: exactly 0 at z_D) is cited, not recomputed.

# Results (bean qou-h1e0)

`probe.py` → `contact-weight-gap-split.witness.json`; 2548 AME rows, proton pin. Verdicts as preregistered.

| band | P signed | J signed | bond /A | unbonded /A | cells /A (MeV) |
|---|---|---|---|---|---|
| 2–16 | +19.48 % | +28.84 % | 2.980 | 0.494 | 2.909 |
| 17–56 | −18.50 % | −4.70 % | 3.062 | 1.106 | 4.481 |
| 57–150 | −23.46 % | −6.02 % | 3.088 | 1.471 | 5.360 |
| 151+ | −25.27 % | −4.47 % | 3.085 | 1.630 | 5.573 |

* **P1 holds, narrowly:** P_err/J_err = 0.675 ≥ 2/3. Two thirds of the light overbinding is in production
  (cells and cap); the contact weight adds the last third.
* **P2 holds:** in the light band the unbonded term (0.49 MeV/A) is the smallest of the three.
* **S3 level:** a_v(AME+C) − a_v(J) = 0.419 MeV. The volume coefficient is bond 3.11 + unbonded 2.30 + cells
  6.99 MeV; cells carry 56 %. Per P3 the 0.419 MeV is not matched to any closed form.

Outcome: scope (a), diagnostic. The contact weight is not where either gap is made: the light-band
overbinding is mostly inherited from the cells and cap, and the cells are also the largest volume term.
The follow-up is on the cell route of qou-h1e0 (the route average / lift, PR #14137), not on the contact
weight. Nothing wired.

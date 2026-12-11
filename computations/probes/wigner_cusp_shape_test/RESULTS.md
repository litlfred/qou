# Results: N = Z Wigner-cusp shape test (run 2026-12-11)

Preregistration `PREREGISTRATION.md` (commit `af8c9b158c23`, before any code). Probe
`wigner_cusp_shape_test.py`, witness `wigner-cusp-shape-test.witness.json` (stamped at `093fa84cdcc8`).
`selected = "none"`; no coefficient was fitted.

**Arithmetic (amended after the first run, same rule and same verdict).** The first run worked in
mpmath at 95 digits. The probe now runs in exact rationals: each per-pair deviation is
`D = max(r/r_f, r_f/r)`, the witness records `G_f` (the product of the two middle deviations), and
`L_f = ½ ln G_f` is the preregistered statistic, so the ranking and the 0.01 tie rule
(`G_2/G_1 < e^0.02`, decided by rational bounds) are unchanged. The `L_f` values below agree with
the first run to every printed digit.

**Outcome.** On the 14 usable even-even pairs (`k = 4 … 30`, `A = 8 … 60`, all eight nuclei measured,
none excluded), the measured cusp ratio `r_k = δV(k,k)/δV(k+2,k)` has median **2.43**. Under the
preregistered rule (smallest median `|ln(r/r_f)|`), the ordering is:

| shape | reading | `L_f` | nearest at |
|---|---|---:|---:|
| `T(T+1)` | isospin SU(2) Casimir | **0.117** | 9 of 14 |
| `T(T+2)` (`∝ D(D+4)`) | production linear kink | 0.290 | 5 of 14 |
| `T(T+4)` | SU(4) Casimir of `(T,0,0)` | 0.806 | 0 of 14 |
| `T²` | no cusp | 0.812 | 0 of 14 |

So **`T(T+4)` does not match better**. It predicts `r ≈ 5.2–7` at these masses (10 at `A = 8`), while
the data sit near 2–3. The isospin shape `T(T+1)` matches best, and the production `D(D+4)` comes second.

**How far the caveat reaches.** The preregistered diagnostic `y/y'` (N = Z+2 against N = Z+4) has median
0.993. Away from `N = Z`, the double difference is therefore close to constant, as every quadratic shape
predicts. Even so, a positive background constant common to `x_k` and `y_k` would pull `r` toward 1.
Pairing and the non-isovector residual pn interaction are such contributions, and this test cannot
separate them. A pure `T(T+4)` isovector term (`r ≈ 5.2`) would be diluted to the measured 2.43 by a common
background `c` of about twice its own `N = Z + 2` value, which is about two-thirds of the measured `y_k`. Checking that would need its own preregistration. As run, the
test does **not** support the SU(4)-Casimir shape over the alternatives.

**What it means for the derivation.** In Wigner's limit the SU(4) Casimir appears only when the
spin–isospin force is SU(4)-symmetric. A force with unequal triplet-even and singlet-even strengths
`V₁₀ ≠ V₀₁` adds spin and isospin Casimir terms, and the isospin one is `T(T+1)`. The spin–isospin
channel split (owner card 2026-12-11, the next draft PR) is what decides the mixture. No coefficient is
taken from this test.

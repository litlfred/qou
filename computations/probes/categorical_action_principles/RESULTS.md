# Results: tests of the categorical-action principles

Preregistration: [PREREGISTRATION.md](PREREGISTRATION.md), committed alone first (`2e80172458`).

## B1. One face-weight change does not carry the T10 gaps (scope a)

Script [b1_face_line.py](b1_face_line.py), output [b1-face-line.json](b1-face-line.json). It reads the
committed T10 witness only, in mpmath.

The gap needs a surface-to-volume ratio `R_obs = g_s/g_v = −2.497 ± 0.066`. Scaling class `k` gives
`R_k = s_k/v_k`:

| class | `v_k` (MeV) | `s_k` (MeV) | `R_k` | z vs `R_obs` | scale needed for the volume gap |
|---|---:|---:|---:|---:|---:|
| **w_face (the test)** | 5.326 | −4.375 | **−0.821 ± 0.099** | **14.1** | +19 % |
| b_pair | 4.489 | −4.685 | −1.044 ± 0.048 | 17.8 | +22 % |
| b_like | 1.769 | −1.846 | −1.044 ± 0.048 | 17.8 | +56 % |
| w_tet | 1.577 | −1.906 | −1.209 ± 0.186 | 6.5 | +63 % |
| w_hinge | 0.484 | −1.090 | −2.251 ± 0.135 | 1.6 | +204 % |
| oct | 1.115 | −2.024 | −1.815 ± 0.224 | 2.9 | +89 % |

- **B1a fails.** The face class has `R_face = −0.82`, 14σ from the required `−2.50`. Raising the face
  weight enough to close the volume gap (+19 %) closes only a third of the surface gap.
- **B1b.** `x_face = +0.185`. Diagnostic only.
- **B1c (reported, not scored).** Only the hinge class is within 2σ (z = 1.6), and it would need its
  weight tripled. Under the preregistration this is not support and not a candidate: picking the one
  class that matches is selection against the target.
- **B1d.** The witness does not carry the absolute weights, so the bulk-neutral direction
  `δw_t = −2δw_f` cannot be evaluated from it. Not done.

**Reading.** In the production cell energy, the face class's surface share is smaller than the
whole cell's (`R_face = −0.82` against `−1.08` for the whole cell, `Σs_k / Σv_k = −15.93 / 14.76`), so the face weight is not the
surface carrier the incidence identity suggests. The identity itself still holds for a pure cell
count; what fails is the assumption that production's face term is one: each face carries an isospin
factor `1 − (p_i p_j p_k + q_i q_j q_k)`, which is not uniform near the surface. The gap needs a term
whose surface share is about 2.3 times the bulk's, which only the six-vertex hinge class has. That is
recorded for the binding thread as a fact about the classes, not as a proposal.

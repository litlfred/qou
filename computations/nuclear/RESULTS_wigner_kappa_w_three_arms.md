# Results: three symmetry-energy arms with the derived κ_W (run 2026-12-11)

Preregistration `PREREGISTRATION_wigner_kappa_w_three_arms.md` (commit `51df2f3a9104`, before any producer change).
Producer `surface_symmetry_skin_and_alpha_quartet_probe.py`. Witness `surface-symmetry-skin-and-alpha-quartet.witness.json`,
stamped at `c070cd6c9207`, `allPassed: true`. `selected = "none"`. **Conditional** on the contact reading.

**κ_W = 3.8622 MeV**, derived as `8 (w_pn − w_like)` at `q₀` (`prop:wigner-coefficient-from-channel-split`).
Nothing was fitted. Arms 0–6 reproduce the committed witness in every existing value. The only new
per-arm fields are the per-class `Q_β⁻` medians, a preregistered output.

| arm | B median % | Q_β⁻ median % (exothermic of 1013) | odd-A / ee→oo / oo→ee % | Q_α median % | Q_α 150–179 / 180–209 / ≥210 % | mid-band signed MeV |
|---|---:|---:|---:|---:|---:|---:|
| `arm_4` (production) | 0.754 | 10.37 (1004) | 10.24 / 12.48 / 9.57 | 15.59 | 16.27 / 25.86 / 9.68 | −0.82 |
| `arm_7` κ_W·T(T+1) | 4.279 | 157.7 (276) | 163.4 / 191.5 / 134.1 | 15.17 | 11.80 / 15.93 / 14.82 | −0.05 |
| `arm_8` κ_W·4T(T+2) | 3.070 | 101.9 (504) | 102.5 / 122.0 / 84.86 | 13.69 | 12.14 / 15.78 / 10.47 | −0.34 |
| `arm_9` κ_W·T(T+4) | 4.167 | 155.0 (291) | 157.6 / 189.1 / 132.6 | 14.99 | 11.68 / 16.52 / 14.67 | −0.06 |

**Reading.** All three arms are far worse than `arm_4` on bindings and `Q_β⁻`. The derived isovector term
is small: κ_W·T(T+1)/A is about `0.97 D²/A` MeV. The kink half it replaces is about
`a_kin^FCC D(D+4)/A` with `a_kin^FCC ≈ 11.7 MeV` (screened), so most of the symmetry energy is lost. This
agrees with `docs/audits/2026-12-05-isospin-bond-classes.md`: the like/pn bond classes carry only a few
MeV of asymmetry. The `Q_α` bands improve (mid-band bias from −0.82 to −0.05 MeV), because `Q_α` steps
keep `D` almost fixed and feel the weaker isovector curvature. That is not evidence for the arms while
`B` and `Q_β⁻` fail. Among the three shapes at this one κ_W, `4T(T+2)` does least damage, because it is the
largest `f`.

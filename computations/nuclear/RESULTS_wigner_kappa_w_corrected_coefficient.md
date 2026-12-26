# Results: the three Wigner arms at the corrected κ_W (run 2026-12-23)

Preregistration `PREREGISTRATION_wigner_kappa_w_corrected_coefficient.md` (commit `19b444c72102`, before any
producer change). Producer `surface_symmetry_skin_and_alpha_quartet_probe.py`. Witness
`surface-symmetry-skin-and-alpha-quartet.witness.json`, `allPassed: true`. `selected = "none"`.
**Conditional** on the contact reading. Owner card 2026-12-23: *"Fix both, report the miss"*.

**κ_W^corr = 5.1496 MeV** = `(32/3)(w_pn − w_like)` at `q₀` (`prop:wigner-coefficient-from-channel-split`,
`36κ_W = 32z(w_pn − w_like)`). The witness checks `3κ_W^corr = 4κ_W` exactly against the 2026-12-11
value `κ_W = 3.8622 MeV`. Nothing was fitted.

**Arms 0–9 are unchanged by this run.** They match, field for field, a run of the same producer without the
new arms on the same tree. Against the committed 2026-12-13 witness they differ only past the 12th
significant figure (for example the `arm_4` binding median 0.75375985155191**06** → 0.75375985155191**48** %),
from input changes on `main` since then, not from this change.

| arm | B median % | Q_β⁻ median % (exothermic of 1013) | odd-A / ee→oo / oo→ee % | Q_α median % | Q_α 150–179 / 180–209 / ≥210 % | mid-band signed MeV |
|---|---:|---:|---:|---:|---:|---:|
| `arm_4` (base) | 0.754 | 10.37 (1004) | 10.24 / 12.48 / 9.57 | 15.59 | 16.27 / 25.86 / 9.68 | -0.82 |
| `arm_7` old κ_W·T(T+1) | 4.279 | 157.68 (276) | 163.42 / 191.54 / 134.13 | 15.17 | 11.80 / 15.93 / 14.82 | -0.05 |
| `arm_8` old κ_W·4T(T+2) | 3.070 | 101.85 (504) | 102.48 / 121.97 / 84.86 | 13.69 | 12.14 / 15.78 / 10.47 | -0.34 |
| `arm_9` old κ_W·T(T+4) | 4.167 | 155.01 (291) | 157.63 / 189.13 / 132.62 | 14.99 | 11.68 / 16.52 / 14.67 | -0.06 |
| `arm_10` κ_W^corr·T(T+1) | 4.148 | 152.16 (298) | 156.24 / 184.44 / 129.09 | 14.85 | 11.67 / 16.60 / 14.32 | -0.08 |
| `arm_11` κ_W^corr·4T(T+2) | 2.558 | 76.63 (608) | 78.80 / 91.70 / 64.98 | 13.28 | 13.01 / 16.90 / 9.59 | -0.46 |
| `arm_12` κ_W^corr·T(T+4) | 4.023 | 147.09 (312) | 148.83 / 181.22 / 127.08 | 14.64 | 11.74 / 16.35 / 13.95 | -0.10 |

**Reading.** The corrected coefficient is `4/3` of the old one, so every new arm carries a larger isovector
term and sits a little closer to `arm_4` than its old counterpart. None comes near it. The best,
`arm_11` (`4T(T+2)`), has a binding median of 2.56 % against 0.754 % and a `Q_β⁻` median of 76.6 %
against 10.4 %. The conclusion of the 2026-12-11 run stands: the derived κ_W, with the like/pn edge
classes as its only input, is far too small to carry the isovector interaction. The kink half it replaces
is about `11.7 · D(D+4)/A` MeV; the corrected `κ_W^corr · T(T+1)/A` is about `1.29 D²/A` MeV.
As before, the `Q_α` bands improve (mid-band bias −0.82 → −0.08 MeV for `arm_10`) because `Q_α` steps keep
`D` almost fixed. That is not evidence for the arms while `B` and `Q_β⁻` fail.

No arm is promoted. A promotion would be a separate owner card.

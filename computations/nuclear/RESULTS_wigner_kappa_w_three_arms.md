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

## Decision and baseline (owner card 2026-12-11: "No, none (Recommended)")

**No Wigner arm is promoted.** This is a negative result: the derived κ_W, with the like/pn edge classes as
its only input, is far too small to carry the isovector interaction.

**Baseline.** The arms are stacked on `arm_4_strutinsky_2h_table_and_k4_quartet` of
`computations/nuclear/surface_symmetry_skin_and_alpha_quartet_probe.py`, witness
`computations/nuclear/surface-symmetry-skin-and-alpha-quartet.witness.json` (#13355), hence 0.754 / 10.37 /
15.59. That is **not** the production headline (0.556 / 9.63 / 18.44), which comes from
`arm_4_combined_ln_shared_hf_pauli_y1` of `computations/nuclear/lipkin_nogami_shared_core_qbeta_qalpha_probe.py`,
witness `lipkin-nogami-shared-core-qbeta-qalpha.witness.json`. **Does the conclusion carry to production?**
Qualitatively yes. Both producers use the same symmetry term,
`−2 a_kin^FCC / (1 + κ_ss A^{−1/3}) · D(D+2)/A` (production line 1025; this producer, `w8a5`). Replacing its
`D(D+4)` half by `κ_W f(T)/A` removes the same ≈ 11.7·D(D+4)/A there and puts the same ≈ 1·D²/A in its
place. The production numbers were not recomputed, so the size of the loss there is not measured.

## The `a_kin` link and the Pauli shape (owner card 2026-12-11: "Record a_kin link + derive D(D+4) shape from Pauli (Recommended)")

- Production's isovector prefactor ≈ 11.7 MeV is the derived Fermi-gas kinetic symmetry coefficient
  **`a_kin = ε_F/3 = 11.6732 MeV` at `r₀^FCC`** (`docs/audits/2026-12-10-second-cumulant-double-row.md`,
  #13387; 8.0224 MeV at `λ̄_π` is the same quantity at another radius). In production it multiplies
  `[D² + D(D+4)]/A`. The `D²` half is the kinetic term; the `D(D+4)` half reuses the prefactor by the
  virial reading.
- `QOU/Nuclear/PauliKineticSymmetryShape.lean` (ring-first, 0 `sorry`). Filling equally spaced, spin-degenerate
  levels separately for neutrons and protons gives exactly
  `8(E_N + E_Z) = d((N+Z)² + (N−Z)² − 4(N+Z) + 2[N odd] + 2[Z odd])`. At fixed `A` and parity class the
  shape is **pure `D²`**, with **no `|D|`-linear term** (`pauli_no_linear_term`). With `d = 8ε_F/(3A)` this is
  `a_kin D²/A`.
- **So the `D(D+4)` shape is not derived from Pauli filling.** Its linear part `4|D|` needs an interaction.
  The derived contact interaction gives `T(T+1) = D(D+2)/4`, with linear part `2|D|`, at the small derived
  κ_W. No step used data, and nothing is wired.

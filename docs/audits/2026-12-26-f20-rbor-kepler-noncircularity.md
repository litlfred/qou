# F20: is the Kepler-ceiling choice of R_Bor over R_4 non-circular? (bean qou-25xo)

Date: 2026-12-26. Thread "Derive the Dirac operator follow-ups". Audit only. No row, label, witness or code is changed here; relabelling the F20 radius choice is the owner's call.

## Question

The 2026-12-25 retirement fit audit (bean qou-25xo) found that `f20_borromean_pion_cloud_and_recoil_bridge_probe.py` picks the cavity radius `R_Bor = 4 G_q(q₀) λ̄_p` over `R_4 = 4 λ̄_p` because the `R_4` arms fall 10.9–15.8 % below the CODATA-required δG_MEC. That is a choice made by the miss. Main `4278583f030` (2026-12-26, `f20_microscopic_ga_and_rbor_probe.py`, Lean `QOU.Nuclear.F20MicroscopicAxialChargeAndBorromeanRadiusBridge`) proposes a structural replacement: MIT bags of radius `R` on the close-packed nuclear lattice must not overpack, `η_bag ≤ η_Kepler = π/(3√2)`. This note checks whether that replacement is circular, and how robust it is.

## Literature

- The MIT bag 1s₁/₂ mode `tan x₀ = x₀/(1 − x₀)`, `x₀ = 2.04279`: Chodos, Jaffe, Johnson, Thorn, Weisskopf, Phys. Rev. D 9 (1974) 3471; DeGrand, Jaffe, Johnson, Kiskis, Phys. Rev. D 12 (1975) 2060.
- The packing ceiling `π/(3√2)` for equal spheres: the Kepler conjecture, Hales, Ann. of Math. 162 (2005) 1065–1185; formal proof Hales et al., Forum Math. Pi 5 (2017) e2.
- Close-packed nuclear lattice models: the FCC model of Cook and Dallacasa, Phys. Rev. C 35 (1987) 1883. The paper's choice is named choice N47.

## The condition in one line

For bag radius `R` and nearest-neighbour spacing `d`, the overpacking ratio is `η/η_K = (t(R)/d)³`. Here `t(R) = 2 R_bag^MIT(R)/λ̄_π` is the touching diameter in pion Compton units. Since `t` is linear in `R`, `t(R_4) = t(R_Bor)/G_q(q₀)`. From the witness `f20-microscopic-ga-and-rbor.witness.json` (85 dps): `G_q(q₀) = 0.916718…`, `t(R_Bor) = 1.496521…` and `t(R_4) = 1.632477…`, and the identity `t(R_4) = t(R_Bor)/G_q` holds to all printed digits.

So a radius is admitted exactly when `d ≥ t(R)`:

| radius | admitted for |
|---|---|
| `R_Bor` | `d ≥ 1.49652 λ̄_π` |
| `R_4` | `d ≥ 1.63248 λ̄_π` |

## Circularity

N47 fixes `d = (3/2) λ̄_π`. The N47 probe (`computations/nuclear/n47_fcc_two_pion_and_touching_bag_probe.py`) supports 3/2 by three mechanisms:

- **A** is the touching-bag packing, and it *uses R_Bor*. Citing A to select `R_Bor` would be circular.
- **B** is the two-Yukawa FCC equilibrium on QOU hadron witnesses. Since the tier-1 remedy of 2026-12-25 it has no F20-MEC arm. It brackets `d/λ̄_π ∈ [1.4208, 1.5764]`. **Correction (same day): B is not free of measured values.** Its vector coupling is `g_ρ^KSRF1 = m_ρ⁰/(√2 f_π^QOU)` with the PDG value `m_ρ⁰ = 775.26 MeV` (`computations/standard_model/vector_meson_leptonic_radiative_and_ksrf_probe.py`, line 60 and line 321), read through a witness file, so `m_v = √2 g_ρ f_π` comes back as exactly 775.26 MeV. Its bracket ends are also truncations (1 shell and 4 shells); the converged 200-shell sum gives `d/λ̄_π = 1.2705`, outside the bracket.
- **C** is the two-pion threshold together with the regular K₄ simplex, which gives exactly `d = 3 a_{2π} = (3/2) λ̄_π`.

Neither B nor C uses `R_Bor` or any magnetic moment, but B uses the measured ρ mass. So the exclusion rests on **C alone**: it is non-circular and uses no measured value beyond the CAL-3 pion scale.

## Robustness

| d / λ̄_π | source | η/η_K for R_Bor | η/η_K for R_4 |
|---|---|---|---|
| 1.4208 | B, lower arm (uses PDG m_ρ) | 1.169 (overpacks) | 1.517 (overpacks) |
| 1.5 | C, exact | 0.993 | 1.289 (overpacks) |
| 1.5764 | B, upper arm (uses PDG m_ρ) | 0.856 | 1.111 (overpacks) |

- **R_4 is excluded at C's exact spacing 3/2**, since `1.632 > 1.5`, with a margin of 29 % in η (8.8 % in `d`). The B rows are kept for context only.
- **R_Bor is admitted only for `d ≥ 1.4965`.** That is the upper half of the bracket, and it includes the exact value 3/2 from C, with a margin of 0.7 % in η (0.23 % in `d`).
- **The ceiling is one-sided.** It excludes `R_4` but does not single out `R_Bor`: any radius with `t(R) ≤ d` passes. Between the two arms the code has, it gives a non-empirical exclusion of `R_4`. It does not derive `R_Bor`.

## Verdict

The Kepler ceiling is a structural, non-empirical reason to drop `R_4`. It is conditional on named choice N47 (through mechanism C; not A, which is circular, and not B, which uses the PDG ρ mass) and on the MIT 1s₁/₂ profile of the bag. It is not circular. What remains is a relabelling: the F20 probe and the register still describe the radius choice as "selection by measurement" (`f20_borromean_pion_cloud_and_recoil_bridge_probe.py` docstring, lines 5–7 and 15–16, `selection_rationale` near line 703). An honest relabel would be **"R_4 excluded by the FCC packing ceiling, conditional on N47 (mechanism C) and the MIT 1s profile; R_Bor is the remaining arm, not derived."** That is the owner's call.

The microscopic g_A gap of F20 (+0.209 % to +0.466 %) is untouched by this note. F20 stays open.

## Can R_Bor itself be derived? (preregistered attempt, 2026-12-26)

Preregistration written before computing: `/mnt/project-files/f20-rbor-derivation-2026-12-26/preregistration.md`. Rules: verdict only by exact identity, never by closeness; no measured value; a candidate that yields a different radius fails. With `R = 4Gλ̄_p`, `t = 8G(m_π/M_p)/ρ` (pure-QOU `m_π/M_p`, `ρ = r_rms/R_bag` from the MIT root `x₀`).

| | candidate | result |
|---|---|---|
| H1 | Kepler saturation at C: bags touch at `d = 3/2` | **fails**: `t(R_Bor) = 1.4965213956`, not 3/2. Saturation would give `G = 0.918849…`, a different radius, 0.23 % above `R_Bor`. |
| H2 | saturation at B's own equilibrium | **fails**: B has no single equilibrium (1, 4 and 200 shells give 1.5764, 1.4208, 1.2705), and it uses PDG `m_ρ`. |
| H3 | "upper half" from B alone | **fails**: B's converged value 1.2705 lies below `t(R_Bor)` and below `t(R_4)`; taken at face value it would exclude both arms. |
| H4 | `8G_q` as a q-deformed Borromean volume | **partial**: at `q → 1`, `G_q → G` (Catalan) and `8G = Vol(S³ ∖ Borromean)` (Thurston; used in `fundamental-knots-operator-basis`). The corpus also writes `8G_q(q₀)` for the ³He Coulomb shift. No block defines a q-volume that equals `8G_q`, so this is a reading of the factor, not a derivation; "radius = ½ Vol · λ̄_p" would still be a choice. |
| H5 | `R_4` as a limit of `R_Bor` | **holds**: `[2k+1]_q → ∞` for `k ≥ 1` as `q → ∞`, so `G_q → 1` and `R_Bor(q) → R_4`. `R_4` is the `q → ∞` (crystal) limit of the Borromean arm, not a rival construction. At `q → 1` the arm becomes `4Gλ̄_p` with Catalan's `G`. |

**No-go.** Neither saturation candidate gives `R_Bor` exactly, so the Kepler ceiling at the N47 spacing does not derive it. Why the spacing sits in the upper half of B's bracket has no answer from B either: B uses a measured mass, and its converged value is in the lower half. What survives is the exclusion of `R_4` at C's exact spacing, and H5's structural fact that `R_4` is the `q → ∞` limit of the same arm. F20's radius stays "Conditional on N47; R_Bor is the remaining arm, not derived."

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
- **B** is the two-Yukawa FCC equilibrium on QOU hadron witnesses. Since the tier-1 remedy of 2026-12-25 it has no F20-MEC arm. It brackets `d/λ̄_π ∈ [1.4208, 1.5764]`.
- **C** is the two-pion threshold together with the regular K₄ simplex, which gives exactly `d = 3 a_{2π} = (3/2) λ̄_π`.

Neither B nor C uses `R_Bor` or any magnetic moment. So the exclusion is non-circular as long as it rests on B or C alone, without A.

## Robustness

| d / λ̄_π | source | η/η_K for R_Bor | η/η_K for R_4 |
|---|---|---|---|
| 1.4208 | B, lower arm | 1.169 (overpacks) | 1.517 (overpacks) |
| 1.5 | C, exact | 0.993 | 1.289 (overpacks) |
| 1.5764 | B, upper arm | 0.856 | 1.111 (overpacks) |

- **R_4 is excluded at every spacing in the R_Bor-independent bracket**, since `1.632 > 1.576`. The margin is at least 11 % in η, which is about 3.5 % in `d`.
- **R_Bor is admitted only for `d ≥ 1.4965`.** That is the upper half of the bracket, and it includes the exact value 3/2 from C, with a margin of 0.7 % in η (0.23 % in `d`).
- **The ceiling is one-sided.** It excludes `R_4` but does not single out `R_Bor`: any radius with `t(R) ≤ d` passes. Between the two arms the code has, it gives a non-empirical exclusion of `R_4`. It does not derive `R_Bor`.

## Verdict

The Kepler ceiling is a structural, non-empirical reason to drop `R_4`. It is conditional on named choice N47 (through mechanisms B or C, not A) and on the MIT 1s₁/₂ profile of the bag. It is not circular. What remains is a relabelling: the F20 probe and the register still describe the radius choice as "selection by measurement" (`f20_borromean_pion_cloud_and_recoil_bridge_probe.py` docstring, lines 5–7 and 15–16, `selection_rationale` near line 703). An honest relabel would be **"R_4 excluded by the FCC packing ceiling, conditional on N47 (mechanisms B/C) and the MIT 1s profile; R_Bor is the remaining arm, not derived."** That is the owner's call.

The microscopic g_A gap of F20 (+0.209 % to +0.466 %) is untouched by this note. F20 stays open.

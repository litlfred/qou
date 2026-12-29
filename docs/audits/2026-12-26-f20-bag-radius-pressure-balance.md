# F20: does the bag's own pressure balance fix R_Bor? (follow-up to bean qou-25xo)

Date: 2026-12-26. Thread "Derive the ρ meson mass". Audit only: no row, label, witness or code is changed here.

## Question

`R_Bor = 4 G_q(q₀) λ̄_p` is the radius that F20, F28 and part of F25 use. [The packing audit](2026-12-26-f20-rbor-kepler-noncircularity.md) showed that close packing does not derive it. This note tests the remaining internal route, the stationarity of the bag energy in the radius, and checks which length `R_Bor` denotes in each module.

Verdicts below come from exact identities. No candidate is judged by how close it lands to `R_Bor` or to data. The test was not preregistered.

## Literature

- The bag energy is `E = Ω/R + (4π/3) B R³`, with a term `Z₀/R` for the zero-point energy: Chodos, Jaffe, Johnson, Thorn, Weisskopf, Phys. Rev. D 9 (1974) 3471; DeGrand, Jaffe, Johnson, Kiskis, Phys. Rev. D 12 (1975) 2060.
- `Z₀` is not settled. Bernotas and Šimonis, "Effect of the Casimir energy on the bag model phenomenology of light hadrons" ([arXiv:1206.6764](https://arxiv.org/abs/1206.6764)), treat it as a fitted parameter, state that the Casimir term is repulsive, and report that early fits used the opposite sign. Milton, Phys. Rev. D 27 (1983) 439, is their source for the computed value, which carries a logarithmic cutoff.
- I read arXiv:1206.6764 through an extracted summary, and did not open the 1974, 1975 and 1983 papers.

## The identity

Let `r` be the wall radius, `M` the total mass, `x₀ = 2.0427869…` the lowest massless cavity mode, and write `Ω = 3x₀ − Z`. Here `Z` collects every other term that scales as `1/r`: zero-point, centre-of-mass and gluon exchange. Stationarity makes the volume energy one third of `Ω/r`, so

  `M r = (4/3)(3x₀ − Z)`.

The pressure `B` drops out. If `Z = 0`, then `M r = 4x₀ = 8.171…`. Since `x₀ > 1` and `G_q ≤ 1`, this excludes both `R_Bor` (`M r = 3.667…`) and `R_4` (`M r = 4`). If `Z` is free, every radius is allowed, and choosing `R_Bor` is the same as choosing `Z = 3x₀ − 3G_q`. **So one number is missing, the offset `Z`, and nothing on main supplies it.** A search of `computations/` for a zero-point or `Z₀` term in a bag found none.

| radius | `Z` if it is the wall | `Z` if it is the rms radius |
|---|---|---|
| `R_Bor` | 3.3782 | 2.3557 |
| `R_4` | 3.1284 | 2.0129 |

(rms means `r_rms = ρ r` with `ρ = 0.72897…`.) Packing at the N47 spacing, `2r ≤ (3/2) λ̄_π`, is equivalent to `Z ≥ 3x₀ − (9/16)(M_p/m_π) = 2.3469…`: a bound on the same missing number, not its value.

The identity is for massless quarks; F20's probe gives them the mass `M_p/3`. The exclusion at `Z = 0` survives this. The three quark energies alone are at least `3x₀/r`, because the mode energy grows with the quark mass, and `3x₀ = 6.128…` already exceeds `M r` for both radii in both readings (at most `4/ρ = 5.487…`).

## Two inconsistencies on main

**1. `R_Bor` denotes two different lengths.**

- F20's own probe solves the cavity with the wall at `R_Bor`: `f20_borromean_pion_cloud_and_recoil_bridge_probe.py` sets `mu_q = mp_R / m_div` and applies the boundary condition there. `nucleon_cloudy_bag_radii_probe.py`, which feeds F28, does the same and computes the rms radius as a fraction of it.
- The packing test reads `R_Bor` as the rms radius: `rho * R_bag = R_rms`, `R_rms = mpR * lp` in `QOU.Nuclear.F20MicroscopicAxialChargeAndBorromeanRadiusBridge`.

The exclusion of `R_4` depends on this reading. Touching diameters in units of `λ̄_π`, against the spacing `3/2`:

| | rms reading (packing test) | wall reading (F20's probe) |
|---|---|---|
| `R_Bor` | 1.4965, fits | 1.0909, fits |
| `R_4` | 1.6325, overpacks | 1.1900, **fits** |

With the length F20 actually uses, packing excludes neither radius. The present status of F20, "`R_4` is excluded by the close-packing ceiling", therefore does not support the choice made in F20's probe.

**2. Two modules give the bag at `R_Bor` two different pressures.**

- `qou_substrate_multiscale_and_sz_continuum_bridge_probe.py` sets the volume energy to `M_p/4`.
- `qou_heavy_light_decay_constants_and_bag_factors_probe.py` sets `4πB R_Bor⁴ = 3x₀`, which makes it `x₀/R_Bor`.

Their ratio is `4x₀/(M_p R_Bor) = 2.228…`. The first is right only if the `1/r` terms sum to `(3/4) M_p`, which needs `Z = 3.378`; the second assumes `Z = 0`, and its bag then weighs `2.228 M_p`.

## The pressure as an input

An independent value of the pressure would also fix the radius, since the balance gives `M = 4 · (4π/3) B r³`. Main has none: every bag pressure used in a derivation there is computed from `R_Bor` (`qou_substrate_multiscale_and_sz_continuum_bridge_probe.py`, `qou_heavy_light_decay_constants_and_bag_factors_probe.py`, `pseudoscalar_leptonic_helicity_suppression_probe.py`), and the gluon condensate in `hadronic_tau_decay_rtau_bridge_probe.py` is computed from that pressure.

## Verdict

`R_Bor` is not derived, and the bag model with main's inputs cannot derive it. F20's radius needs one further input, the offset `Z`. F28 and the F20 part of F25 inherit this. Closing the row would take a derivation of `Z`, or of the pressure `B`, that does not use `R_Bor`.

The owner chose to correct the F20 status and to open the proposition as a PR (card tap 16:37:54Z). The identity, the exclusion at `Z = 0`, the equivalence with `Z` and a proof that no function of `(M, x₀)` gives the radius are formalised in `QOU.Nuclear.BagRadiusUndetermined`, paper block `prop:bag-pressure-balance-leaves-radius-free`.

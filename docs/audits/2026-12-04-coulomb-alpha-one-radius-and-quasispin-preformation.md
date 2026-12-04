# One radius for Coulomb and α, and quasi-spin α preformation

**Date:** 2026-12-04 · **Beans:** `qou-usft` (Coulomb radius), `qou-q0gw` (α preformation) · **Epic:** `qou-myts`
**Preregistration:** [`PREREGISTRATION.md`](../../computations/probes/coulomb_alpha_one_radius/PREREGISTRATION.md), committed before the probe.
**Probe:** [`coulomb_alpha_one_radius_probe.py`](../../computations/probes/coulomb_alpha_one_radius/coulomb_alpha_one_radius_probe.py) (mpmath 50 dps, proton pin), witness `coulomb-alpha-one-radius.witness.json`. 5/5 preregistered checks hold.
**Nothing is wired.** No production number, content block or Lean statement changes. AME2020 / NUBASE2020 are the comparison boundary only.

## Literature first

* Nuclear charge radii run as `r₀A^{1/3}` with `r₀` falling from about 1.5–1.7 fm (A ≤ 4, loosely bound) to 1.2 fm (heavy); Angeli–Marinova 2013 tables. Coulomb displacement energies: Nolen–Schiffer 1969.
* α touching radii `r₀(A_d^{1/3} + 4^{1/3})` with `r₀ ≈ 1.2` fm are standard in Gamow–Condon–Gurney fits (e.g. Buck–Merchant–Perez 1990).
* Preformation from pairing: Mang 1960; Lovas, Liotta, Insolia, Varga, Delion, Phys. Rep. 294 (1998) 265; Qi, Xu, Liotta, Wyss, PRL 103 (2009) 072501 (formation amplitude tracks pair-transfer strength). Quasi-spin: Kerman 1961; Racah 1943 (seniority). These are comparisons for the counting rule below, not inputs.

## Part R — the corpus has two nuclear lengths, and the coefficient runs with A

Coulomb cell `c = q₀² = 1.23205` (owner-confirmed today, Conditional on `CellFibreSteps`) versus the α-WKB FCC packing coefficient `c_fcc = (3/(4π√2))^{1/3}·(3/2) = 0.82900` (Table 3.5a), both times `λ̄_π`. Ratio 1.486.

| mirror pair | ΔE_C err, c = 1 (production) | c = q₀² | c = c_fcc | c each pair needs |
|---|---|---|---|---|
| ³H/³He | +24.2 % | **+0.76 %** | +49.8 % | 1.242 |
| ⁷Li/⁷Be | +27.8 % | +3.7 % | +54.1 % | 1.278 |
| ¹¹B/¹¹C | +8.7 % | −11.8 % | +31.1 % | 1.087 |
| ¹³C/¹³N | +13.5 % | −7.9 % | +36.9 % | 1.135 |
| ¹⁵N/¹⁵O | +7.2 % | −13.0 % | +29.3 % | 1.072 |
| ²³Na/²³Mg | −2.3 % | −20.7 % | +17.9 % | 0.977 |
| ²⁷Al/²⁷Si | −5.3 % | −23.2 % | +14.2 % | 0.947 |
| ³⁹K/³⁹Ca | −6.3 % | −23.9 % | +13.1 % | 0.937 |

| emitter | WKB dex, c_fcc (Table 3.5a) | c = q₀² | c = 1 | touching c needed at S = 1 |
|---|---|---|---|---|
| ²¹²Po | −0.35 | −5.94 | −2.95 | 0.808 |
| ²¹⁴Po | −0.14 | −5.98 | −2.84 | 0.821 |
| ²²²Rn | +0.14 | −6.30 | −2.80 | 0.837 |
| ²¹⁰Po | −1.26 | −7.60 | −4.15 | 0.761 |
| ²²⁶Ra | +0.19 | −6.51 | −2.86 | 0.839 |
| ²³⁸U | +0.41 | −6.66 | −2.80 | 0.850 |

* **R1 holds.** As a touching radius the Coulomb cell makes every heavy emitter 5.6–6.6 dex too fast. `c = q₀²` is a light-nucleus charge cell, not a heavy-nucleus matter radius.
* **R2 holds.** The FCC coefficient overshoots ³H by +50 % and lands +13 % at ³⁹K.
* **R3 holds.** The needed coefficient falls monotonically, 1.24 (A = 3) → 0.94 (A = 39) in the Coulomb sector, and sits at 0.81–0.85 at A ≈ 210–238 in the α sector, bracketing `c_fcc = 0.829`.

**Reading.** One coefficient cannot serve the model. The data trace a single crossover from the cell value `q₀²` (few-body, all surface) to the packing value `c_fcc` (saturated bulk). The two sectors measure different geometric objects (uniform-equivalent charge radius with derived shapes, versus a sum of touching radii), so the agreement of the heavy α value with `c_fcc` is suggestive, not a proof. The open object is now sharp: **derive `c(A)` with `c(3) = q₀²` and `c(∞) = c_fcc`**, from the strand picture, without choosing the crossover from these tables. The pressure-radius growth (audit 2026-12-03 §6, exponent 0.194 vs 1/3) is one candidate mechanism; it has not been tested against these two end points.

Consequence for the production card (`c = q₀²` everywhere): it fixes A ≤ 7 and makes A ≥ 11 worse, because it applies the few-body end point to bulk nuclei.

## Part P — α preformation from quasi-spin pair removal

Rule: the zero-range J = 0 pair at a point is proportional to the shell's quasi-spin lowering operator (addition theorem Σ_m |Y_jm|² = (2j+1)/4π), so removing one pair from N pairs in a shell of pair degeneracy Ω has strength `W(N, Ω) = N(Ω − N + 1)`, and `S = κ·W_p·W_n`. Orbits by Mayer–Jensen filling (same input class as the accepted ²¹⁰Po rule). The radial-overlap constant κ is not derived (the q-Bessel shells have no radial-node rule), so only κ-free ratios are tested.

| ratio to ²¹⁰Po | quasi-spin W_pW_n | Mayer–Jensen Π1/(2j+1) | empirical S_req ratio | quasi-spin error | MJ error |
|---|---|---|---|---|---|
| ²¹²Po | 25/5 = 5 | 0.2 | 8.09 | **−0.21 dex** | −1.61 dex |
| ²¹⁴Po | 40/5 = 8 | 0.32 | 13.1 | **−0.22 dex** | −1.61 dex |

* **P1 holds** (both within 0.30 dex). **P2 holds** (MJ misses by 1.6 dex). The open-shell coherence missing in bean `qou-q0gw` is quasi-spin pair coherence: the MJ 1/(2j+1) rule counts one m-substate configuration, while the J = 0 pair at a point sums all 2j+1 coherently. MJ closes ²¹⁰Po alone because its neutron side is Ω = 1.
* Both ratios miss by the same −0.21 dex, which points at the ²¹⁰Po neutron **hole** pair in 3p1/2 (a different radial overlap from the particle pairs), not at the counting.
* **P3 (comparison only):** κ that ²¹⁰Po alone would need is 0.0111. It is not an input. The absolute preformation stays open until κ (the radial overlap of the pair with the α) is derived; with κ open, no scorecard row moves.
* The current Table 3.5a row "²¹²Po + Racah S_mid = 25/81" uses a mid-shell normalisation that differs between ²¹⁰Po and ²¹²Po; the κ-free ratio here removes that inconsistency.
* Actinides need S > 1 (²²²Rn 1.39, ²²⁶Ra 1.55, ²³⁸U 2.54); no preformation can help (`seniority_cannot_close_barrier_excess`). Part R shows their miss is the touching coefficient: they need 0.84–0.85 against `c_fcc = 0.829`, a 1–2.5 % larger radius.

## Process note

The first run read `S_req = 10^{−dex}` (sign slip in the probe, not in the preregistration); fixed to `S_req = T_WKB/T_exp = 10^{dex}` before any reading, and the bean's known values (²¹⁰Po 0.0553) confirm the fix.

## Next

1. Derive `c(A)` between the two end points (Part R); preregister any candidate before running it.
2. Derive κ, the radial overlap of a J = 0 pair with the α, on the q-Bessel shells; this needs the radial-node rule (PR #11336 D10).
3. Lean: a sorry-free `QuasiSpinPairRemoval` with `W(N, Ω) = N(Ω − N + 1)`, its particle–hole symmetry, and κ-freeness of the ratios (existing `mayerJensenFourWeight_eq_four_racah` already carries the identity).

Scope (a). No measured value is in any proof.

# One radius for Coulomb and α, and quasi-spin α preformation

**Date:** 2026-12-04 · **Beans:** `qou-usft` (Coulomb radius), `qou-q0gw` (α preformation) · **Epic:** `qou-myts`
**Preregistration:** [`PREREGISTRATION.md`](../../computations/probes/coulomb_alpha_one_radius/PREREGISTRATION.md), committed before the probe.
**Probe:** [`coulomb_alpha_one_radius_probe.py`](../../computations/probes/coulomb_alpha_one_radius/coulomb_alpha_one_radius_probe.py) (mpmath 50 dps, proton pin), witness `coulomb-alpha-one-radius.witness.json`. 5/5 preregistered checks hold.
**Nothing is wired.** No production number, content block or Lean statement changes. AME2020 / NUBASE2020 are the comparison boundary only.

## Literature first

* Nuclear charge radii run as `r₀A^{1/3}` with `r₀` falling from about 1.5–1.7 fm (A ≤ 4, loosely bound) to 1.2 fm (heavy); Angeli–Marinova 2013 tables. Coulomb displacement energies: Nolen–Schiffer 1969.
* α touching radii `r₀(A_d^{1/3} + 4^{1/3})` with `r₀ ≈ 1.2` fm are standard in Gamow–Condon–Gurney fits (e.g. Buck–Merchant–Perez 1990).
* Preformation from pairing: Mang 1960; Lovas, Liotta, Insolia, Varga, Delion, Phys. Rep. 294 (1998) 265. Quasi-spin: Kerman 1961; Racah 1943 (seniority). These are comparisons for the counting rule below, not inputs.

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

## Addendum (same day): two data-free laws c(A) from FCC packing

Owner: *"are we missing polytope / (q-)tetrahedra packing work? the packing is in the electrical network / graph q^k tower."*
Preregistered in [`PREREGISTRATION-c-of-A.md`](../../computations/probes/coulomb_alpha_one_radius/PREREGISTRATION-c-of-A.md) before code
(not blind: both end points were known). Probe `c_of_A_probe.py`, witness `c-of-A.witness.json`. Packing sequence fixed from
geometry: site-centred FCC ball, bulk = all 12 neighbours present.

| pair | φ(A) | c, L1 | c, L2 | ΔE_C err, c = q₀² | L1 | L2 |
|---|---|---|---|---|---|---|
| ³H/³He | 0 | 1.232 | 1.108 | +0.8 % | +0.8 % | +12.0 % |
| ⁷Li/⁷Be | 0 | 1.232 | 1.040 | +3.7 % | +3.7 % | +22.9 % |
| ¹¹B/¹¹C | 0 | 1.232 | 1.010 | −11.8 % | −11.8 % | +7.6 % |
| ¹³C/¹³N | 0.077 | 1.193 | 1.000 | −7.9 % | −4.9 % | +13.5 % |
| ¹⁵N/¹⁵O | 0.067 | 1.198 | 0.992 | −13.0 % | −10.6 % | +8.0 % |
| ²³Na/²³Mg | 0.043 | 1.210 | 0.971 | −20.7 % | −19.2 % | +0.7 % |
| ²⁷Al/²⁷Si | 0.037 | 1.213 | 0.963 | −23.2 % | −22.0 % | −1.7 % |
| ³⁹K/³⁹Ca | 0.026 | 1.219 | 0.948 | −23.9 % | −23.1 % | −1.1 % |
| **median abs** | | | | **12.4 %** | **11.2 %** | **7.8 %** |

Heavy α WKB at S = 1 (dex): L1 −4.1 to −5.5; L2 −1.6 to −2.0 (²¹⁰Po −3.1).

* **C0:** c_fcc / q₀⁻² − 1 = +2.14 %. The FCC end point is near q₀⁻² but not equal to it.
* **C1 holds:** the FCC ball reaches φ = 0.39 at A = 240. A bulk-fraction law converges far too slowly, and L1 is little better than c = q₀².
* **C2 holds:** L2 (packed FCC core plus a skin of one q₀² cell) brings the mirror median from 12.4 % to 7.8 %. It is within 2 % for A = 23–39, and too large at A ≤ 7 (+12 %, +23 %).
* **C3 fails:** L2 makes heavy α 1.6–2.0 dex too fast. The touching radius R(A_d) + R(⁴He) carries two skins, and the α's own skin (0.40 λ̄_π against a 1.32 λ̄_π core) is the bulk of the excess.

**Reading.** The skin law is the first data-free c(A) that tracks the A = 11–39 Coulomb rows. It breaks in two places: at A ≤ 7, where the nucleus is all skin, and in the α touching geometry. Neither is fixed here. Nothing is wired. Next: take the skin from the network tower (the q^k step count of the boundary layer), not from one cell, and preregister it.

*Cross-check, seen after the run:* the packing thread's greedy max-contact FCC growth (`/mnt/project-files/ilp-polytope-qtet-2026-12-04/fcc_greedy_seq.json`) gives φ = 0.128 / 0.348 / 0.366 at A = 39 / 210 / 238. That is the same slow approach, so L1 fails on either sequence. That thread also reported that a mean-coordination variant z̄/12 gives c ≈ 0.95 / 0.89 at A = 39 / 210 but misses A = 3. It was seen after the data and is not adopted. Any use of it needs its own structural preregistration.

## Addendum 2 (owner "go", 16:13Z): the skin from the step count. Both new forms fail

Preregistered in [`PREREGISTRATION-skin.md`](../../computations/probes/coulomb_alpha_one_radius/PREREGISTRATION-skin.md). Probe `skin_probe.py`, witness `skin.witness.json`.
T1: skin = q₀² − 1 (unsigned minus signed holonomy of one γγ vertex). T3: fold one q₀² cell into the FCC packing in quadrature,
ρ² = c_fcc²(A^{2/3} − 1) + q₀⁴. Reference: L2 (one-cell skin).

| | L2 | T1 | T3 |
|---|---|---|---|
| mirror median abs ΔE_C err | **7.8 %** | 16.3 % | 17.8 % |
| ³H/³He | +12.0 % | +25.4 % | +19.1 % |
| ³⁹K/³⁹Ca | −1.1 % | +4.4 % | +7.5 % |
| heavy α WKB dex (²¹²Po … ²³⁸U) | −2.0 … −1.6 | −1.3 … −0.8 | −1.1 … −0.5 |
| ²¹⁰Po | −3.1 | −2.3 | −2.1 |

* K1 fails, K2 fails, K3 fails, K4 holds. Both step-count skins are too thin for the light Coulomb rows, and still too thick for α.
* The disclosed head estimate for T3 (c_eff ≈ 1.21 at A = 3) was an arithmetic slip (q₀⁴ = 1.518, not 2.30); the probe value is 1.042.
* **Reading.** The Coulomb rows and the α touching radius pull in opposite directions on the skin: Coulomb wants a thick skin at small A, α wants a thin one at large A. One skin term on one sharp radius cannot serve both. That points back to the shape: a diffuse surface, rather than a sharp touching radius plus a uniform ball. No candidate is adopted. L2 stays the best data-free law for A = 11–39 Coulomb.

## Addendum 3: review of an owner-pasted analysis (Kron capacity, A^{-1/3} interpolation, quartet factor)

The owner pasted an outside analysis and asked for a critical review ("applicable?"). Each claim, checked:

1. **"c(A) = c_fcc + (q₀² − c_fcc)·A^{−1/3} gives c(3) ≈ 1.232."** This is law L2 above, already preregistered and scored. By its own formula c(3) = 0.829 + 0.403·3^{−1/3} = 1.108, not 1.232, so ³H/³He is +12 % and ⁷Li/⁷Be +23 %. The A = 39 value (0.948 against 0.937 needed) is right. Mirror median 7.8 %. Its α claim (the touching radius follows the bulk lattice constant c_fcc) is what Table 3.5a already does. That is two radii for two observables, not one law, and the split itself still needs deriving.
2. **"Kron reduction / Rayleigh monotonicity contracts the radius per A^{1/3}."** Tested, preregistered ([`PREREGISTRATION-capacity.md`](../../computations/probes/coulomb_alpha_one_radius/PREREGISTRATION-capacity.md), probe `capacity_probe.py`, witness `capacity.witness.json`, float64 diagnostic). The Green's-function capacity of the packed cluster (unit bonds; a uniform q-weight cancels) gives Cap(1) = 8.9229 (Watson 12/1.344661 = 8.9242, a check to 0.01 %). The radius law R ∝ Cap(A) gives a coefficient that **rises** with A: one-cell anchor 1.23 → 1.69 (A = 3) → 2.30 (A = 39) → 2.47 (A = 234); ³H anchor 1.23 → 1.67 → 1.80. The data need it to fall (1.24 → 0.94 → 0.81–0.85). Q1–Q3 hold on both cluster sequences, and the box bias is under 0.14 %. **Rayleigh monotonicity is true, but it moves the radius the wrong way.** Adding sites adds capacity sublinearly at small A, so a few-site cluster is electrically small, not large.
3. **"Quartet folding factor 1 + [2]_q₀/3 = 1.670 closes the 0.21 dex."** The needed factors are 1.617 (²¹²Po) and 1.642 (²¹⁴Po); 1.670 is 3 % and 2 % high. That expression is the 2→3 bipyramid conductance ratio (`high-energy-impact-folding-rebound`), picked after seeing 1.62 from a menu that also has 4/3 and S_⊥. No map from conductance to formation amplitude is given, so it is a selection, not a derivation. Physically, ²¹⁰Po's α also takes a proton pair and a neutron pair (a hole pair), so a pn-quartet factor should appear in all three and cancel in the ratios. The −0.21 dex sits on the particle-vs-hole side (Part P). Routed to the nuclear-tests thread as a reading.
4. **"W(v, Ω) already formalised."** Yes: `mayerJensenFourWeight_eq_four_racah` in `SeniorityAlphaPreformation.lean`. The paste's ²¹⁴Po/²¹²Po ratio "1.60 vs 1.605" is 1.600 vs 1.625 on these data (1.6 % off). Still a good check.
5. **Citations.** arXiv:1406.7851 is an unrelated paper; Lam–Pylyavskyy "Electrical networks and Lie theory" is arXiv:1103.3475 (ANT 9 (2015) 1401). arXiv:1807.03282 is Galashin–Pylyavskyy on the Ising model and the orthogonal Grassmannian, with no tetrahedron-equation proof. arXiv:1905.03522 (Gorbounov–Talalaev) uses the tetrahedron property as known and does not prove it.

**Applicable:** the surface/bulk crossover idea (it is L2, the best data-free law so far) and the electrical-network vocabulary. **Not applicable as stated:** capacity/Kron as the radius mechanism (wrong sign), the c(3) value, and the 1.670 quartet factor. The packing thread's layer count (skin = one FCC step, D(A) = 2, 3, 4 at A = 14, 76, 218; `fcc_layers.json`) agrees with L2's one-cell skin. That layer count matching a Y–Δ reduction depth is proved only for planar circular networks (Curtis–Ingerman–Morrow); in 3D it is an analogy.

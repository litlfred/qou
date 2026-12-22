# Preregistration: derived volume and surface coefficients of arm_4 (bulk cell count), and the conversion cusp

Written 2026-12-15, before any number below is computed. Owner card tap 12:01:02Z, option A "Derive the bulk
coefficients" on "Which binding and decay residuals should be worked next?" (milestone drain T3; beans qou-fbqu,
qou-ymc9, qou-q0gw, qou-y2np, qou-cd2y, qou-tcl0). The scope is a plan plus probes. Nothing is wired. Any production
change needs a later card.

## What production does (read from the code)

`lipkin_nogami_shared_core_qbeta_qalpha_probe.py` evaluates the TFCG cell count E(A) (pair, face, tetrahedron, hinge,
octahedron; caps are the geometric mean of the vertex caps min(1, 3/deg); edge shares z_D q^(−k/2)) on the eight heavy
FCC shells A ∈ {68, 104, 140, 180, 216, 240, 276, 312}, at Z = A/2 (p_pref sublattice filled first). It then fits
E(A)/A = a_vol − a_surf A^(−1/3) by least squares, giving a_vol = 14.76 and a_surf = 15.93 MeV. Both coefficients come
from a two-term regression over A ≤ 312, where u = A^(−1/3) runs from 0.147 to 0.245. A curvature term (u²) would be
absorbed into both.

## Literature first

* Liquid drop and droplet model: Weizsäcker 1935; Myers and Swiatecki 1966, 1969. The droplet model adds a curvature
  term a_c A^(1/3).
* Broken-bond (nearest-neighbour) surface energy of a lattice: the surface energy is the cohesive energy of the bonds
  cut per unit area (standard solid-state result; Wulff construction for the equilibrium shape).
* Corpus:
  * `2026-12-06-weyl-surface-size-from-complex.md`: the exposed area of the FCC shell ordering is 1.42–1.51× the
    smooth sphere area.
  * `2026-12-05-strong-volume-deficit-map.md`, `2026-12-05-octahedral-cavities-strong-deficit.md`
  * `2026-12-05-beta-conversion-strong-split.md`: the cusp.
  * Probe `bulk_terms_site_geometry` (PR #14430): arms O1 and S1–S3. On the cell count's isospin dependence, the
    ordered p_pref filling gives a cost linear in |N−Z| (c_W ≈ 2.63 MeV per unit), and the delocalized reading
    removes it (c_W = 0.005).

## Derivation (no AME, no fit)

**V∞, the bulk per-nucleon cell energy.** On the infinite FCC lattice, with ordered isospin (p_pref = protons, others
neutrons, Z = N), every site is equivalent up to the p/n swap. Every vertex has degree 12, so every cap is
(3/12) = 1/4 per vertex. Every interior edge lies in 2 tetrahedra and 2 octahedra, so it has share z_D q^(−2). Define
a_vol∞ = (energy of all cells, each split equally among its vertices) per site. Compute it as that local density at
the central sites of a large cluster (A = 1000 and A = 2000, which must agree to 10⁻⁶ relative). This is a property
of the cell count, not a fit.

**Surface energy.** S(A) = a_vol∞·A − E(A) on the eight heavy shells, with E(A) computed directly with ordered
occupancy. As a check, the direct E(A) must reproduce production's spline values at Z = A/2 to within the star
filling difference, which is reported.

**Arms** (all on production arm_4; the same arms on O1, w_oct = n_eff(1)·w_tet, as a secondary column):
* **V1:** a_vol = a_vol∞. a_surf = least squares of S(A)/A^(2/3) on a constant over the eight shells (one coefficient
  from the model's own numbers, as production, but with a_vol no longer free).
* **V2:** a_vol = a_vol∞. (a_surf, a_curv) = least squares of S(A) = a_surf A^(2/3) + a_curv A^(1/3). The binding gains
  −a_curv A^(1/3). This is the droplet-model curvature term, read from the cell count.

Scores (same metrics as PR #14430): binding median %, A ≤ 16 band, Q_α 1051, Q_β 1009/1013, isobar κ_S, the
three-term bulk residual (A ≥ 57), and the signed medians in A bands. The heavy-band median (A ≥ 151) is the target
the card names (about +22 MeV of overbinding).

**Cusp (qou-ymc9).** No new arm. PR #14430's S1 and S3 are the test on this footing: the cusp is a property of the
ordered placement and vanishes in the delocalized reading. This probe records it in the plan and cites the
witnesses. It does not re-run them.

## Predictions (before any number)

* **P1:** the central-site density converges, |a_vol∞(1000) − a_vol∞(2000)| < 10⁻⁶ relative.
* **P2:** a_vol∞ lies within 1 MeV of the regression's 14.76. The regression's bias is a curvature leak
  (a_vol_reg − a_vol∞ ≈ a_curv ū²), which is small at ū ≈ 0.19.
* **P3:** the one-coefficient surface (V1) fits S(A)/A^(2/3) with relative scatter under 5 %, and V2's curvature
  coefficient is significant (|a_curv| above its standard error).
* **P4:** neither V1 nor V2 removes the heavy overbinding. The heavy-band median moves by less than 5 MeV. That
  overbinding is not a regression artefact of a_vol, a_surf.

A pass for V1 or V2 needs all of the following against production arm_4: heavy-band median reduced by at least half,
binding median no worse, and Q_α and Q_β no worse. A pass would go to a card. It is not wired.

## Addendum 1: what grows in the heavy excess (diagnostic D1), owner 12:20Z "all", pushed before it runs

On bases P (production) and V1 (a_vol∞ with its V1 surface), record every arm_4 term per bulk nucleus: volume a_vol·A,
surface −a_surf·A^(2/3), symmetry, shell, deformation, octupole, pairing, −Pauli blocking and −E_C. For the A ≥ 57
bulk nuclei, report each term's median in the bands 57–150, 151–208 and > 208, and regress dB = B_model − B_AME on the
terms. Each term T_k gets a scale s_k: dB = Σ (s_k − 1)·T_k, least squares, one term at a time and all together. The
diagnostic is which single term's scale removes most of the A-growth (rms of the band medians). Diagnostic only:
no scale is used anywhere. That would be a fit.

Prediction: on V1 no single term removes the growth. The best single term is −E_C (Coulomb, which grows as
Z²/A^(1/3)) or the volume term, with a scale within 5 % of 1. That means the excess is a smooth volume-plus-Coulomb
mismatch, not one broken term.

## Addendum 2: a_surf from facet energies and the Wulff shape (arm W), pushed before it runs

The mass-descent thread proved (PR #14577, `QOU/MassTheory/MassDescentReadout.lean`, bean qou-sfbd) that a trace
readout vanishes on commutators. So a surface term can only come from how the element depends on the nucleon graph:
cells missing at the boundary. This arm derives exactly that, with no regression over shells.

**Facet energies.** For each facet n ∈ {(100), (110), (111)}, build a slab of the ordered lattice: sites with
0 ≤ p·n ≤ T, where T is even and large enough that the mid-plane density equals a_vol∞ to 10⁻⁸. Use the production
cell weights, caps and shares (the same `build_tfcg_oct_complex`). Laterally, select a central column whose
in-plane fractional coordinates are in [−c, c) for two in-plane lattice vectors a, b, so it holds whole periods,
with c + 4 ≤ L. Then σ_n = Σ_column (a_vol∞ − ρ_i) / (2·(2c)²·|a×b|), in MeV per u² (u = d/√2, the integer-lattice
unit). Two values of c must agree to 10⁻⁸.

**Wulff shape.** W = {x : x·n̂ ≤ σ_n for all 26 facets of the three families}. Its volume V_W comes from exact
vertex enumeration (mpmath). The scaling identity Σ σ_f A_f = 3V_W gives **a_surf^W = 3 V_W^(1/3) v₀^(2/3)**, with
v₀ = 2 u³ per site. Production weights; the O1 variant is a secondary column.

**Arm W (base P):** a_vol = a_vol∞, a_surf = a_surf^W, no curvature. Scored as in section 2.

**Predictions.**
* σ(111) < σ(100) < σ(110) per unit area (broken-bond ordering for FCC).
* a_surf^W lies in [15, 20] MeV and below V1's 19.62, because V1's shell fit also carries edge and corner energy.
* With a_surf^W below V1, arm W binds the heavy band *more* than V1. It fails the pass test (the heavy median halved).

This arm derives a_surf; it does not, by itself, try to fix the excess, which D1 places in Coulomb and symmetry.

## Addendum 3: exact arithmetic (owner, 2026-12-15, same ruling as PR 14430's "make exact"), methods only

`score.py` no longer uses numpy, `statistics` or float64: the three-term residual and the D1 joint scales use the exact
normal equations in mpmath (`mp.lu_solve` on the Gram matrix), and the medians are exact. `wulff.py` keys its facet
normals by integers. No arm, prediction or pass criterion changes.

## Addendum 4: derived Coulomb and symmetry on the derived coefficients (arms WX, WXF), owner 2026-12-15 18:20Z "how address coloumb/surface issues?", pushed before it runs

D1 puts the heavy excess in Coulomb and symmetry, not in volume or surface. Both have derived replacements already in
the corpus, so this addendum combines them with arm W. Nothing is fitted.
* **WX** = W (a_vol∞ = 15.379, a_surf^W = 18.360) plus the site-sum Coulomb of `coulomb_fcc_site_radii`. That is
  every `ec_single_yukawa` replaced by the isospin-averaged FCC site sum at d = (3/2)λ̄_π with the Y½ spread, plus the
  Slater exchange term. This is the same Coulomb as arm B2 of `bulk_terms_site_geometry`.
* **WXF** = WX plus F1's symmetry term: the kinetic half softened by κ_k = 1.5974900 (certified,
  `bulk_terms_site_geometry/fermi-split.json`), with the virial half unchanged.

**Additive estimate** (shifts read off existing witnesses, assumed additive; signed median dB, MeV):

| | A 57–150 | 151–208 | > 208 |
|---|---|---|---|
| production | +1.9 | +16.2 | +30.1 |
| W − production | +11.0 | +33.2 | +50.6 |
| site-sum Coulomb + exchange (B2) − production | −15.5 | −59.4 | −90.5 |
| WX, estimate | −2.6 | −10.0 | −9.8 |
| F1 − O1 | −1.0 | −2.7 | −5.1 |
| WXF, estimate | −3.6 | −12.7 | −14.9 |

**Pass (each arm):** |signed median dB| ≤ 15 MeV in all three bands, *and* a binding median below arm W's 2.32 %.
A second, stricter mark is a binding median below production's 0.56 %; it is not expected.
**Fail:** any band beyond ±15 MeV. That would mean the three shifts are not additive, or that a term outside
volume, surface, Coulomb and symmetry carries the growth.
Q_α and Q_β are reported and not scored.

## Addendum 5: the β-valley diagnostic D2 (owner 18:23Z, "Fix Coulomb Z-slope first"; route card pending), pushed before it runs

Corpus first: `docs/audits/2026-12-07-strong-outward-placement.md` and `…-strong-ground-state-coulomb.md` closed
proton placement. No placement got below the uniform site-sum Coulomb, and the literature puts Coulomb polarisation at
a few MeV in ²⁰⁸Pb. Both the ball and the site sum have the form Z(Z−1)·f(A), so the site sum's Z-slope at fixed A has
the right shape and is about 16 % stronger. This diagnostic measures what moves the Q-values. It is diagnostic only:
nothing is fitted and nothing feeds back.

**D2**, on arms P, W, WX, WXF, over AME2020 nuclides with A ≥ 57 (non-estimated):
1. **Valley.** For each A, Z₀ is the most bound isobar among the AME-listed ones, once for the model and once for AME.
   Report the median signed ΔZ₀ = Z₀(model) − Z₀(AME) per band (57–150, 151–208, > 208).
2. **Isobar steps.** For each adjacent pair (Z, Z+1) at fixed A, the step residual is
   r = [B_m(Z+1) − B_m(Z)] − [B_AME(Z+1) − B_AME(Z)]. Split the model step into its Coulomb, symmetry and other parts.
   Report the band medians of r and of each part.

**Predictions.**
* P: |median ΔZ₀| ≤ 0.5 in every band.
* WX: median ΔZ₀ between −3.5 and −1.5 in the heavy bands (too few protons). The β-valley estimate gives
  a_c/a_sym × 1.16 → ΔZ₀ ≈ −2.8 for A = 208, and the Slater exchange reduces it.
* The WX − P change in the median step residual is carried by the Coulomb part to at least 80 %.
* If these hold, the Q_β loss is the Coulomb-to-symmetry balance, and the next derivation is the symmetry stiffness,
  not placement.

## Addendum 6: the one-pion tensor term on the sites (arm T), owner card 18:29Z "Pion tensor term on the sites", pushed before any code

**Object.** The static one-pion-exchange pair energy between sites i, j at distance r, x = r/λ̄_π:
V_ij = c · τ_i·τ_j · [σ_i·σ_j Y(x) + S₁₂ T(x)], Y = e^(−x)/x, T = (1 + 3/x + 3/x²) Y, S₁₂ = 3(σ_i·r̂)(σ_j·r̂) − σ_i·σ_j.
Range λ̄_π, as in production. Spin and isospin come from production's own layering (addendum 6 of
`bulk_terms_site_geometry`, Cook's FCC):
* sites are integer (x, y, z) with x + y + z even, at spacing d = (3/2)λ̄_π;
* isospin layers ⟂ z, with τ_z = +1 on even z;
* spins are ±ẑ, with s = (−1)^x.
In this classical ordered state, τ_i·τ_j → t_i t_j and σ_i·σ_j → s_i s_j, so S₁₂ = s_i s_j (3 r̂_z² − 1).

**Strength (a reading, flagged; the corpus has no pion coupling).** The corpus has a g_A in tension
(`rem:magnetic-axial-g-tension`) and no f_π, so f²/4π cannot be formed. The strength c is instead read from the
corpus pair bond: the OPE central energy of a T = 0, S = 1 pair at the nearest-neighbour distance equals the pn bond,
3c·Y(x_d) = b_pair, with x_d = 3/2 and b_pair = 2.278280187 MeV. No measured value enters.

**Symmetry energy from the ordered state.** Let t_e and t_o be the mean τ_z on even and odd layers (mean field), and
δ = (Z − N)/A = (t_e + t_o)/2. Per site,
E(δ) = (c/4)[(t_e² + t_o²) S_same + 2 t_e t_o S_cross],
with S_same = Σ_{j≠0, Δz even} s₀s_j g(r_j), S_cross = Σ_{Δz odd} s₀s_j g(r_j) and g = Y + (3 r̂_z² − 1) T.
* **Reading D (dilution, primary):** extra neutrons go onto the proton layers, t_o = −1 and t_e = 1 + 2δ. Then
  E(δ) − E(0) = c(S_same − S_cross)·δ + c·S_same·δ². The symmetry coefficient per nucleon is a_T = c·S_same, and the
  linear |N − Z| (Wigner-like) coefficient is c(S_same − S_cross).
* **Reading U (uniform, diagnostic):** t_e = t_o = δ, so a_T^U = (c/2)(S_same + S_cross).
* The lattice sums are certified arb sums: an explicit finite shell sum plus a proved exponential tail bound.

**Target (from D1, D2 and §11):** about +11 % of production's symmetry coefficient, 2a_kin/(1 + κ_ss u). That is
+2.2 MeV per δ² at A = 208, and +2.9 MeV in bulk.

**Predictions.**
* P1: a_T (reading D) is positive, so the tensor term stiffens the symmetry energy.
* P2: a_T lies in [0.7, 6.6] MeV, within a factor 3 of the +2.2 target.
* P3: the tensor part (the T(x) terms) is larger in magnitude than the central part (the Y(x) terms) in S_same.

**Pass:** P1 and P2 hold. Then arm WXT = WX plus a_T·(N − Z)²/A in the symmetry term is scored against the addendum 4
bar, and D2 is rerun on it. **Fail:** P1 or P2 fails, which is recorded as a negative for the tensor route at this
strength reading.

## Addendum 7: every bulk piece derived (arms WXL, WXFL), owner 18:40Z "keep exploring optios", pushed before it runs

Arm L1 of `bulk_terms_site_geometry` (§18) derived the virial half as the Hartree–Fock exchange of a central (Wigner,
x₀ = 0) contact force: c_pot = (1/3)(a_vol + (9/5)a_kin), with shape D(D+4)/A. That turns the last reading of the
symmetry potential half into "derived under the Wigner-force reading". Here it is combined with the derived bulk:
* **WXL** = WX plus L1's virial half, with c_pot evaluated at the derived a_vol∞ = 15.379, which gives 13.01 MeV.
* **WXFL** = WXL plus F1's kinetic softening (κ_k = 1.5974900).
Volume, surface, Coulomb and both symmetry halves are then all derived. The D(D+4) shape and the Wigner reading stay
flagged. D2 is rerun on both.

**Predictions.**
* c_pot = 13.01 MeV, 0.13 below a_kin. The symmetry step weakens by about 1 %, so the D2 heavy valley shift stays in
  [−2.5, −1], and the step residual moves by under 0.3 MeV from WX or WXF.
* The binding median is within ±0.2 points of WX (0.51 %) or WXF (0.70 %).
* **Pass (the "fully derived" bar):** the binding median is below 1 % and every signed band is within ±15 MeV, for
  at least one of the two arms.

## Addendum 8: Q_α by term (diagnostic D3), recommended option on the owner's next-step card, pushed before it runs

Diagnostic only: nothing fitted, nothing fed back. It covers parents with A ≥ 100 whose α daughter (Z − 2, N − 2) is
also a non-estimated AME2020 entry, and whose Q_AME > 0. Both Q-values use the same mass table:
Q = B(Z−2, N−2) + B(⁴He) − B(Z, N).
* The residual is r_α = Q_model − Q_AME. Report the median of r_α and of |r_α|/Q_AME per band (100–150, 151–208,
  > 208).
* Split the model Q into its producer parts: volume, surface, curvature, symmetry, shell, deformation, octupole,
  pairing, Pauli and Coulomb, plus ⁴He's own model binding. Report the band medians of each part for P, W, WX and
  WXL.

**Predictions.**
* The bulk change from P to W shifts the parent-to-daughter part of Q by 4Δa_vol − Δa_surf(A^(2/3) − (A − 4)^(2/3)),
  with Δa_vol = +0.619 and Δa_surf = +2.433. That is about −1.4 MeV at A = 208, from volume and surface alone, plus
  any change in ⁴He's model binding.
* The W − P change in the median r_α is carried at least 80 % by the volume and surface parts together with the ⁴He
  part.
* From W to WX the Coulomb part changes the median r_α by under a third of the P → W change. So Q_α's loss is mainly
  the derived volume and surface, not the Coulomb.

## Addendum 10: the Coulomb α step (diagnostic D4), bean qou-xb2h; recommended option on the owner's open Q_α card, pushed before it runs

D3 (RESULTS §14) put the WX Q_α overshoot on the Coulomb change from parent to daughter (+2.8 to +4.3 MeV over the
ball) and on ⁴He's model binding (+1.0 MeV). Along isobars, the site sum's Z-step is supported by mirror displacement
energies, which are pure Coulomb: median signed −0.62 % for A ≥ 7 (`coulomb_fcc_site_radii` §3). This diagnostic asks
where on the α line the overshoot sits. Nothing is fitted and nothing is wired.

**D4.** It uses the same decays as D3 (A ≥ 100, daughter in AME, Q_AME > 0) and arms W (ball Coulomb) and WXLT
(site sum plus exchange). Write each arm's Coulomb part as E_C = Z(Z−1)·f(Z, A), an effective per-pair factor that
absorbs the exchange term. The α step then splits exactly as
ΔE_C = E_C(Z, A) − E_C(Z−2, A−4) = (4Z − 6)·f(Z, A) + (Z−2)(Z−3)·[f(Z, A) − f(Z−2, A−4)],
a **Z step** (more charge at the parent's size) plus an **A step** (the size change). Report the band medians of
both parts, of their site-minus-ball differences, and of the ratio f_site/f_ball at the parent.
Also report the median r_α of WXLT with ⁴He set to AME (the ⁴He part removed), as a counterfactual. It is not an arm.

**Predictions.**
* P1: for A ≥ 151, site sum minus ball in the α step is +3 to +5 MeV, and the Z-step part carries at least 70 % of it.
* P2: f_site/f_ball at the parent is 1.10–1.20 for A ≥ 151 (E_C(²⁰⁸Pb) 781 against 674 MeV).
* P3: with ⁴He at AME, WXLT's median r_α stays above +1.5 MeV in every band, so ⁴He alone does not explain Q_α.
* If P1 and P2 hold, Q_α asks for an f about 10–15 % smaller than the site sum, while the mirror energies ask for the
  site sum's f. That conflict is an A-range question: the mirrors cover A ≤ 75, the α emitters A ≥ 100.

## Addendum 11: self-consistent Coulomb (arm WXLT-Z2), owner card 2026-12-22 09:25Z "Draft PR + Z-squared Coulomb arm", pushed before it runs

D4 (RESULTS §16) found the proton self-energy removed twice: once by the pair count Z(Z−1) of the site sum, and again
by the Slater exchange, which is a local-density Fock term and cancels the self-energy of a Z² Hartree term. The
consistent derived form keeps the exchange and restores the Hartree count:
E_C = Z²·f(A) + E_x^Slater(Z, A) for Z ≥ 2, with f(A) = S(A)/(A(A−1)) the site sum's per-pair factor (= E_C^site(2, A)/2).
A single proton keeps E_C = 0, its exact value. Every other term is as in WXLT. Nothing is fitted.

**Predictions** (WXLT: binding 1.24 %, Q_α 54.0 %, Q_β 14.9 %, signed dB −8.0 / −19.8 / −30.2 MeV):
* E_C(⁴He) goes from −0.32 to +0.25 MeV, so ⁴He's model binding falls by 0.57 MeV, to +1.22 above AME.
* The D3 median r_α falls by 0.6–0.9 MeV in every band: ⁴He accounts for 0.57, and the parent-to-daughter
  2f + (Z−2)Δf for about 0.2.
* The Q_α median falls by at least 4 points below WXLT's 54.0 %. **This is the pass bar.**
* Q_β moves by under 1.5 points, since the isobar step changes by only f ≈ 0.1 MeV.
* Binding worsens. The signed dB moves down by about Z·f, roughly −3 / −6 / −9 MeV by band, so the binding median
  rises above WXLT's 1.24 %. That cost is recorded, not used to choose.

## Addendum 12: D5, the shape of the bulk underbinding (coordinator relay 2026-12-22 09:28Z citing the owner, "Keep sibling queues filled"), pushed before it runs

WXLT-Z2's signed dB is −14.3 / −29.1 / −40.5 MeV. D5 asks which term's shape the underbinding follows. It uses the
bulk sample that D1 uses (A ≥ 57, bulk phase). For every single term t and every pair {t, u} of the model's own parts
{vol, surf, sym, coulomb}, it solves dB ≈ k_t·t (+ k_u·u) by the exact normal equations. It reports, for each basis:
the k values; the band-median rms after removal (as D1 does); the plain rms over all nuclides; and, for the pairs
with coulomb, the share of the >208 median dB that the coulomb column carries.
**It is a diagnostic. No k is used anywhere, and no term is rescaled.**

Already seen when I wrote this: the D1 band medians and D1's single-term scales for WXLT-Z2 (vol 1.011, coulomb 0.956).
A two-column solve on three band medians, done by hand, gave about 0.3 % of vol plus 3.3 % of coulomb. The predictions
are made with that in view, so they test whether it holds nuclide by nuclide, not just on the medians:
* P1: of the six pairs, {vol, coulomb} has the lowest plain rms.
* P2: in that pair, the coulomb column carries ≥ 60 % of the >208 median dB, and k_coulomb lies between 0.02 and 0.05.
  That is, the site-sum Coulomb with exchange is 2–5 % too strong for binding.
* P3, by reading the gap-3 radii witness: the Y½·D2 charge radius is already +1.4 % too large at A ≥ 200 (gap 3
  RESULTS §1). So a too-small radius cannot explain a 2–5 % Coulomb overshoot, and the lead is the energy functional,
  not the geometry.

## Addendum 13: D6, which cell class could carry D5's volume and surface demand (coordinator relay 2026-12-22 09:32Z, ordering by my own recommendation), pushed before it runs

D5 asks for Δa_vol ≈ +0.0208 × 15.379 = +0.320 MeV and Δa_surf ≈ +0.0479 × 18.360 = +0.879 MeV. Their ratio is
R* = Δa_s/Δa_v ≈ 2.75. D6 splits the derived pair (a_vol∞, a_surf^W) by cell class c ∈ {bond (b_pair, b_like), face,
tet, hinge, oct}. For each class alone (all other weights zero, caps and placement unchanged), it computes:
* the bulk density v_c, read on the mid-plane of the (111) slab, the same check that gives a_vol∞ in §6;
* σ_f,c for the three facets, with wulff.py's slab, T = 8, L = 7, c = 3.

With the Wulff shape held fixed, a_surf is first-order exact in the σ's (it is stationary in the shape), so
s_c = a_surf^W · Σ_f e_f σ_f,c / σ_f, where e_f are the production facet energy shares. Checks: Σ v_c = a_vol∞ and
Σ σ_f,c = σ_f, to 10⁻²⁰. Then r_c = s_c / v_c. Scaling class c's weight by (1 + λ) moves the pair by λ(v_c, s_c), so
one class can carry the demand only if r_c is near R*.
**Diagnostic only. No λ is computed or used.** What I know beforehand: the O1 change of the oct weight moved
(a_v, a_s) by (0.658, 1.323), so r_oct ≈ 2.01; and Σ s_c / Σ v_c = 1.194.

* P1: the order is r_bond < r_face < r_tet ≤ r_hinge ≤ r_oct, so the higher a cell's order, the more of it is lost at the surface.
* P2: no class has r_c within ±15 % of R* = 2.75, that is, in [2.34, 3.16]. So no single weight rescale reproduces D5.
  The lead would then be how cells are capped at the surface (the three-strand port caps min(1, 3/deg)), not a weight.
* **Decision rule:** if P2 fails, the class whose r_c is in the window becomes the lead, and I will look for a derivation
  of its weight. If P2 holds, the lead is the surface caps.

## Addendum 14: the Turaev–Viro-to-additive hinge bridge (owner card 2026-12-22 10:00Z, "Build a TV-to-additive bridge"), pushed before any bridge number is computed

**Conventions.** Kauffman–Lins spin networks with integer labels n = 2j. [n] is the q-integer, Δ_n = (−1)^n [n+1], and
θ(a, b, c) and Tet[A B E; C D F] are as in Kauffman and Lins, *Temperley–Lieb Recoupling Theory* (1994), ch. 8–9.
The state-sum density of a complex is Π_e Δ_e · Π_t Tet_t / Π_f θ_f, the Turaev–Viro form without the global vertex
factor, which diverges at generic q. Everything is a rational function of q, evaluated at q₀ (`constants.q_at`), with
no logarithm.

**Already found, before any bridge number:** the production factor is η_TV = [2]²/([3]²[4]) = −1/(Δ₂·θ(2,2,2)), checked
exactly by sympy. So the corpus's labelling is spin 1 (n = 2) on every edge, and η_TV is the inverse of one spin-1
edge dimension times one (2,2,2) θ-net. This fixes the labelling the bridge uses: every edge has n = 2.

**The bridge.**
* **B0, all labels fixed.** The density is a product over cells, so the amplitude of two tetrahedra sharing an edge
  equals the product of their amplitudes divided by the shared edge's own. The connected (Möbius) ratio
  η₀ = Z(h)·Z(e)/(Z(t₁)·Z(t₂)) is exactly 1, and the hinge's additive weight is 0. That is a statement of locality.
  Its consequence, a weight of 0, is already excluded (§23).
* **B1, primary: the shared edge's label summed.** The other ten edges keep n = 2, and the shared edge's label j runs
  over the admissible set {0, 2, 4}, which is finite because the faces (2, 2, j) must be admissible. For one
  tetrahedron, g(j) = Tet[2 2 j; 2 2 2] / θ(2, 2, j)², taken with the face holding j in Tet's E slot, after removing the
  factors that do not depend on j. Then Z(t) = Σ_j Δ_j g(j), Z(h) = Σ_j Δ_j g(j)², Z(e) = Σ_j Δ_j, and
  η₁ = Z(h)·Z(e)/Z(t)². The additive weight is the first-order connected part, **w_hinge^B1 = w_tet · (η₁ − 1)**: zero
  when the tetrahedra are independent, in line with B0.
* **Scoring, by D6's exact linearity:** Δ(a_vol, a_surf) = (w^B1/w_hinge − 1)·(0.5406, 1.7050) MeV, against D5's demand
  of (+0.320, +0.879).

**Predictions:**
* P1: if every Δ_j > 0 and g is real, then η₁ ≥ 1 by Cauchy–Schwarz, so w^B1 ≥ 0. I check that the Δ_j are positive
  at q₀.
* P2: no numeric prediction for η₁. I have not evaluated it, and any guess would be a guess.
* **Pass:** each of Δa_vol and Δa_surf lies within a factor of 2 of the demand, between half and twice it.
* **Fail, recorded as such:** anything else. Nothing is wired either way.

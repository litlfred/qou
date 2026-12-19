# Results: the bulk terms on the site-sum geometry (gap 3, route 4)

Preregistration: [`PREREGISTRATION.md`](PREREGISTRATION.md), pushed in 4f20bd2f4 before any code; addendum 1
(4ad40d375) and addendum 2 (d0a0ea4b4) each pushed before the runs they name. Script: [`bulk_arms.py`](bulk_arms.py),
one JSON per arm (`arm-*.json`). Every arm runs the production producer's own source with read-only hooks; the
producer's witness is never written. Nothing is wired, nothing is fitted, no measured value enters a model number or
a proof. AME2020 is the comparison boundary; g, κ and the shape fits are diagnostics of the residual only.

## 1. Arms (all on X½ = site-sum Coulomb, spread Y½, spacing (3/2)λ̄_π, unless C0)

| arm | what changes | a_vol / a_surf | binding | A ≤ 16 | Q_α | Q_β 1009 | κ_C | κ_S | ΔB A 57–150 / 151–208 / > 208 |
|---|---|---|---|---|---|---|---|---|---|
| C0 | production (ball, c = 1) | 14.76 / 15.93 | 0.556 % | 1.98 % | 18.4 % | 9.63 % | +0.135 | 0.112 | +1.9 / +16.2 / +30.1 |
| B0 | site sum (reproduces X½ exactly) | 14.76 / 15.93 | 4.41 % | 1.98 % | 87.6 % | 34.2 % | −0.020 | 0.103 | −33.0 / −75.0 / −98.6 |
| B1 | + a_kin at the site density (×0.889) | same | 3.56 % | 1.98 % | 92.8 % | 70.7 % | −0.020 | 0.240 | −26.0 / −63.6 / −78.5 |
| **B2** | **+ Coulomb exchange (Slater)** | same | **2.33 %** | 2.08 % | 87.7 % | **25.3 %** | **+0.001** | 0.087 | −13.5 / −43.3 / −60.4 |
| B12 | B1 + B2 | same | 1.71 % | 2.08 % | 92.8 % | 58.3 % | +0.001 | 0.223 | −6.8 / −32.2 / −40.6 |
| M0 | B0 + min cell cap | 14.53 / 20.19 | 17.5 % | 15.4 % | 149 % | 34.9 % | −0.025 | 0.097 | −154 / −250 / −308 |
| M2 | B2 + min cell cap | 14.53 / 20.19 | 15.3 % | 15.4 % | 149 % | 25.4 % | −0.004 | 0.082 | −135 / −218 / −270 |

E_x(²⁰⁸Pb) = −33.8 MeV; site-sum E_C(²⁰⁸Pb) = 781.0 MeV.

## 2. The shape of what is left (G3, G4; 2,150 measured bulk nuclides, A ≥ 57)

| arm | (A, A^(2/3)) rms | (A, Z²/A^(1/3)) rms | (A, A^(2/3), (N−Z)²/A): volume, surface, asymmetry; rms |
|---|---|---|---|
| C0 | 3.23 | 3.69 | +0.57, −2.56, −0.55; 2.98 |
| B0 | 5.85 | 2.15 | −1.07, +3.29, +2.41; 1.95 |
| B2 | 4.09 | 3.00 | −0.88, +3.36, +1.56; 1.98 |
| M2 | — | — | −1.12, −0.83, +1.56; 1.94 |

(dB = B_model − B_AME, MeV per unit shape. Negative volume = the model needs more volume binding; positive surface = it
needs more surface cost; positive asymmetry = it needs a stiffer symmetry term.)

* On the site sum the residual is not a volume-plus-surface pair. With the asymmetry shape added, the fit is good
  (rms about 2 MeV) and stable across B0, B1, B2: about **0.9–1.1 MeV per nucleon more volume binding, about
  3.3 MeV × A^(2/3) more surface cost, and a symmetry term about 1.5–2.4 MeV stiffer**.
* On B2 the bulk target is a_v ≈ 15.6, a_s ≈ 19.3 MeV, so a_s/a_v ≈ 1.23. That is the surface-to-volume ratio of a
  raw contact count (1.23–1.27, strong-volume deficit map), not the TFCG's 1.08.

## 3. Checks against the predictions

| | prediction | result |
|---|---|---|
| P1 | B0 reproduces X½ | **holds** (identical to every printed digit) |
| P2 | B1: κ_S 0.15–0.25, binding 3.5–4.4 %, \|Δg_v\| < 0.15 | **mostly holds**: κ_S 0.240, binding 3.56 %; Δg_v = 0.205 fails |
| P3 | B2: ΔB(Pb) +25–40, κ_C 0.00–0.06, binding 2.5–4.0 %, g_v toward 0 by 0.1–0.3 | **holds** except binding (2.33 %, better than the window) |
| P4 | B12 does not close | **holds** (\|g_v\| 0.54, binding 1.71 %, Q_β 58 %) |
| P5 | class shapes (G1) | **not run**: G4 made the single-class question moot (the gap needs three shapes, not one class) |
| P6 | Coulomb-shaped pair within 10 % of the liquid-drop pair | **fails**: far better (2.15 vs 5.85 MeV on B0); the three-term fit explains it |
| PM1 | M: \|Δa_vol\| < 0.3, Δa_surf 0.5–3 | Δa_vol −0.23 holds; Δa_surf **+4.26** overshoots |
| PM2 | M worsens binding; fixes shape not size | **holds**, and overshoots: the surface coefficient flips to −0.83 |
| PM3 | light nuclei lose binding | **holds**, badly (A ≤ 16 median 2.0 → 15.4 %) |

## 4. Reading

1. **Coulomb exchange is the one clean gain.** It is standard (Slater 1951; FRDM's c₄ term), has no free number, and
   on the site sum it takes the Coulomb isobar slope to κ_C = +0.001 ± 0.003, binding from 4.41 to 2.33 % and Q_β from
   34 to 25 %. It double-counts the self-pair already removed by Z(Z−1) (about 10 MeV at Pb, stated in advance).
2. **The one-density symmetry term goes the wrong way.** a_kin at the site density softens the symmetry term by 11 %;
   κ_S doubles to 0.24 and Q_β doubles. The symmetry term was already about 10 % too soft. So production's
   a_kin at ρ = ½ λ̄_π⁻³ is one of the compensating pieces, and the symmetry term needs a stiffer derivation, not a
   density change.
3. **The surface is where the TFCG shape is wrong, and the admissible cap overshoots it.** Production's geometric-mean
   cell cap is not a joint occupancy at the surface (T3, `geomean_not_joint`). Its admissible projection (min) moves
   a_surf by +4.3 MeV against a target of about +3.4, and breaks light nuclei. So the right cell weight at the surface
   lies between the two; neither is derived as the answer.
4. **What stays open is a volume term of about 0.9–1.1 MeV per nucleon** (about 6 % of a_vol), with a surface cost of
   its own. This is the corpus's strong-volume deficit (Hafstad–Teller inter-quartet contacts), which the weak c = 1
   Coulomb had been hiding since the octahedral term was adopted. No corpus weight for it is in hand.
5. **Q_α does not move** (88 % on every site-sum arm) until the A-trend of the residual is closed, because Q_α reads the
   difference of the residual over four nucleons.

## 5. The two derivations (addendum 3, owner card "Do both derivations")

Base B2 (site sum + Coulomb exchange). Corpus weights computed on 2026-12-05, applied here for the first time at the
site-sum geometry.

| arm | weight used | a_vol / a_surf | binding | A ≤ 16 | Q_α | Q_β | residual volume, surface, asymmetry |
|---|---|---|---|---|---|---|---|
| B2 | production | 14.76 / 15.93 | 2.33 % | 2.08 % | 87.7 % | 25.3 % | −0.88, +3.36, +1.56 |
| JL | inter-quartet bond × J₀(4,4)/J(1,1) = −0.131 | 9.03 / 7.90 | 52.4 % | 2.08 % | 493 % | 25.4 % | −6.59, +11.2, +1.54 |
| JM | inter-quartet bond × J(4,4)/J(1,1) = 0.864 | 14.07 / 14.97 | 8.21 % | 2.08 % | 136 % | 25.3 % | −1.57, +4.31, +1.56 |
| **O1** | **w_oct = n_eff(1)·w_tet = 2.265 w_tet** | **15.34 / 16.98** | **2.33 %** | 4.77 % | **47.8 %** | 25.4 % | **−0.30, +2.33, +1.56** |
| O2 (sensitivity) | n_eff(2) = 1.710 | 14.93 / 16.23 | 1.32 % | 2.21 % | 77.4 % | 25.4 % | −0.72, +3.07, +1.56 |
| O3 (sensitivity) | n_eff(3) = 2.631 | 15.62 / 17.48 | 4.52 % | 6.32 % | 29.5 % | 25.4 % | −0.03, +1.84, +1.56 |

**Route 1 fails in sign, as predicted.** The corpus junction trace makes a bond between two quartets weaker than an
ordinary pair bond under both readings (Markov 0.864, lowest spin −0.131). Replacing the inter-quartet bond weight
by it removes binding (Δa_vol −0.69 and −5.7 MeV, both inside their predicted windows), while the residual asks for
more. The Hafstad–Teller term is not what the corpus's own junction trace gives.

**Route 2 carries two thirds of the volume gap, as predicted.** With the edge label fixed in advance at j = 1 (the one
label a single strand pair carries that has nonzero energy), the octahedral Turaev–Viro weight moves a_vol by
+0.58 and a_surf by +1.05 MeV, exactly the predicted amounts. The residual volume falls from −0.88 to −0.30 MeV and
Q_α from 88 % to 48 %. The binding median does not move (2.33 %), the surface residual is still +2.3 MeV, and light
nuclei get worse (2.1 → 4.8 %), because octahedra enter the light complexes too. O1 does not meet the bar.

O2 and O3 show that the answer depends strongly and non-monotonically on the label (n_eff 2.26, 1.71, 2.63). They
were run for sensitivity only and are not selected: O3's closed volume (−0.03) is not evidence for j = 3.

## 6. Where the bulk terms stand

| piece | status on the site-sum geometry |
|---|---|
| Coulomb | site sum + Slater exchange: isobar slope κ_C = 0.000 ± 0.003, no free number |
| volume | 15.34 MeV with the j = 1 octahedral weight; about 0.3 MeV per nucleon still missing |
| surface | about 2.3 MeV × A^(2/3) too little cost; production's cell cap is not admissible at the surface, the admissible min overshoots (+4.3) |
| symmetry | about 1.6 MeV in (N−Z)²/A too soft (κ_S ≈ 0.09); the density change makes it worse |
| Q_α | 88 → 48 % (O1); production 18 % rests on the old compensation |
| Q_β | 25 % on every arm here (production 9.6 %); moves only with the symmetry term |

Assumptions that remain readings: the energy reading −ln Z of a Turaev–Viro weight; the edge label j = 1 (argued, not
proved); the Slater exchange's self-pair overlap with Z(Z−1) (about 10 MeV at Pb).

## 7. Min cap with the octahedral weight (addendum 4)

| arm | a_vol / a_surf | binding | A ≤ 16 | Q_α | Q_β | residual volume, surface, asymmetry |
|---|---|---|---|---|---|---|
| MO1 = B2 + min cap + O1 | 15.10 / 21.46 | 11.3 % | 12.2 % | 113 % | 25.4 % | −0.56, −2.08, +1.56 |

Predictions: a_vol 15.1 and a_surf 21.2 held (15.10, 21.46); residual surface −2 held (−2.08), volume −0.5 held
(−0.56); binding above 10 % held (11.3 %); A ≤ 16 above 15 % failed (12.2 %). With the only placement-allowed cap the
surface now has too much cost, by about as much as production's cap had too little. Between them lies no allowed
cap. So the surface needs a binding contribution that the cell count does not have yet, on top of the allowed cap;
no corpus object for it is named here.

## 8. Kinetic surface term at the site-sum surface (addendum 5, arm K; owner: "try derove")

[`kinetic_surface.py`](kinetic_surface.py), [`kinetic-surface.json`](kinetic-surface.json). ETF (ξ = 1/9) kinetic
energy of the site cluster's own folded density at A = 208, minus (3/5)ε_F·A, divided by A^(2/3).

| spread | ρ₀ | ε_F | a_s,kin TF | Weizsäcker | **a_s,kin ETF** |
|---|---|---|---|---|---|
| Y½, central mean (preregistered) | 0.205 | 43.5 | −51.6 | +1.9 | −49.7 |
| Y4, central mean (preregistered) | 0.347 | 61.7 | −103.0 | +5.9 | −97.2 |
| Y½, site density √2/d³ (post-run) | 0.148 | 35.0 | −21.4 | +1.9 | −19.5 |
| Y4, site density (post-run) | 0.148 | 35.0 | −8.1 | +5.9 | −2.2 |

Windows: [−3.1, −1.1] on MO1, [+1.3, +3.3] on O1.

* **As preregistered, both miss by more than an order of magnitude.** The "central mean" ρ₀ turned out to be
  ill-defined on a lattice: the angle average near the centre is dominated by site peaks (0.205 and 0.347 against
  the lattice's 0.148 fm⁻³). The site density was added after the run for that reason; it is **not** a
  preregistered result.
* With the site density, Y½ (the spread that MO1's Coulomb uses) gives −19.5 MeV. That reproduces the
  2026-12-05 audit (−20.1 at 2.31 fm) and overshoots the needed −2.1 about tenfold. **Negative.**
* Y4 with the site density lands at −2.2, inside the MO1 window. **This is not read as a pass**, for three reasons:
  it is post-run; MO1's Coulomb uses Y½, not Y4; and a 0.34 fm spread makes the density vary faster than 1/k_F
  (about 0.75 fm), where the local (Thomas–Fermi) functional does not hold. The number mostly measures the lattice
  graininess of a spiky profile. It is recorded so it is not rediscovered as a coincidence.

Reading: the kinetic surface term of a diffuse surface is binding, as the Lean sign lemma says, but at the
site-sum surface it is an order of magnitude larger than the gap. It can only enter together with a potential surface
cost that the cell count does not now have. It is not the missing piece by itself.

## 9. Literature read after the runs: Cook, arXiv:1101.4251 (owner upload, 2026-12-14)

N. D. Cook, "The Inherent Geometry of the Nuclear Hamiltonian" (arXiv:1101.4251v1). What it says that bears on this probe:

* The FCC lattice is built from a central tetrahedron (as production's ordering about the tetrahedral hole), with
  n-shells as taxicab shells |x|+|y|+|z| (the layer fold that production replaced by radial shells on 2026-12-04).
* Isospin alternates in layers along z and spin along x (Eqs. 5–6). Production's p_pref uses the same isospin layering
  (`2026-12-06-mixed-cell-counting-heavy-asymmetry.md`). Cook adds "a small attractive magnetic force between nearest
  neighbors in each isospin layer" (antiferromagnetic spin order), citing Canuto–Chitre 1974. This is a like-isospin,
  opposite-spin nearest-neighbour term that the cell count does not carry; it is named here as a candidate only.
* Density 0.17 fm⁻³ (NN spacing about 2.03 fm) against the site-sum spacing 2.12 fm (0.148 fm⁻³) that the charge radii
  select. Comparison only.
* No binding weights, no surface or volume coefficients, and no derivation of the bond energy: the paper states the
  geometry and defers binding to the liquid-drop analogy. So it supplies **no number** for the open volume, surface
  or symmetry pieces.

## 10. Arm AF: opposite-spin attraction within an isospin layer (addendum 6)

The term Cook names (Section 9), derived from corpus structure with no fit. Witness: `af-layer.json`, script `af_layer.py`.

| Reading | Value (MeV per nucleon) | Target on O1 | Verdict |
|---|---|---|---|
| AF-M: magnetic dipole–dipole at d = 2.1207 fm, Dirac moments | +0.00167 | +0.30 | about 180× short |
| AF-M bound: same with measured moments (comparison only) | +0.00957 | +0.30 | about 30× short |
| AF-S: spin reading of the bond letter, w(S=0)/w(S=1) = 0.4357, applied to like bonds at share 0.4973 | −0.798 | +0.30 | wrong sign |

* AF-M is negative as predicted: a magnetic layer term is two orders of magnitude too small to be the volume gap.
* AF-S misses its preregistered window [0.2, 0.4] in sign. **Prereg error:** addendum 6 took production's like-bond ratio
  b_like/b_pair as 0.394; the producer's `w_like_over_pn` is 0.7881. The spin reading (0.4357) is below that, so it would
  weaken like bonds and unbind. It was not scored in the producer.
* Both readings are negative. The open pieces stay as in Section 7: about 0.3 MeV per nucleon of volume, a surface binding
  piece, and a symmetry term about 1.6 MeV stiffer.

## 11. Arm S: the isospin dependence of the cell count (addendum 7)

Witnesses `arm-S1.json`, `arm-S2.json` (the fit and all 198 (A, D, ΔE) points are under `cell_symmetry_fit`).
Implementation note: the Q_β evaluator carries its own copy of the symmetry term. The first run replaced only the
binding copy, so Q_β was unchanged. Both copies are now replaced and the numbers below are from the rerun.

**The derived cell term.** The pooled fit gives c_W = 2.63 MeV and c_S = 3.89 MeV, but the shape is wrong: the
regression rms is 12 MeV. The raw points show why. On every shell ΔE_cell rises **linearly in D**, at 2.4–3.9 MeV
per unit of D, almost independent of A (A = 104: 2.63–2.68; A = 312: 3.11 up to D = 32). Each p → n swap on the
ordered p_pref sublattice breaks a fixed number of pn cells, whatever the size of the nucleus. That is a
Wigner-like cost per swap, not a D²/A symmetry energy.

| Arm | Binding | Q_α | Q_β (1009 / 1013) | κ_S | Three-term residual (vol, surf, asym); rms |
|---|---|---|---|---|---|
| O1 (base) | 2.33 % | 47.8 % | 25.4 / 25.5 % | 0.086 | −0.30, +2.33, +1.56; 1.97 MeV |
| S1 (primary) | 1.01 % | 62.6 % | 26.9 / 27.3 % | 0.152 | −0.61, +3.00, +0.13; 4.18 MeV |
| S2 (diagnostic) | 4.46 % | 39.0 % | 168.6 / 168.2 % | −0.246 | −0.60, +2.87, −10.2; 4.53 MeV |

* **S1 fails** its preregistered test. The asymmetry residual does drop (+1.56 → +0.13) and binding falls to 1.01 %,
  but Q_β gets worse (25.4 → 26.9 %), Q_α gets worse (47.8 → 62.6 %), and the bulk residual rms doubles (1.97 → 4.18
  MeV). The 1.01 % comes from the linear term matching the virial half along the valley of stability (at ²⁰⁸Pb,
  c_W·D ≈ 116 MeV against a_kin·D²/A ≈ 121 MeV). Across an isobar chain the two shapes differ, and the isobar and Q
  scores show that difference.
* The prediction was half right. c_S is a few MeV, as predicted, but the linear c_W, which was not foreseen, makes S1
  stiffer along the valley rather than softer.
* **S2** double counts and breaks Q_β, as expected.
* **Reading.** Read on the ordered sublattice, the cell count's isospin dependence is the wrong shape to be the
  potential half of the symmetry term. A D²/A shape needs the cost per swap to fall as 1/A, which an ordered,
  fixed-site isospin assignment cannot give.

## 12. Arm S3: the same cells with delocalized isospin (addendum 8)

Witness `arm-S3.json`. The mean-field cell count gives the D²/A shape as predicted: c_W = 0.005 MeV (zero to fit noise),
c_S = **5.12 MeV**, regression rms 0.75 MeV. The diagnostic with a surface shape is c_S = 6.25 with −7.15·D²/A^(4/3),
rms 0.37 MeV. The ratio ΔE·A/D² is 5.27–5.29 on A = 312 and 4.73 on A = 104.

| Arm | Binding | Q_α | Q_β (1009 / 1013) | κ_S | Three-term residual (vol, surf, asym); rms |
|---|---|---|---|---|---|
| O1 | 2.33 % | 47.8 % | 25.4 / 25.5 % | 0.086 | −0.30, +2.33, +1.56; 1.97 MeV |
| S3 | 4.47 % | 60.0 % | 109.2 / 108.7 % | 0.434 | −0.31, +2.46, +6.78; 1.90 MeV |

**S3 fails, as predicted**: the cells carry about 5 MeV of potential symmetry, where the virial half supplies about
13 MeV and the residual asks for about 1.6 MeV more than that.

**What arms S1–S3 settle together.** Read either way, the bond letter cannot be the potential half of the symmetry
term.
* Read on the ordered sublattice, its isospin cost has the wrong shape: it is linear in D.
* Read delocalized, it has the right shape but about a third of the size.

So the about 14.7 MeV of potential symmetry the data ask for, on top of the kinetic a_kin·D²/A, has to come from
somewhere outside the pair, face, tetrahedron and hinge cells. Candidates still to try: the isospin dependence of the
octahedral weight (taken as Z-independent here), and the D-dependence of the Fermi momentum in the kinetic surface
term.

## 13. Arm S4: isospin in the octahedral weight (addendum 9, owner card 22:41Z)

Witness `arm-S4.json`. Same-colour octahedra weigh n_same = 2.494 and the rest n_mixed = 2.876 (j = 1, tetrahedron units).

| Arm | c_W | c_S | fit rms | Binding | Q_α | Q_β (1009 / 1013) | κ_S | Asymmetry residual |
|---|---|---|---|---|---|---|---|---|
| S3 (cells, mean field) | 0.005 | 5.115 | 0.75 | 4.47 % | 60.0 % | 109.2 / 108.7 % | 0.434 | +6.78 |
| S4 (S3 + octahedra) | 0.004 | 5.199 | 0.77 | 4.45 % | 59.8 % | 107.8 / 107.2 % | 0.426 | +6.70 |

* The sign is right: asymmetry costs binding. But the octahedral share is **0.084 MeV**, below the predicted 0.3–0.5
  MeV. The heavy shells have fewer complete octahedra with full caps than the "about one per nucleon" estimate
  assumed.
* **S4 fails** as predicted. Isospin in the octahedron does not reach the missing about 9.5 MeV.
* With S1–S4 together, every cell of the complex (pair, face, tetrahedron, hinge, octahedron) has been read with
  isospin. Mean field, they carry c_S ≈ 5.2 MeV of potential symmetry in all. The data ask for about 14.7 MeV on top of
  the kinetic half.

## 14. Arm F1: surface softening of the kinetic symmetry half from split Fermi momenta (addendum 10, owner card 23:08Z)

Witnesses `fermi-split.json` (script `fermi_split.py`) and `arm-F1.json`.

**Derived κ_k.** The fit A/∫ρ^(5/3) = (1 + κ_k u)/F_∞ over the eight heavy shells gives:
* Y½ spread (primary): **κ_k = 1.5975**, relative fit rms 0.75 %.
* Y4 spread (diagnostic): κ_k = 0.470, relative fit rms 2.1 %.

Normalisation check: ∫ρ equals A on every shell (certified to 10⁻⁴⁰ since section 22; 10⁻⁵ on the old grid). Production's κ_ss = 2.03 for both halves.

| Arm | Binding | A ≤ 16 | Q_α | Q_β (1009 / 1013) | κ_S | Three-term residual (vol, surf, asym); rms |
|---|---|---|---|---|---|---|
| O1 | 2.33 % | 4.77 % | 47.8 % | 25.4 / 25.5 % | 0.086 | −0.30, +2.33, +1.56; 1.97 MeV |
| F1 | 2.11 % | 4.77 % | 46.5 % | **17.8 / 18.0 %** | 0.051 | −0.30, +2.28, +0.98; 1.98 MeV |

* **F1 fails its preregistered test.** The asymmetry residual falls from +1.56 to +0.98 but stays above 0.5.
* It **improves every score**: binding 2.33 → 2.11 %, Q_α 47.8 → 46.5 %, Q_β 25.4 → 17.8 % (the best Q_β in this
  probe), κ_S 0.086 → 0.051. The residual rms is unchanged.
* **The predictions missed in their details.**
  * κ_k = 1.60 is above the predicted [0, 1.2].
  * Y4 gives the *smaller* κ_k, not the larger one.
  * The stiffening is about 0.6 MeV in D²/A, not 1.5–3.5. It follows from 13.14·[1/(1+1.60u) − 1/(1+2.03u)] at
    u ≈ 0.17, and matches the observed residual move of 0.58.
* **Reading.** This is the first derived piece of the symmetry term in this probe that improves the scores. It replaces
  a reading (κ_ss for the kinetic half) with a derivation (κ_k from the site-sum density), and it moves Q_β by 7.6
  points. About +1.0 MeV in (N−Z)²/A is still missing. The virial half (κ_ss and the D(D+4) shape) is still the
  reading the owner labelled on 2026-12-11. The local-density caveat of arm K applies.

## 15. Arm F2: surface softening of the virial half (addendum 11, owner card 23:12Z)

`fermi-split.json` now also carries the ∫ρ² fit. The contact isovector reading gives **κ_v = 2.354** (2.35419 certified) on the Y½
profile (relative fit rms 1.3 %) and 0.574 on Y4. F1 was rerun with the extended script and is unchanged.

| Arm | κ (kinetic, virial) | Binding | Q_α | Q_β (1009 / 1013) | κ_S | Three-term residual (vol, surf, asym); rms |
|---|---|---|---|---|---|---|
| O1 | 2.03, 2.03 | 2.33 % | 47.8 % | 25.4 / 25.5 % | 0.086 | −0.30, +2.33, +1.56; 1.97 MeV |
| F1 | 1.60, 2.03 | 2.11 % | 46.5 % | 17.8 / 18.0 % | 0.051 | −0.30, +2.28, +0.98; 1.98 MeV |
| F2 | 1.60, 2.35 | 2.28 % | 47.6 % | 23.1 / 23.2 % | 0.076 | −0.31, +2.34, +1.41; 1.96 MeV |

* The predictions held: κ_v = 2.35 lies in [1.6, 2.4] and above κ_k. Because it is above 2.03, the virial half softens
  and the residual rises again, from 0.98 to 1.41. **F2 fails.**
* **Reading.** The two derived surface factors bracket production's κ_ss: 1.60 for the kinetic half and 2.35 for a
  contact potential half. Production's 2.03 sits between them. With both derived, the scores come back almost to O1.
  So surface softening is not where the missing symmetry stiffness is. It must be in the **bulk** size of the
  potential half, the "potential = kinetic" virial equality. The residual asks for about 1.4 MeV more there (about 11 %
  of a_kin).
* F1 stays the best arm (Q_β 17.8 %). Its κ_k is derived, but it pairs that κ_k with an underived κ_ss on the other
  half.

## 16. Literature on the bulk potential-to-kinetic split (owner card 23:41Z, "Search lit for the bulk ratio")

**Corpus first.**
* `docs/audits/2026-12-06-asymmetry-volume-deficit-is-dos-mass.md`: the lattice band's density-of-states mass is
  m*/m = 1.4–4.2 at the complex's filling. That *lowers* the kinetic symmetry coefficient, the wrong direction for the
  missing stiffness.
* `2026-12-05-library-rereview-for-gap-closure.md`: the held library (Horowitz–Schwenk virial EOS) covers only low
  density.
* The owner ruling of 2026-12-11 labels the virial half a reading.

**Literature (comparison side, nothing enters a proof or the producer).**
* Xu, Li, Chen, Ko, arXiv:1004.4403. The Hugenholtz–Van Hove theorem gives an exact decomposition:
  E_sym(ρ) = ⅓t(k_F) + ⅙(∂U₀/∂k)|_{k_F}·k_F + ½U_sym,1(ρ, k_F).
  * ⅓t(k_F) is the bare kinetic term: production's a_kin, (ħ²/6m)(3π²ρ/2)^(2/3).
  * The second term is the isoscalar momentum dependence, which is the effective-mass correction to that kinetic term.
  * ½U_sym,1 is the isovector (Lane) potential at the Fermi surface.
* R. Chen, Cai, L.-W. Chen, Li, X.-H. Li, Xu, arXiv:1112.2936, Table I: at ρ₀, the kinetic-plus-effective-mass part E₁
  is 17.6–18.8 MeV and ½U_sym,1 is 11.9–14.2 MeV (MDI, Gogny D1, SLy4). These are values from fitted interactions:
  comparison only.

**What this says about the virial half.**
* In HVH terms, production's "potential = kinetic" equality reads ½U_sym,1 = ⅓t(k_F) and drops the effective-mass term.
* The fitted interactions put the potential part near ⅓t(k_F), about 12 MeV. The extra stiffness they carry, about
  6 MeV, comes from the **isoscalar effective mass** (m*/m ≈ 0.7) on the kinetic term, not from the potential.
* In those terms, the missing +1.4 MeV in (N−Z)²/A is either m*/m ≈ 0.90 on the kinetic half, or a Lane potential
  2.8 MeV above 2a_kin.

**Can the corpus supply either?**
* Effective mass: the corpus's only effective mass, the lattice DOS mass, has m*/m > 1, the wrong sign.
* Lane potential: S3 already computed it from the cells (the mean-field cell c_S = 5.1 MeV is ½U_sym,1 of the cell
  potential), and it is too small.

**Conclusion.** The literature supplies the exact structure (HVH) but no interaction-free number. The corpus has no
derivation of an isoscalar m* < m or of a Lane potential near 2a_kin. The virial half stays a reading. The next
derivable object is the isoscalar momentum dependence ∂U₀/∂k of the cell potential: an m* < m that the corpus does not
yet have.

## 17. Arm MK: k-mass from the lattice dispersion (addendum 12, owner card in the project chat ~23:48Z)

Witness `k-mass.json`, script `k_mass.py`. Nearest-neighbour FCC band at filling ¼ per species. The value is now an
exact bound, not a sampled grid average (exactness pass, section 22).

**Bound.** The gradient component is ∂ε/∂k_x = 4t sin k_x (cos k_y + cos k_z). On the minimal-image cell |k_i| ≤ π,
0 ≤ x sin x ≤ x² (x² − x sin x is even, zero at 0, and has derivative x(1 − cos x) + (x − sin x) ≥ 0 on [0, π]), and
cos k_y + cos k_z ≤ 2. So k·∇ε ≤ 8t|k|² at every k. The radial k-mass m_k(k) = ħ²|k|²/(k·∇ε) is therefore at least the
band-bottom mass m_b wherever it is positive, and so is every average of it over the Fermi surface.

| | m_k/m_b | m_b/m | m_k/m | needed |
|---|---|---|---|---|
| N1 (t from the free mass) | ≥ 1 | 1 | **≥ 1** | 0.90 |
| N2 (t = b_pair, a reading) | ≥ 1 | 1.012 | **≥ 1.012** | 0.90 |

The corpus's own number at the same filling is the 2026-12-06 audit's density-of-states mass, 2.437
(`docs/audits/2026-12-06-asymmetry-volume-deficit-is-dos-mass.md`). The earlier sampled estimate (2.47) is withdrawn
as a number; only the bound is claimed here.

* The direction was predicted correctly (m_k ≥ m, both ways of fixing t). The bound does not test the predicted size
  1.2–1.6; the audit's DOS mass 2.437 lies above that window.
* N2 makes a side observation: the corpus pair bond used as a hopping amplitude gives a band-bottom mass within 1.2 % of
  the nucleon mass, ħ²/(4 b_pair d²) = 1.012 m. This is a reading, recorded only.
* **Not scored**: the arm enters the producer only if m_k/m < 1.
* **Conclusion: a k-mass below m cannot be derived from the lattice dispersion.** Any nearest-neighbour band at this
  filling is flatter than its parabola. Using it would multiply the kinetic half by m/m_k ≤ 1, the opposite of what
  is needed. An m* < m needs a momentum dependence of the potential that rises with k (a positive ∂U₀/∂k), and nothing
  in the corpus has one. Choosing a next-neighbour hopping to make one would be a fit.

## 18. Arms L1, L2: the Lane potential from two-body contact exchange (addendum 13, owner card 23:50Z)

Witnesses `arm-L1.json`, `arm-L2.json`. The coefficient in the producer reproduces the preregistered arithmetic:
L1 gives c_pot = 12.999 MeV and L2 gives 23.217 MeV, against production's a_kin = 13.143.

| Arm | c_pot (virial half) | Binding | Q_α | Q_β (1009 / 1013) | κ_S | Three-term residual (vol, surf, asym); rms |
|---|---|---|---|---|---|---|
| O1 | 13.143 (a_kin, reading) | 2.33 % | 47.8 % | 25.4 / 25.5 % | 0.086 | −0.30, +2.33, +1.56; 1.97 MeV |
| L1 (Wigner, x₀ = 0) | 12.999 | 2.38 % | 48.1 % | 26.7 / 26.8 % | 0.092 | −0.30, +2.33, +1.68; 1.97 MeV |
| L2 (spin letter, x₀ = 0.393) | 23.217 | 1.65 % | 30.9 % | 113.4 / 113.1 % | −0.222 | −0.30, +2.22, −6.37; 2.10 MeV |

* **Both fail, as predicted.** L1 sits 0.14 MeV below the virial reading (residual +1.68). L2 overshoots (residual
  −6.37, Q_β 113 %).
* L1 is a structural result. The pure-Wigner exchange Lane potential, read from the model's own potential energy
  (a_vol + (3/5)ε_F), lands within 1.1 % of production's "potential = kinetic" reading: 13.00 against 13.14. **The
  virial reading has a derivation:** it is the Hartree–Fock exchange of a central contact force, to 1 %. That turns
  "Reading (virial)" into "derived under the Wigner-force reading". The shape D(D+4) is still a separate reading.
* L2, with the spin–isospin mixture that the bond letter's spin reading implies, is far too stiff for Q_β. The improved
  binding (1.65 %) and Q_α (30.9 %) come with Q_β at 113 %, so they are not an improvement.
* The residual asks for x₀ ≈ 0.06 (stated as a bracket only, not chosen). The two corpus readings, x₀ = 0 and 0.39, lie
  on either side of it, and neither is it.

## 19. Summary (owner card 23:54Z, "Pause and write up")

**Goal.** Re-derive production arm_4's volume, surface and symmetry terms from corpus structure, consistent with the
FCC site-sum Coulomb, with no fitting. Every arm was preregistered before it ran (addenda 1–13). Nothing is adopted in
the producer.

**Derived and helpful (on the site-sum base).**
* Coulomb exchange (B2): the one clean gain of the first round. It takes κ_C to +0.001.
* The octahedral Turaev–Viro weight at j = 1 (O1) closes about two thirds of the volume gap: binding 2.33 %,
  Q_α 47.8 %, Q_β 25.4 %. This is the base for every later arm.
* The kinetic symmetry half's surface factor κ_k = 1.60 from split Fermi momenta (F1) gives binding 2.11 %,
  Q_β 17.8 % (best), and an asymmetry residual of +0.98. It fails its preregistered pass, and §15 and the reply of
  23:53Z give why it is not offered for adoption.
* The virial half's bulk coefficient as Wigner contact-force exchange, (a_vol + (3/5)ε_F)/3 = 13.00 MeV against the
  reading's 13.14 (L1). This derives the "potential = kinetic" equality to 1 %. Its shape D(D+4) is still a reading.

**Negative (each would change production the wrong way, or not enough).**
* Junction trace JL/JM: fails in sign.
* Min cell cap M/MO1: overshoots the surface.
* Kinetic surface term K: about 10× too large.
* Cook's spin-layer term AF: magnetic about 180× short; the spin reading has the wrong sign.
* Isospin of the cells: ordered gives linear in D (S1); mean field gives 5.1 MeV (S3); octahedra add 0.08 (S4).
* Virial-half surface factor κ_v = 2.35 (F2).
* Lattice k-mass ≥ m, proved (MK).
* Spin-letter exchange mixture x₀ = 0.39 (L2, too stiff).

**Literature (§§9, 16).** Cook (arXiv:1101.4251) gives geometry but no weights. Hugenholtz–Van Hove (arXiv:1004.4403)
splits the symmetry energy into bare kinetic, an effective-mass term and ½U_sym,1. Fitted interactions put the extra
stiffness in m*/m ≈ 0.7 (arXiv:1112.2936). Comparison only.

**Still open.**
* About 0.3 MeV per nucleon of volume (O1).
* About 2.3 MeV × A^(2/3) of surface cost.
* About +1.0 to +1.6 MeV in (N−Z)²/A of symmetry stiffness. The residual brackets it at x₀ ≈ 0.06 or m*/m ≈ 0.90.
  Neither has a corpus derivation, and choosing either would be a fit.

The well-depth and α-step threads have the per-nucleus witnesses (`B_model_MeV_by_Z_N` in each `arm-*.json`).

## 20. Literature on the exchange mixture x₀ (owner, 23:58Z: "keep searching")

* **Kaplan and Savage, "The Spin-Flavor Dependence of Nuclear Forces from Large-N QCD" (arXiv:hep-ph/9509371).**
  * In large-N_c QCD the NN potential is SU(4) (Wigner) spin–flavour symmetric up to corrections of order 1/N_c².
  * The two-flavour contact Lagrangian has C_T = 0 at leading order, leaving only the SU(4)-symmetric C_S(N†N)².
  * Their fit to scattering data gives C_T/C_S ≈ 5 %, "consistent with … a 1/N² effect with N = 3". This is a fitted
    value and is for comparison only.
* **Mehen, Stewart and Wise, "Wigner symmetry in the limit of large scattering lengths" (arXiv:hep-ph/9902370).**
  * When both S-wave scattering lengths are large, the leading contact couplings in the two channels become equal
    (C₀(¹S₀)/C₀(³S₁) → 1).
  * The breaking scales with 1/a(¹S₀) − 1/a(³S₁).

**Reading for this probe.**
* SU(4) symmetry of the contact force is the statement that x₀ = 0 (equal ¹S₀ and ³S₁ strengths), which is arm L1. So
  the literature *derives* L1's mixture at leading order in 1/N_c, independently of the corpus.
* The corpus spin reading of the bond letter (x₀ = 0.39, arm L2) breaks SU(4) by about 40 %, far beyond 1/N_c² ≈ 11 %.
  That is a second reason, independent of the Q_β failure, to set L2 aside.
* The x₀ that the residual brackets (about 0.06) is the size of a 1/N_c² correction. In the t₀, x₀ form,
  (1 − x₀)/(1 + x₀) = (C_S − 3C_T)/(C_S + C_T). With the fitted C_T/C_S = 0.05 this gives x₀ ≈ 0.10, the same order.
  That number comes from fitted data, so it is comparison only. It enters nothing.
* **What would close it, without fitting:** a corpus derivation of the SU(4)-breaking contact C_T/C_S, meaning the
  spin–isospin splitting of the s-wave bond at order 1/N_c². The corpus has none (its spin reading of the letter is the
  only spin-resolved bond, and it is too large). The new open item is therefore a corpus account of the size of the
  SU(4) breaking. The Lane potential itself is settled at leading order.

## 21. Corpus search for an SU(4)-breaking size (owner card 00:40Z, "Look for SU(4) breaking in corpus")

No scoring arm. This is a corpus read, so there is no preregistration. Files read:
* `2026-12-03-spin-reading-14c.md`
* `2026-12-05-nucleon-su4-two-coupling.md`, `-scale-g.md`, `-shared-factor.md`
* `2026-12-06-bridge-contact-singlet-reduction.md`
* `2026-12-04-g5-isospin-stabilizer.md`
* `2026-12-12-su4-casimir-replaces-isospin-cusp-beta.md`

**What the corpus has.**
* **One spin-resolved s-wave bond: the bare letter V(2)³ under the spin reading.**
  * w(S=1)/w(S=0) = 2.30. This is the same object as `NucleonSU4TwoCoupling`'s w10/w01 = 2.30 and
    μ/κ = −(w10−w01)/w̄ = −0.786.
  * Read as a contact-force mixture it gives x₀ = 0.393, which is arm L2: far beyond 1/N_c² and too stiff for Q_β.
  * Its sign is the physical one (³S₁ stronger, so x₀ > 0, which is also the sign the residual asks for). The sign
    rests on the spin reading, which is still open (#11199).
* **The absolute splitting is of order h³.** The 14C audit finds the T-gap about 220× short, and the scale-g audit
  finds it 122× short. The ratio 2.30 is not small, but the splitting is.
* **The one normalisation that would make x₀ small is already declined in the corpus.** That normalisation divides the
  O(h³) letter splitting by the O(h⁰) production bond (the deuteron log trace). `2026-12-05-nucleon-su4-scale-g.md`
  calls it "a hybrid of two words" and says "choosing it would be selection against the target". It is not computed
  here, for the same reason.
* SU(4) as a symmetry is used in the corpus (singlet quartets, 3/8 bridge factor; Casimir T(T+1) replacing the isospin
  cusp). Each of those uses assumes the symmetric limit. None derives a breaking size.

**Verdict.** The corpus has no derived size of SU(4) breaking in the s-wave contact. The sign it suggests is right
(x₀ > 0). The only size it gives (x₀ = 0.39 from the bare letter) is about 7× the bracket (about 0.06). The small-x₀
normalisation was declined earlier as selection.

**Status of the symmetry gap.** About +1 MeV in (N−Z)²/A is open. It needs one new derived object: either the
SU(4)-breaking ratio of the s-wave bond at its own order, or an isoscalar m* < m. The work plan should carry it as a
bean ("derive the s-wave ¹S₀/³S₁ splitting at O(h⁰)").

## 22. Exactness pass (owner, 2026-12-15: "Send back to make exact"; preregistration addendum 14)

The probe's own compute is now exact or certified; `scripts/nonexact-compute-audit.py --check` lists none of its
files. What changed:

* `bulk_arms.py`: no numpy, no float64. All regression diagnostics solve the exact normal equations in mpmath. Every
  diagnostic (two-, three- and four-term rows, isobar κ_C and κ_S, residual shapes) agrees with the float64 run to
  better than 10⁻³ relative on all 21 arms. The only moves above that are F2's, from its new κ_v.
* `fermi_split.py`, `kinetic_surface.py`: certified arb integrals over all r (`certified_profile.py`). ∫ρ now equals A
  to 10⁻⁴⁰ on every shell. κ_k = 1.5974900, κ_v = 2.3541865 (Y½); 0.4695698, 0.5741380 (Y4). The arm K table in
  section 8 is unchanged at its printed digits. The Y4 site row moves from −2.23 to −2.16, which still rounds to −2.2.
  The 10–90 % thicknesses are enclosures: 2.119 fm (Y½, site), 3.043 fm (Y4, site).
* `k_mass.py`: an exact bound replaces the grid (section 17).
* `af_layer.py`: unchanged values.

**Rerun of every arm.** Binding and Q_α are unchanged at the printed digits in every arm. The Q_β medians moved by up to
0.4 points. That move comes from main merged since the last run, not from this pass: the old script on the current
main gives the same Q_β to all digits. Current values:

| Arm | Binding | Q_α | Q_β before (1009 / 1013) | Q_β now (1009 / 1013) |
|---|---|---|---|---|
| C0 | 0.56 % | 18.4 % | 9.6 / 9.6 % | 9.6 / 9.6 % |
| B0 | 4.41 % | 87.6 % | 34.2 / 34.6 % | 34.1 / 34.3 % |
| B1 | 3.56 % | 92.8 % | 70.7 / 70.3 % | 70.7 / 70.3 % |
| B2 | 2.33 % | 87.7 % | 25.3 / 25.4 % | 25.3 / 25.4 % |
| B12 | 1.71 % | 92.8 % | 58.3 / 58.3 % | 58.4 / 58.3 % |
| M0 | 17.48 % | 149.0 % | 34.9 / 35.1 % | 34.8 / 35.0 % |
| M2 | 15.26 % | 149.1 % | 25.4 / 25.5 % | 25.4 / 25.5 % |
| JL | 52.42 % | 493.5 % | 25.4 / 25.5 % | 25.5 / 25.5 % |
| JM | 8.21 % | 136.3 % | 25.3 / 25.4 % | 25.3 / 25.4 % |
| O1 | 2.33 % | 47.8 % | 25.4 / 25.5 % | 25.4 / 25.5 % |
| O2 | 1.32 % | 77.4 % | 25.4 / 25.5 % | 25.4 / 25.5 % |
| O3 | 4.52 % | 29.5 % | 25.4 / 25.5 % | 25.4 / 25.5 % |
| MO1 | 11.27 % | 112.6 % | 25.4 / 25.5 % | 25.4 / 25.5 % |
| S1 | 1.01 % | 62.6 % | 26.9 / 27.3 % | 26.9 / 26.9 % |
| S2 | 4.46 % | 39.0 % | 168.6 / 168.2 % | 169.3 / 168.2 % |
| S3 | 4.47 % | 60.0 % | 109.2 / 108.7 % | 109.1 / 108.7 % |
| S4 | 4.45 % | 59.8 % | 107.8 / 107.2 % | 107.5 / 107.2 % |
| F1 | 2.11 % | 46.5 % | 17.8 / 18.0 % | **17.9 / 18.0 %** |
| F2 | 2.28 % | 47.6 % | 23.1 / 23.2 % | 23.1 / 23.1 % |
| L1 | 2.38 % | 48.1 % | 26.7 / 26.8 % | 26.6 / 26.8 % |
| L2 | 1.65 % | 30.9 % | 113.4 / 113.1 % | 113.4 / 113.1 % |

No verdict changes. F1 is still the best Q_β and still fails its preregistered asymmetry test. The production
producer the arms call is outside this probe and keeps its own entries in the audit baseline.

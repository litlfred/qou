# Results: derived volume and surface coefficients of arm_4's cell count

Preregistration: `PREREGISTRATION.md` (01272f37d, pushed before any number). Scripts: `derive.py` (→ `derive.json`)
and `score.py ARM` (→ `score-ARM.json`). mpmath at the producer's working precision. AME2020 appears only in the
scores.

## 1. The derived numbers

* **a_vol∞ = 15.37877 MeV** (production weights) and 16.03652 MeV (O1 octahedral weight). This is the per-site cell
  energy of the infinite ordered lattice, read at the central sites of clusters with A = 1000 and A = 2000.
  * All central sites agree to 10⁻⁹⁵ and the two clusters agree exactly. **P1 held.**
  * Check: the direct cell sum on the eight shells, refitted with production's two-term regression, reproduces
    production's a_vol = 14.76005 and a_surf = 15.92659. Every shell has exactly A/2 p_pref sites, so the direct sum
    is production's state at Z = A/2.
* **The regression under-reads the bulk by 0.619 MeV** (14.760 against 15.379). **P2 held** (within 1 MeV). The
  regression gives back the difference through a_surf: 15.93 against the 19.62 that V1 reads with a_vol fixed.
* The surface energy S(A) = a_vol∞A − E(A) on the shells is **not** a clean A^(2/3) law.
  * V1 (one coefficient): a_surf = 19.616, with shell-to-shell scatter up to 9.0 %.
  * V2: a_surf = 21.63 ± 1.93 and a_curv = −12.06 ± 11.45. The curvature term is not significant, and the fit rms is
    24 MeV.
  * **P3 failed on both clauses.** The faceted FCC shells carry shell-level surface fluctuations of about 10 %, larger
    than any curvature term the eight shells can resolve.

## 2. Scores in the producer (base: production arm_4 as is)

| Arm | a_vol | a_surf | a_curv | Binding | Q_α | Q_β 1009 | Signed median dB: A 57–150 / A ≥ 151 | Three-term residual (vol, surf, asym); rms |
|---|---|---|---|---|---|---|---|---|
| P (production) | 14.760 | 15.927 | 0 | 0.56 % | 18.4 % | 9.59 % | +1.9 / **+22.8** | +0.57, −2.56, −0.55; 2.98 |
| V1 | 15.379 | 19.616 | 0 | 1.67 % | 32.2 % | 9.59 % | −14.9 / +19.2 | +1.18, −6.18, −0.55; 2.95 |
| V2 | 15.379 | 21.627 | −12.06 | 0.68 % | 22.5 % | 9.59 % | −2.1 / +21.7 | +0.73, −3.51, −0.46; 3.64 |

Q_β does not change, as expected: volume, surface and curvature cancel at fixed A.

The secondary O1 column (w_oct = n_eff(1)·w_tet on production's ball Coulomb) overbinds by about 95–100 MeV for A ≥ 151
in every variant. O1 was built for the site-sum Coulomb base (PR #14430) and does not transfer to this base. Witnesses
are `score-O1*.json`.

* **Neither V1 nor V2 passes.** The heavy band moves by 3.6 MeV (V1) and 1.1 MeV (V2) toward zero, not by half. The
  middle band overshoots (V1 −14.9), and Q_α worsens. **P4 held:** the heavy overbinding of about 22 MeV is **not** a
  regression artefact of a_vol and a_surf.

## 3. What this settles

* **a_vol is derivable exactly from the cell count:** 15.379 MeV, with no regression. That is a result in its own right
  (scope b, a property of the model). Production's regression value is 0.62 MeV low.
* **a_surf is not well defined on eight faceted shells.** The surface energy fluctuates by about 10 % from shell to
  shell. A derived a_surf needs a smooth-surface object, such as facet energies and a Wulff shape, or the exposed-area
  law of `2026-12-05-weyl-surface-size-from-complex.md`, not a fit over shells.
* With production's other terms, which were tuned around the regression pair, swapping in the derived pair makes
  binding and Q_α worse. The 22 MeV heavy excess has to come from another term: Coulomb (PR #14430: the site-sum
  Coulomb and exchange change the heavy band most), shell or deformation.
* **Cusp (qou-ymc9).** PR #14430 arms S1 and S3 are the test on this footing. The ordered p_pref placement gives a
  cell cost linear in |N−Z| (c_W ≈ 2.63 MeV per unit, about 5.3 MeV per conversion pair, the size of the
  audit's +3 to +6). The delocalized reading removes it (c_W = 0.005). The cusp is a placement property, not a
  physical Wigner term. arm_4's bulk does not carry it, because it evaluates the cells only at Z = A/2.

## 4. Next derivable step (plan)

A facet-resolved surface energy: (111), (100) and (110) broken-cell energies per unit area from the same cell weights,
with a Wulff or exposed-area shape. That would give a_surf without any regression. It needs its own preregistration
and is not started.

## 5. D1: what grows in the heavy excess (addendum 1)

Per-term medians for bulk nuclei, MeV (from `score-P.json` and `score-V1.json`, key `D1`):

| Band | Volume | Surface | Symmetry | Coulomb | Deformation | Shell | dB (P) | dB (V1) |
|---|---|---|---|---|---|---|---|---|
| 57–150 | 1579 | −359 | −47 | −261 | +1.4 | 0 | +1.9 | −14.9 |
| 151–208 | 2613 | −502 | −98 | −594 | +1.0 | 0 | +16.2 | +9.9 |
| > 208 | 3365 | −594 | −202 | −808 | +0.5 | −3.2 | +30.1 | +33.8 |

Pairing, octupole and Pauli blocking have medians near 0 in every band.

Single-term scale diagnostic: dB ≈ (1 − s)·T. This is diagnostic only. No scale is used anywhere.

| Term (base P) | s that removes most growth | band-median rms 19.75 → |
|---|---|---|
| **Coulomb** | **1.030** | **5.11** |
| **Symmetry** | **1.119** | 5.28 |
| Volume | 0.994 | 6.90 |
| Surface | 1.031 | 8.57 |
| Shell, deformation, octupole, pairing, Pauli | (unphysical scales) | ≥ 15.5 |

On V1 the same two terms lead: symmetry 1.087 (22.1 → 15.0) and Coulomb 1.021 (→ 15.2). With all terms fitted jointly
(diagnostic), both bases give the same pair: **Coulomb ≈ 1.14 and symmetry ≈ 1.11.** The other scales are unphysical
(Pauli 3.0, deformation −2), which marks them as noise carriers.

* **The prediction held.** No single term removes the growth. The best single term is Coulomb, at a scale within 3 %
  of 1. The excess is a smooth Coulomb-plus-symmetry mismatch, not one broken term. Shell, deformation and pairing do
  not carry it.
* **Cross-check with PR #14430.** The symmetry term wants to be about 11 % stiffer here. That is the same 11 % (about
  1.4 MeV of 13.1) that the site-sum work found missing in the bulk potential half (sections 15–21 there: x₀ ≈ 0.06 or
  m*/m ≈ 0.90). Two independent bases ask for the same symmetry stiffening.
* So the heavy excess has two named sources: Coulomb too weak by 3–14 % (the site-sum Coulomb of PR #14430 is the
  derived candidate) and symmetry too soft by about 11 % (open; needs an O(h⁰) SU(4)-breaking derivation). The volume
  and surface coefficients are not the main carriers.

## 6. Arm W: a_surf from facet energies and the Wulff shape (addendum 2)

Witness `wulff.json`, script `wulff.py`.

The facet energies of the ordered cell count are computed on slabs with T = 8 and L = 7. The central columns with
c = 2 and c = 3 agree to 12 figures, and the mid-plane density equals a_vol∞ to 2.7·10⁻¹¹.

| | σ(100) | σ(110) | σ(111) | Wulff shape | Energy share {111} / {100} | **a_surf^W** |
|---|---|---|---|---|---|---|
| production weights | 2.5785 | 2.7132 | 2.0691 | truncated octahedron (24 vertices; {110} absent) | 0.818 / 0.182 | **18.360 MeV** |
| O1 | 2.8844 | 2.8850 | 2.2002 | truncated octahedron | 0.860 / 0.140 | 19.683 MeV |

σ is in MeV per u², with u = d/√2. The identity Σσ_f A_f = 3V_W checks to 1.0.

* **The predictions held:**
  * σ(111) < σ(100) < σ(110);
  * a_surf^W lies in [15, 20];
  * it is below V1's 19.62. The shell fit carries about 7 % of edge, corner and non-Wulff shape energy.
* **The surface coefficient is now derived without any regression.** With a_vol∞ = 15.379 and a_surf^W = 18.360,
  neither bulk coefficient of the cell count is fitted. The ratio a_s/a_v is 1.194.

| Arm | a_vol | a_surf | Binding | Q_α | Signed median dB: A 57–150 / A ≥ 151 | Three-term residual |
|---|---|---|---|---|---|---|
| P | 14.760 (fit) | 15.927 (fit) | 0.56 % | 18.4 % | +1.9 / +22.8 | +0.57, −2.56, −0.55 |
| W | 15.379 (derived) | 18.360 (derived) | 2.32 % | 43.6 % | +12.9 / +60.8 | +1.18, −4.95, −0.55 |

* **W fails, as predicted**: the heavy band binds more (+60.8). With production's other terms unchanged, the derived
  bulk pair overbinds by about 1.2 MeV per nucleon (volume residual +1.18). D1 says the A-growth is carried by Coulomb
  and symmetry.
* **What this means.** Production's fitted pair (14.76, 15.93) absorbed about 0.6 MeV per nucleon of volume and about
  2.4·A^(2/3) of surface on behalf of the other terms. Read with the derived bulk, the missing pieces show at their real
  size: the symmetry and Coulomb shortfalls of D1, plus about 1.2 MeV per nucleon of volume.

## 7. A saturating volume repulsion: literature and corpus (step 3)

* **Corpus.** `2026-12-04-quantum-pressure-stability.md` found that no production row contains a kinetic or
  quantum-pressure term. The only bulk repulsive object in the corpus is the Fermi-gas kinetic energy (3/5)ε_F = 3·(3/5)
  a_kin ≈ 23.7 MeV per nucleon, about 20× the 1.2 MeV that W leaves. Adding it to the cell count would treat the cell
  weights as pure potential energies, which nothing in the corpus states. The cell count is read as net binding.
  No density-dependent (three-body or saturating) cell weight exists in the corpus.
* **Literature.** Saturation in nuclear matter comes from three-nucleon repulsion and the density dependence of
  effective interactions (the reason for Skyrme's t₃ρ^α term). That is a fitted functional form, so it has no value
  this probe could import.
* **Verdict: no derivable volume repulsion.** The open volume piece (about 1.2 MeV per nucleon with the derived bulk)
  needs a new corpus object: a cell weight that depends on local density (coordination), or a derived split of the cell
  weights into kinetic and potential parts. It is recorded as open.

## 8. Exact arithmetic (addendum 3)

All seven score arms were rerun with `score.py` in exact mpmath arithmetic. Every number in sections 1–6 agrees with
the float64 run to better than 10⁻³ relative, so no table here moves. `wulff.json` is identical.
`scripts/nonexact-compute-audit.py --check` lists none of this probe's files.

## 9. Arms WX, WXF: derived Coulomb and symmetry on the derived coefficients (addendum 4)

Witnesses `score-WX.json`, `score-WXF.json`. Base: production arm_4, with a_vol and a_surf from arm W (both derived).

| Arm | Coulomb | Symmetry | Binding | Q_α | Q_β 1009 | Signed median dB: 57–150 / 151–208 / > 208 | Three-term residual; rms |
|---|---|---|---|---|---|---|---|
| P (production) | ball | production | 0.56 % | 18.4 % | 9.6 % | +1.9 / +16.2 / +30.1 | +0.57, −2.56, −0.55; 2.98 |
| W | ball | production | 2.32 % | 43.6 % | 9.6 % | +12.9 / +49.4 / +80.7 | +1.18, −4.95, −0.55; 2.95 |
| **WX** | site sum + exchange | production | **0.51 %** | 59.0 % | 25.3 % | **−2.4 / −9.7 / −11.0** | −0.27, +0.97, +1.56; 1.95 |
| WXF | site sum + exchange | F1 (κ_k) | 0.70 % | 57.4 % | 17.8 % | −4.1 / −12.3 / −15.9 | −0.26, +0.92, +0.98; 1.97 |

* **WX passes** its preregistered test: every band is within ±15 MeV, and the binding median falls below W's.
  It also passes the stricter mark: 0.51 % is below production's fitted 0.56 %. The additive estimate
  (−2.6 / −10.0 / −9.8) held to 1.2 MeV.
* **WXF fails narrowly.** The A > 208 band sits at −15.9 MeV, beyond the ±15 window. F1 halves the asymmetry residual
  (1.56 → 0.98) and lowers Q_β from 25.3 to 17.8 %, but it costs binding (0.51 → 0.70 %).
* **The cost is in the Q-values.** Q_α rises from 18.4 to 59 % and Q_β from 9.6 to 25 %. Both moves come with the
  site-sum Coulomb, which had the same effect in `bulk_terms_site_geometry` (B2: Q_α 87.7 %, Q_β 25.3 %). The isospin-averaged
  site sum gets the total E_C right (κ_C ≈ 0), but not its derivative in Z at fixed A, which is what a Q-value
  measures.
* **Reading.** With all four bulk pieces derived (volume, surface, Coulomb, symmetry kinetic half), the binding of 2548
  nuclei matches production's fitted bulk at 0.51 %. The derived a_vol and a_surf are right, and the fitted pair was
  absorbing the ball Coulomb's error. The open piece is the Z-dependence of the site-sum Coulomb, which sets the
  Q-values.

## 10. D2: the β valley and the isobar steps (addendum 5)

Witnesses: the `D2` blocks of `score-{P,W,WX,WXF}.json`. A ≥ 57, AME non-estimated nuclides only.

**Valley shift ΔZ₀ = Z₀(model) − Z₀(AME)**, median (mean):

| Arm | 57–150 | 151–208 | > 208 |
|---|---|---|---|
| P | 0 (+0.17) | 0 (+0.41) | 0 (0.00) |
| W | 0 (+0.14) | 0 (+0.41) | 0 (+0.02) |
| WX | 0 (−0.49) | **−1 (−1.17)** | **−2 (−1.53)** |
| WXF | 0 (−0.16) | −1 (−0.86) | −2 (−1.27) |

**Isobar step residual r**, median MeV, with the model step's Coulomb and symmetry parts:

| Arm | r: 57–150 / 151–208 / > 208 | Coulomb part | Symmetry part |
|---|---|---|---|
| P | +0.24 / +0.68 / +0.15 | −11.45 / −15.91 / −17.74 | +11.50 / +13.03 / +16.77 |
| WX | −0.80 / −1.22 / −2.11 | −12.43 / −17.79 / −20.01 | +11.50 / +13.03 / +16.77 |
| WXF | −0.42 / −0.81 / −1.67 | −12.43 / −17.79 / −20.01 | +11.88 / +13.40 / +17.22 |

| Prediction | Outcome |
|---|---|
| P: \|median ΔZ₀\| ≤ 0.5 in every band | **held**: 0 in every band |
| WX: heavy median ΔZ₀ in [−3.5, −1.5] | **split**: > 208 holds (−2); 151–208 misses (−1, mean −1.17) |
| The WX − P step change is ≥ 80 % Coulomb | **held**: 95 %, 99 %, 100 % by band |

**What this says.**
* The derived a_vol and a_surf (W) leave the valley and the steps unchanged. All of the Q_β loss comes from the
  stronger site-sum Coulomb, which steepens each isobar step by 1–2.3 MeV and moves the heavy valley down by 1–2 protons.
* Production's valley is right only because two errors cancel. In the isobar refit of `bulk_terms_site_geometry`, the
  ball Coulomb is 13.5 % too weak along isobars (κ_C = +0.135), and the site sum fixes that (κ_C = −0.02). The symmetry
  term is about 10 % too weak in both (κ_S ≈ 0.10–0.11, and D1 asks for ×1.12).
* F1 stiffens the symmetry step the right way, but supplies only 20–37 % of what the site-sum Coulomb needs.
* **Next derivation:** the remaining symmetry stiffness, about +11 % on the step, for example the virial half that is
  still a reading. Proton placement is not the lever.

## 11. Literature and corpus on the symmetry coefficient (owner card 18:26Z, "Literature first on a_sym")

**Literature.**
* Jiang et al., [arXiv:1403.6560](https://arxiv.org/abs/1403.6560): a_sym extracted from isobaric mass differences
  depends strongly on the Coulomb form. With the exchange and diffuseness corrections it rises by about 2 MeV in heavy
  nuclei. They fit a_sym(A) = S₀/(1 + κA^(−1/3)) with S₀ = 32.8 MeV and κ = 2.82. This is the correlation D2 finds: a
  sharper Coulomb needs a stiffer symmetry term.
* Comparison only, never fed back: that fitted form gives 22.2 MeV at A = 208. Production's
  2a_kin/(1 + κ_ss u) gives 19.6 MeV, a ratio of 1.13. That matches D1 (×1.12) and D2 (about 11 % on the step).
* The usual split is a kinetic part ε_F/3 ≈ 12–13 MeV plus a potential (isovector) part ≈ 19–20 MeV. Production's
  kinetic half (a_kin = 13.14) matches the first. Its virial half (also a_kin, a reading) is about 6–7 MeV short of the
  second.
* Skyrme DFT surface and volume coefficients ([arXiv:1003.4864](https://arxiv.org/abs/1003.4864)): S_V = 20–31 MeV
  depending on the force, so there is no interaction-free number.

**Corpus.**
* `docs/audits/2026-12-01-symmetry-energy-derivation-routes.md`, a recorded negative (owner 2026-12-01): the
  symmetry energy is not derivable inside the adopted M(W). It names two open fronts: a whole-nucleus isospin state,
  and functionals beyond M(W).
* Sections 16, 18 and 20 of `bulk_terms_site_geometry` cover the contact exchange (Lane potential). With x₀ = 0 it
  reproduces the virial half, 13.0 against 13.14, and supplies no more than that. The cell-count arms S1–S4 overshoot.
* `docs/audits/2026-12-04-g5-exchange-sign-tensor.md` (Lean `ExchangeSignFromTensor`): the one-pion tensor force
  acts only on S = 1, and its second-order coupling only lowers. In the literature this tensor channel carries a large
  part of the isovector potential. The corpus has its sign structure, but no magnitude.

**Conclusion.** The missing 11 % is the potential (isovector) part of the symmetry energy, which production carries as
the virial-half reading. No corpus object supplies it, and the literature value is fitted. The candidate derivation is
the second-order one-pion tensor term on the sites at range λ̄_π. Its sign is already proved in the corpus; the
coupling strength is the open input.

## 12. Arm T: the one-pion tensor term on the ordered sites (addendum 6)

Script `tensor.py`, witness `tensor.json`. These are certified arb lattice sums over |v| < 40 lattice units, with a
proved tail bound of 3.3·10⁻¹⁴.

| Quantity | Value |
|---|---|
| Strength c (reading: 3c·Y(3/2) = b_pair) | 5.105 MeV |
| S_same (in-layer and same-parity layers) | 1.78715, of which central −0.36374 and tensor +2.15089 |
| S_cross (opposite-parity layers) | 0, exactly: the (x, y) swap flips (−1)^x, so the sum cancels |
| **a_T, reading D (dilution)** | **+9.12 MeV** per δ² |
| Linear coefficient, reading D | +9.12 MeV per δ |
| a_T^U, reading U (uniform, diagnostic) | +4.56 MeV per δ² |

| Prediction | Outcome |
|---|---|
| P1: a_T > 0 (stiffens) | **held** |
| P2: a_T in [0.7, 6.6] MeV | **failed**: 9.12, about 4 times the +2.2 target |
| P3: the tensor part dominates S_same | **held**: +2.15 against −0.36 |

**Arm T fails its preregistered test**, so WXT is not scored. Reading D also exposes two further problems:
* In the ordered state the term is not purely isovector. At N = Z it adds (c/2)·S_same = +4.56 MeV per nucleon of
  repulsion between like-isospin pairs in a layer, which would undo the a_vol derivation.
* Because S_cross = 0, the linear term equals the quadratic one, giving +9.12|δ| per nucleon. With the layered isospin
  order, the tensor term favours diluting the layers, so the ordered N = Z state is not its minimum.

**Diagnostic, not scored.** The uniform reading has no isoscalar part and no linear term. Its 4.56 MeV is 1.6–2.1
times the target (2.2–2.9). The weak link is the strength reading. For comparison only, and never used: the
measured OPE prefactor (f²/4π)(m_π/3) ≈ 3.5 MeV would give a_T^U ≈ 3.1 MeV. The corpus has no f_π and only a g_A in
tension, so the strength is the open input.

## 13. Arms WXL, WXFL: every bulk piece derived (addendum 7)

Witnesses `score-WXL.json`, `score-WXFL.json`. The virial half is the Wigner-force Hartree–Fock exchange (§18 of
`bulk_terms_site_geometry`) evaluated at the derived a_vol∞: c_pot = 13.012 MeV.

| Arm | Volume, surface | Coulomb | Kinetic half | Virial half | Binding | Q_α | Q_β 1009 | Signed dB: 57–150 / 151–208 / > 208 | Asym. residual |
|---|---|---|---|---|---|---|---|---|---|
| P | fit | ball | κ_ss | reading | 0.56 % | 18.4 % | 9.6 % | +1.9 / +16.2 / +30.1 | −0.55 |
| WX | derived | site sum | κ_ss | reading | 0.51 % | 59.0 % | 25.3 % | −2.4 / −9.7 / −11.0 | +1.56 |
| **WXL** | derived | site sum | κ_ss | **derived (Wigner)** | **0.49 %** | 59.2 % | 26.3 % | **−2.1 / −9.2 / −10.0** | +1.66 |
| WXFL | derived | site sum | **κ_k (derived)** | derived (Wigner) | 0.66 % | 57.6 % | 19.2 % | −3.8 / −11.9 / −14.97 | +1.08 |

D2 for WXL is median ΔZ₀ 0 / −1 / −2 (means −0.49 / −1.19 / −1.55). Its step residual moves by under 0.1 MeV from
WX's.

| Prediction | Outcome |
|---|---|
| c_pot = 13.01 MeV | **held**: 13.012 |
| D2 heavy ΔZ₀ in [−2.5, −1]; step moves by under 0.3 MeV | **held** for both arms |
| Binding within ±0.2 points of WX or WXF | **held**: −0.03 and −0.04 |
| Pass bar (binding < 1 %, all bands within ±15 MeV) | **held** for both. WXFL's heaviest band, −14.97, sits just inside |

**Reading.** WXL derives every bulk term: volume, surface, Coulomb, and both symmetry halves, the virial half under
the Wigner-force reading. It binds the 2548 nuclei to a 0.49 % median, better than production's fitted 0.56 %, with
nothing fitted. The cost is the Q-values (Q_α 59 %, Q_β 26 %). D2 puts that cost on the symmetry strength, which the
site-sum Coulomb now exposes. The asymmetry residual (+1.66 in (N−Z)²/A) and the valley shift (−1 to −2 protons) are
the same gap seen from two sides: the potential half needs about +2.9 MeV, roughly x₀ ≈ 0.11 in the exchange mixture.
For orientation only: large N_c puts SU(4) breaking at O(1/N_c²) ≈ 0.11, which is a power count with an unknown O(1)
coefficient, not a derivation.

## 14. D3: Q_α by term (addendum 8)

Witnesses: the `D3` blocks of `score-{P,W,WX,WXL}.json`. Medians over parents with A ≥ 100, Q_AME > 0, and the
daughter in AME (216 / 557 / 345 decays by band).

| Arm | ⁴He model B (AME 28.296) | r_α median, MeV: 100–150 / 151–208 / > 208 | \|r_α\|/Q median |
|---|---|---|---|
| P | 29.103 (+0.81) | −0.37 / −0.98 / +0.02 | 33 / 25 / 9 % |
| W | 29.103 (+0.81) | −1.59 / −2.28 / −1.42 | 105 / 60 / 24 % |
| WX | 30.085 (+1.79) | +2.48 / +2.48 / +3.81 | 158 / 58 / 54 % |
| WXL | 30.085 (+1.79) | +2.48 / +2.49 / +3.82 | 158 / 58 / 54 % |

Change in the median parts of Q (daughter minus parent), MeV, by band:

| Step | Volume | Surface | Coulomb | ⁴He | Total Δr |
|---|---|---|---|---|---|
| P → W | −2.48 | +1.27 / +1.15 / +1.07 | 0 | 0 | −1.22 / −1.30 / −1.44 |
| W → WX | 0 | 0 | +2.84 / +3.83 / +4.28 | +0.98 | +4.07 / +4.76 / +5.23 |

| Prediction | Outcome |
|---|---|
| P → W shifts Q by about −1.4 MeV at A = 208, from volume and surface | **held**: −1.41 (volume + surface, > 208 band) |
| The W − P change is ≥ 80 % volume + surface + ⁴He | **held**: about 100 % |
| The W → WX Coulomb change is under a third of the P → W change | **failed**: it is 3–4 times larger, with the opposite sign |

**What this says.**
* The derived volume and surface lower Q_α by 1.2–1.4 MeV. The site-sum Coulomb raises it by 2.8–4.3 MeV, and ⁴He's
  model binding gains another 1.0 MeV. The net overshoot is +2.5 to +3.8 MeV.
* So Q_α's loss in WX is mainly the Coulomb difference between parent and daughter, and the light-cluster binding of
  ⁴He (+1.79 MeV over AME). It is not the symmetry term, whose part is unchanged.
* This is the opposite of what the isobar steps ask. Along isobars (D2), the site-sum Coulomb is right and the
  symmetry is too weak. Along the α line, the site-sum Coulomb's change of E_C with (Z, A) is about 3 MeV too large.
  A Coulomb energy cannot satisfy both unless its A-dependence at fixed Z/A differs from the site sum's. Where the
  charges sit (charge radius against r_p, §1 of `coulomb_fcc_site_radii`) is the place to look.
* ⁴He is a separate light-sector term: its model binding error enters every Q_α at once.

**Note from route B (parallel thread, PR #14995).** The exact whole-nucleus Fermi-sea state with the contact force
gives the potential symmetry half as exactly D²/A at c = V₀/3 = 12.999 MeV, identical to L1. With that shape, the
WX step residual grows to −1.52 / −1.73 / −2.56 MeV, so the stiffness still needed rises to about 1.5–2.6 MeV per step.

## 15. Chiral OPE vertex strength and delocalized tensor stiffening: arms WXLT, WXFLT (addendum 9)

Lean module `folio/quantum-observable-universe/lean/QOU/Nuclear/ChiralOpeFccTensorSymmetryStiffness.lean` (Stage T2,
`[CommRing R]`, `0 sorry`); script `tensor.py` (340-bit certified `arb`, `tensor.json`) and `score.py` (85-dps `mpmath`,
witnesses `score-WXLT.json`, `score-WXFLT.json`).

Section 12 noted that the uniform delocalized reading $a_T^U = \tfrac{1}{2} c (S_{\mathrm{same}} + S_{\mathrm{cross}})$
eliminates both the $N = Z$ isoscalar bulk shift (preserving $a_{\mathrm{vol}}^\infty$ and Wulff $a_{\mathrm{surf}}^W$)
and the linear $|N - Z|$ cusp (`delocalized_reading_preserves_symmetric_bulk`,
`delocalized_reading_charge_symmetric_no_cusp`, and `cross_layer_xy_pair_cancels` proving $S_{\mathrm{cross}} = 0$
identically), leaving only the pion-tensor vertex strength $c$ open. Evaluating QOU's parameter-free chiral
one-pion-exchange (`OPE`) tensor vertex directly from the reflection-depleted axial charge
$g_A^{(0)}(q_0) = \tfrac{5}{3} [3]_{q_0} / [2]_{q_0}^2$ and the Reeb chiral pion-decay scale
$f_\pi(q_0) = (1 - q_0^{-1}) m_p(q_0)$ (`chiral_ope_delocalized_stiffness_cleared_identity`) in 340-bit certified `arb`
ball arithmetic gives:

| Certified `arb` quantity (`tensor.json`) | Value (`[mid +/- rad]`) |
|---|---|
| $g_A^{(0)}(q_0) = \frac{5}{3}[3]_{q_0}/[2]_{q_0}^2$ | `[1.25450352208661 +/- 9.98e-16]` |
| $f_\pi(q_0) = (1 - q_0^{-1})\,m_p(q_0)$ | `[92.9656087368913 +/- 3.37e-14]` MeV |
| $V_0^{\mathrm{OPE}}(q_0) = \bigl(g_A^{(0)}(q_0)/(2 f_\pi(q_0))\bigr)^2 m_\pi^3 / (12\pi)$ | **`[3.28312865167771 +/- 3.54e-15]` MeV** |
| $S_{\mathrm{same}}$ (`|v| < 40` + proved tail bound `3.25e-14`) | `[1.7871500359228 +/- 4.56e-14]` |
| $S_{\mathrm{cross}}$ (`(x, y) ↔ (y, x)` cancellation + tail bound) | `[+/- 3.26e-14]` (`R0 = 40` finite sum `[+/- 1.5e-99]`) |
| **$a_T^U(q_0) = \frac{1}{2} V_0^{\mathrm{OPE}}(q_0)\,(S_{\mathrm{same}} + S_{\mathrm{cross}})$** | **`[2.933721743892 +/- 5.86e-13]` MeV** (vs §13 `+2.9 MeV` target) |

Adding the pure quadratic delocalized tensor term $-a_T^U(q_0) D^2 / [A (1 + \kappa_{ss} A^{-1/3})]$ to `WXL` (`WXLT`)
and `WXFL` (`WXFLT`, where every bulk coefficient including $\kappa_k$ is derived without fitting):

| Arm | Kinetic, potential symmetry | Binding | Q_α | **Q_β 1009** | **median ΔZ₀: 57–150 / 151–208 / > 208** | **step residual r, MeV** | Asym. residual |
|---|---|---|---|---|---|---|---|
| WXL | $\kappa_{ss}$ $D^2$; $c_{\mathrm{pot}} D(D+4)$ | 0.49 % | 59.2 % | 26.25 % | 0 / −1 / −2 | −0.80 / −1.22 / −2.11 | +1.66 |
| **WXLT** | $\kappa_{ss}$ $D^2$; $c_{\mathrm{pot}} D(D+4) + a_T^U D^2$ | 1.25 % | **54.36 %** | **14.91 %** | **0 / 0 / 0** (mean +0.31 / +0.22 / −0.47) | **+0.38 / +0.20 / −0.37** | **−0.47** |
| WXFL | $\kappa_k$ $D^2$; $c_{\mathrm{pot}} D(D+4)$ | 0.66 % | 57.6 % | 19.20 % | 0 / −1 / −2 | −0.42 / −0.81 / −1.67 | +1.08 |
| **WXFLT** | $\kappa_k$ $D^2$; $c_{\mathrm{pot}} D(D+4) + a_T^U D^2$ | 1.42 % | **52.56 %** | 20.07 % | **0 / 0 / 0** (mean +0.41 / +0.57 / +0.04) | +0.74 / +0.58 / **+0.07** | −1.05 |

* **Isobar valley & step closure:** `WXLT` collapses the median valley shift to **`0 / 0 / 0`** across all three mass
  bands, brings the isobaric step residual inside **`|r| ≤ 0.38 MeV` in every band** (`+0.382 / +0.203 / −0.365 MeV`),
  cuts canonical $Q_{\beta^-}$ error from `26.25 % → 14.91 %` (`−11.35` points; see `symmetry_isospin_state/RESULTS.md`
  §6 where pairing kinetic + derived $c_B D^2 + a_T^U D^2$ `WXB3T` reaches **`10.85 %` $Q_{\beta^-}$** at **`0.99 %`
  binding** and **`−0.08` asymmetry residual**), and lowers $Q_\alpha$ by `4.8–5.0` points.
* **What this isolates for total binding:** With the isovector symmetry shortfall closed (`asymmetry residual +1.66 →
  −0.47` in `WXLT`, `−0.08` in `WXB3T`), the uniform negative $\Delta B$ offset (`−8` to `−30 MeV` in `WXLT`, `−5` to
  `−26 MeV` in `WXB3T`) is purely the symmetric $N = Z$ volume/Coulomb offset identified in §7 and §14 (about `0.8–1.2`
  MeV per nucleon of $N = Z$ cell-count/Coulomb normalization that was previously masked by under-stiff symmetry).

## 16. D4: the Coulomb α step, split into a Z step and an A step (addendum 10, bean qou-xb2h)

Script `d4_compare.py`, witness `d4.json`. It reads the `D4` blocks of `score-W.json` (ball) and
`score-WXLT.json` (site sum plus Slater exchange). The decays are the same as D3.

| Band | n | ΔE_C ball | Site − ball | of which Z step | of which A step | f_site/f_ball | WXLT r_α (D3) | WXLT r_α with ⁴He at AME |
|---|---|---|---|---|---|---|---|---|
| 100–150 | 216 | 23.22 | +2.86 | +2.20 | +0.61 | 1.082 | +2.35 | **+0.56** |
| 151–208 | 557 | 27.70 | +3.82 | +3.24 | +0.61 | 1.101 | +2.33 | **+0.54** |
| > 208 | 345 | 30.94 | +4.25 | +4.00 | +0.25 | 1.113 | +3.42 | **+1.63** |

All values are band medians in MeV.

| Prediction | Outcome |
|---|---|
| P1: for A ≥ 151, site − ball is +3 to +5 MeV and the Z step carries ≥ 70 % | **held**: +3.82 and +4.25, Z step 85 % and 94 % |
| P2: f_site/f_ball is 1.10–1.20 for A ≥ 151 | **held**, at the lower edge: 1.101 and 1.113 |
| P3: with ⁴He at AME, WXLT's r_α stays above +1.5 MeV in every band | **failed**: +0.56 and +0.54 below A = 208; only > 208 stays above, at +1.63 |

**What this says.**
* Most of WXLT's Q_α overshoot below A = 208 is the ⁴He term: its model binding is 1.79 MeV above AME, and that
  offset enters every Q_α. With ⁴He at AME, the residual falls to about +0.55 MeV, which is P's size (−0.4 to −1.0).
* About 0.98 MeV of that ⁴He over-binding appeared with the site-sum Coulomb. For Z = 2 the Slater exchange
  (−0.894 MeV) is larger than the direct site sum (+0.572 MeV), so E_C(⁴He) comes out negative, −0.32 MeV.
* **Diagnosis: the self-interaction is removed twice.** The site sum counts distinct pairs, Z(Z−1), so it already
  excludes each proton's self-energy. The Slater exchange term is the local-density Fock energy, which also cancels
  the self-energy. That cancellation belongs to a Hartree term that counts Z², and for Z = 1 it is exact. Combining
  Z(Z−1) with Slater removes the self-energy Z·f twice. The literature uses one or the other: Z(Z−1) is the usual
  stand-in for exchange in mass formulas, and Z² goes with an explicit exchange term. A consistent derived Coulomb is
  E_C = Z²·f + E_x^Slater, or equivalently Z(Z−1)·f + E_x^Slater + Z·f.
* Size of the double count: Z·f = 9.64 MeV for ²⁰⁸Pb and 0.57 MeV for ⁴He. In Q_α, the ⁴He part comes down by
  0.57 MeV, and the parent-to-daughter part changes by about 2f + (Z−2)Δf ≈ 0.2 MeV.
* Above A = 208 there is still about +1.6 MeV after ⁴He. That is where the site sum's f is 11 % above the ball's.
* The remaining ⁴He offset, about +0.8 MeV, is also present in production with the ball Coulomb. It belongs to the
  light sector.

## 17. Arm WXLT-Z2: the self-consistent Coulomb (addendum 11)

The arm is WXLT with one change: E_C = Z²·f(A) + E_x^Slater for Z ≥ 2. The witness is `score-WXLTZ2.json`.

| | WXLT | WXLT-Z2 | Prediction | Verdict |
|---|---|---|---|---|
| B(⁴He) − AME (MeV) | +1.789 | +1.218 | +1.22 | held |
| r_α median, 100–150 / 151–208 / >208 (MeV) | 2.35 / 2.33 / 3.42 | 1.96 / 1.94 / 3.02 | each falls by 0.6–0.9 | **failed**: each fell by 0.39–0.40 |
| Q_α median | 54.0 % | **45.5 %** | falls by ≥ 4 points (pass bar) | **held**: −8.5 points |
| Q_β median | 14.9 % | 13.0 % | moves by < 1.5 points | **failed**: −1.9 points, an improvement |
| Binding median | 1.24 % | 1.90 % | worsens | held |
| Signed dB, 57–150 / 151–208 / >208 (MeV) | −8.0 / −19.8 / −30.2 | −14.3 / −29.1 / −40.5 | ≈ −3 / −6 / −9 shift | shifts −6.3 / −9.3 / −10.4: larger |

Why the r_α prediction missed: I gave the parent-to-daughter term the wrong sign. The α step in Z²·f is (4Z − 4)·f, where the
pair count gives (4Z − 6)·f. So the parent loses 2f more Coulomb energy than the pair count says, and Q_α rises by about
+0.19 MeV. That cancels part of the ⁴He gain: 0.57 − 0.19 ≈ 0.38, which is what the run shows. The dB shift is Z·f summed
over each band's actual (Z, A), and I had underestimated it at low A (f ≈ 0.14 at A ≈ 100).

What it means:
* Restoring the Hartree count is the consistent pairing with the Slater exchange, and nothing is fitted. It is the
  largest single Q_α gain since WXLT.
* It moves the bulk underbinding further from zero. That is now the main loss in WXLT-Z2, and it is a signal on the volume
  and surface side. It is not a reason to keep the double count.
* What is left of Q_α: ⁴He is still +1.22 MeV over AME. That light-sector offset is present in production too. The >208 band
  is about 1.1 MeV above the others.

## 18. D5: the shape of the bulk underbinding in WXLT-Z2 (addendum 12)

dB ≈ Σ k_t·t over the model's own parts, using the D1 bulk sample. The plain rms before is 26.31 MeV.
Sign convention: a negative k on vol means the volume binding is too weak. A positive k on coulomb (whose part is −E_C)
means the Coulomb is too strong.

| Basis | k | Band rms after (MeV) | Plain rms after (MeV) | Coulomb share of >208 dB |
|---|---|---|---|---|
| vol | −0.0106 | 2.54 | 3.35 | |
| coulomb | +0.0445 | 1.53 | 3.69 | 1.00 |
| **vol + surf** | **vol −0.0208, surf −0.0479** | **0.36** | **2.13** | |
| sym + coulomb | +0.047, +0.035 | 1.30 | 2.36 | 0.79 |
| vol + coulomb | −0.0060, +0.0197 | 1.73 | 2.71 | 0.44 |
| vol + sym | −0.0092, +0.029 | 1.72 | 2.95 | |
| surf + coulomb | +0.015, +0.031 | 1.86 | 3.05 | 0.70 |
| surf + sym | +0.036, +0.057 | 3.29 | 4.51 | |

* **P1 failed.** The best pair is {vol, surf}, not {vol, coulomb}. It brings the band rms to 0.36 MeV and the plain rms
  to 2.13 MeV, the lowest of all six pairs.
* **P2 failed.** In {vol, coulomb}, the coulomb column carries 44 % of the >208 dB, and k = 0.0197 is just below the
  0.02–0.05 window.
* **P3 holds as a reading.** The radius is already too large, so the radius gives no reason for a 2–5 % Coulomb cut,
  and the data don't ask for one either.

What it means: nuclide by nuclide, the underbinding is a volume and surface pair. The volume binding is about 2.1 % too
weak (a_vol∞ 15.379 against about 15.70), and the surface cost about 4.8 % too low (a_surf^W 18.36 against about 19.24).
Neither number is used. This is the same volume-and-surface pairing that gap 3's T10 found at c_fcc. So the next
derivation targets are the A → ∞ volume limit and the Wulff surface. Coulomb is no longer the lead: with the double
count removed, the Coulomb is consistent with the data.

## 19. Where ⁴He's offset sits (a reading of the stored witnesses; no new code, no preregistered prediction)

The producer's ⁴He is B = b_K4^TFCG + (3/4)·w_tet − E_C(2, 4): the tetrahedron polynomial, plus half the Kramers pair
scale, minus the Coulomb. The nuclear part is the same in every arm: 30.085 + (0.572 − 0.894) = **29.763 MeV**. Only
E_C changes:

| Arm | E_C(⁴He), MeV | B(⁴He) − AME, MeV |
|---|---|---|
| P (single Yukawa) | +0.660 | +0.807 |
| WXLT (Z(Z−1) + Slater) | −0.322 | +1.789 |
| WXLT-Z2 (Z² + Slater) | +0.250 | +1.218 |
| Two protons in one orbital, Hartree–Fock exact | +0.572 | +0.895 |

* **For two protons, the exact answer is the pair count.** With two spin-paired protons in one orbital, the Hartree term
  is 2J and the Fock exchange is exactly −J. That leaves E_C = J, the site sum's one pair: 0.572 MeV. The Slater
  local-density exchange gives −0.894 for this case, 56 % too much. Local-density exchange is known to be poor for
  very few particles. So WXLT-Z2 is right in structure but undercounts ⁴He's Coulomb by 0.32 MeV. In heavy nuclei the
  Slater form is close to exact exchange.
* **The nuclear part is about 0.9 MeV too large.** With E_C = J, ⁴He still sits +0.895 MeV (3.1 %) above AME. That
  excess is in b_K4^TFCG + (3/4)w_tet, the K4 singlet that production uses too: production's +0.81 is the same excess
  less its larger Yukawa E_C. It is the next ⁴He lead, and it is a light-sector derivation, not a bulk one.

## 20. D6: the volume and surface demand by cell class (addendum 13)

Script `d6.py`, witness `d6.json`. Each class is taken alone, with caps and placement unchanged. v_c is read on the
(111) mid-plane, σ_f,c on wulff.py's slabs, and s_c with the production Wulff shape held fixed.
Checks: Σ v_c and Σ σ_f,c match the totals to 10⁻⁹⁴. The total v matches a_vol∞ to 2.7·10⁻¹¹ (the §6 mid-plane
figure), and the total s matches a_surf^W to 3.4·10⁻¹⁰.

| Class | v_c (MeV) | s_c (MeV) | r_c = s_c / v_c |
|---|---|---|---|
| face | 5.5607 | 5.0515 | 0.908 |
| bond | 6.3176 | 6.2780 | 0.994 |
| tet | 1.6965 | 2.7365 | 1.613 |
| oct | 1.2633 | 2.5892 | 2.049 |
| **hinge** | **0.5406** | **1.7050** | **3.154** |
| total | 15.3788 | 18.3601 | 1.194 |

D5's demand has a ratio R* = 2.749.

* **P1 failed.** The order is face < bond < tet < oct < hinge. The face loses less at the surface than the bond does,
  and the hinge loses more than the octahedron.
* **P2 failed.** The hinge's r = 3.154 lies inside the window [2.34, 3.16], at its upper edge. The octahedron (2.05)
  lies below it.
* **By the decision rule, the hinge weight is the lead.** It is w_hinge = w_tet·η_TV, with η_TV = [2]²/([3]²[4]), and
  the term counts only hinges whose two tetrahedra both hold two protons (binding-term origins audit, row 7). A
  derivation of the hinge cell, its weight or the isospin patterns it counts, is the next target. No scale for it is
  computed or used here.
* Caveat: the window edge is close, and only the ratio matches. Whether a derived hinge change also has the right
  size is for that derivation to show.

## 21. ⁴He's nuclear part by cell (a reading; no new code)

At A = 4 every site has degree 3, so every cap is 1 and every edge share is 1. The K4 singlet is then a plain cell count.
The weights are derive.json's, to 12 figures:

| Cell | Count × weight | MeV |
|---|---|---|
| pn bonds | 4 b_pair | 9.1131 |
| like bonds | 2 b_like | 3.5910 |
| mixed faces | 4 w_face | 11.1214 |
| 2p2n tetrahedron | w_tet | 3.3931 |
| pairing, Kramers half | (3/4) w_tet | 2.5448 |
| **total** | | **29.7634** (the stored nuclear part is 29.763) |

The target is AME + J = 28.296 + 0.572 = 28.868 MeV, an excess of 0.895 MeV. Every one of these weights also enters the
bulk, so changing one cell weight to fix ⁴He would move a_vol∞ too (D6's v_c column). The one entry that enters ⁴He only
through the light sector is the pairing scale (3/4)·w_tet. The fit audit (`docs/audits/2026-12-17-stage-t2-fit-audit.md`,
row L + U) lists its 3·w_tet/2 as "not derived here", picked from a menu with 4·w_tet. That makes it the first ⁴He lead
to check against the corpus. No value is proposed here.

## 22. Corpus check on both leads (no new code)

* **Hinge.** The corpus calls w_hinge = b·ρ²·η_TV "a gluing correction, not a cell weight", and leaves it untested
  (`docs/audits/2026-12-07-octahedral-weight-derivation.md`, caveat). η_TV is cited from Turaev–Viro, but production's
  additive cell grammar has no Turaev–Viro origin (`2026-12-05-octahedral-cavities-strong-deficit.md`, point 3). The
  shelling rule, which forces the octahedron's b·ρ⁴, does not cover the hinge either: the hinge is a union of two
  tetrahedra, not a cell. Applied to it as if it were a six-vertex cell, the rule would give b·ρ⁴ = 5.05 MeV, fourteen
  times the present 0.36. That is far beyond the change D6 points to, so it is not the reading. **No derivation of the
  hinge exists in the corpus.**
* **Pairing scale.** The fit audit (SH4) quotes the producer: "strength G: a labelled reading, NOT derived". The gap
  (3/2)·w_tet/√A is the textbook 1/√A form, and ⁴He's +(3/4)w_tet is that same law at A = 4. **No derivation exists in
  the corpus either.**

Both leads are open corpus objects, so either next step means deriving a new weight. That is new mathematics, and it
waits on the owner.

## 23. Deriving the hinge weight (owner card 2026-12-22 09:47Z, "Derive the hinge weight"): what the corpus routes give

The hinge class is linear in its weight, so D6's (v, s) = (0.5406, 1.7050) MeV give the exact change for any new
weight. D5's demand is (+0.320, +0.879). There are three derivation routes in the corpus or the literature:

1. **Turaev–Viro.** The 2026-12-05 audit (`docs/audits/2026-12-05-octahedral-cavities-strong-deficit.md`, point 3)
   closed the Turaev–Viro route for an additive cell weight. Turaev–Viro is a product over cells, while production
   is a sum. The paper cites Turaev–Viro only for η_TV = [2]²/([3]²[4]), with bounds (1/10, 11/100), and the corpus
   gives no derivation of that expression. A Turaev–Viro amplitude also needs admissible spin labels: a tetrahedron with
   every edge at spin ½ is not admissible, because each triangle's spins must sum to an integer. So the labelling of
   nucleon edges would itself be a new modelling choice.
2. **Shelling** (`docs/audits/2026-12-07-octahedral-weight-derivation.md`). This is the only rule that derived a
   higher cell, the octahedron's b·ρ⁴. It gives b·ρ^(V−2) for any cell. The hinge has V = 6, so it would get
   b·ρ⁴ = 14.02 × w_hinge. That would move (a_vol, a_surf) by **(+7.04, +22.2) MeV**, 22 to 25 times the demand.
   **Excluded.**
3. **No hinge.** If the hinge is not a cell, its weight is 0, which moves the pair by **(−0.54, −1.70)**: the wrong sign
   for both. **Excluded.**

**Verdict.** No route in the corpus derives the hinge weight. The two that give a number are excluded by D6's exact
linearity. The demand corresponds to a hinge about 1.5 to 1.6 times its present weight. Any candidate chosen now near
that factor (for example a ratio of q-integers close to 3/2) would be picked after seeing the target, which is
selection, so none is proposed. A real derivation needs a new bridge from the multiplicative Turaev–Viro amplitude of
two tetrahedra glued along an edge, with a stated spin labelling, to an additive cell weight. That is new mathematics,
and it is the owner's call whether to start it.

## 24. The Turaev–Viro-to-additive hinge bridge (addendum 14)

Script `tv_hinge.py`, witness `tv_hinge.json`. Exact in q with sympy, evaluated at q₀ = 1.10998.
Checks: Tet with every label 0 equals 1, and η_TV = −1/(Δ₂·θ(2,2,2)) holds exactly. At q₀, η_TV = 0.106210, which
matches production's w_hinge/w_tet.

| j (shared edge) | Δ_j | g(j) = Tet[2 2 j; 2 2 2]/θ(2,2,j)² |
|---|---|---|
| 0 | 1 | −0.33391 |
| 2 | 3.04371 | +0.16779 |
| 4 | 5.22044 | +0.09526 |

* The exact form of η₁ is (q²−q+1)²(q²+q+1)²·P₁₂(q²) / (q²·Φ₁₀(q)·Φ₅(q)·(q¹⁰+q⁸+q⁷+q⁶+q⁴+q³+q²+1)²), where P₁₂ is the
  palindromic polynomial in the witness. Its value at q₀ is **η₁ = 4.98609**.
* **P1 held.** Every Δ_j is positive at q₀, so η₁ ≥ 1, as Cauchy–Schwarz requires.
* w_hinge^B1 = w_tet(η₁ − 1) = 13.525 MeV, which is **37.5 times** production's 0.3604.
* That moves (a_vol, a_surf) by **(+19.7, +62.3) MeV**, against a demand of (+0.32, +0.88). **The bridge fails** by a
  factor of about 60.

**What it means.**
* The finite admissible sum makes the connected ratio large, because g(0) has the opposite sign to g(2) and g(4), so
  the single-tetrahedron sum Z(t) partly cancels and η₁ is pushed up.
* With every label fixed, B0, the connected part is exactly zero.
* So neither of the two natural bridges gives a weight of the size the data ask for. **The hinge stays underived.**
* The one positive result is an identification: production's η_TV is exactly −1/(Δ₂·θ(2,2,2)), one spin-1 edge
  dimension times one θ-net, inverted. That is a fact about the present weight, not a derivation of it.
* Nothing is wired.

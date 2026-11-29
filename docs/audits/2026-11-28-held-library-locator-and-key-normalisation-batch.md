# Held-Library Exact Locator & Citation Key Normalisation Batch (`qou-0u2a`, `qou-8nmk`, `qou-a92u`, `qou-47p1`, `qou-qzdm`)

**Date:** 2026-11-28  
**Beans resolved:** `qou-0u2a`, `qou-8nmk`, `qou-a92u`, `qou-47p1`, `qou-qzdm` (plus sibling `qou-xg4l` miscitations on `kronheimer2004`).

---

## 1. `qou-0u2a` — `[dimofte-garoufalidis-2013]` (`library/arxiv-1202.6268v2`)
- **Held-source verification (`library/arxiv-1202.6268v2/source/files/torsion.tex` & `sections/sec-002..013`)**:
  - **Definition 1.1** (`\lbl{def.NZdatum}`): Neumann–Zagier datum $\beta_{\mathcal{T}} = (z, \mathbf{A}, \mathbf{B})$ and enhanced datum $\widehat{\beta}_{\mathcal{T}} = (z, \mathbf{A}, \mathbf{B}, f)$.
  - **Definition 1.2** (`\lbl{def.1loopdef}`): 1-loop invariant $\tau_{\mathcal{T}} = \pm\frac{1}{2}\det(\mathbf{A}\Delta_{z''} + \mathbf{B}\Delta_z^{-1}) z^{f''} z''^{-f}$.
  - **Theorems 1.3 & 1.4** (`\lbl{thm.indep}`, `\lbl{thm.1}`): invariance under quad type, edge, meridian loop, flattening, and 2–3 moves.
  - **Conjecture 1.8** (`\lbl{conj.1loop}`): $\tau_M^{\mathrm{Reid}} = \pm \tau_M$ (checked numerically across 59,924 hyperbolic knots $\le 14$ crossings).
  - **§1.9, Definition 2.1, §2.2**: generalizations, combinatorial flattenings, and gluing column-sum identity $\sum_I \mathbf{G}_{Ii} = 2$.
- **Updates**:
  - Enriched `-- Ref: [dimofte-garoufalidis-2013]` locators in `OneLoopEdgeLattice.lean`, `AllOrdersSaddleAndGenericKnotCuts.lean`, and `GaroufalidisZagierTorsionDenominators.lean`, and added `[dimofte-garoufalidis-2013]` to the NZ-datum modules `NZBarEvenVolumeFace.lean`, `ObservableComplexVolumeVsFullPotential.lean`, and `MathlibExt/CuspShapeBarParity.lean`.
  - Fixed misspelled unregistered key `[dimofte-garoufalidis2013]` $\to$ `[dimofte-garoufalidis-2013]` in `LeptonBundleNahm.lean:62` and `AdjointTorsionSaddlePrefactors.lean:72` (also correcting `Adv. Theor. Math. Phys. 17` $\to$ `Geom. Topol. 17 (2013), 1253–1315`).

## 2. `qou-8nmk` — `[neumann-zagier1985]` `§4, Lemma 4.1(b)` (`library/1-s20-0040938385900047-main`)
- **Held-source verification (`sections/page-015.md`, p. 321)**:
  - **Lemma 4.1**: $v_i = u_i \cdot \tau_i(u_1, \dots, u_h)$ with (a) $\tau_i(0,\dots,0)$ the $i$-th cusp modulus and (b) $\tau_i(u_1, \dots, u_h)$ analytic and even in each argument, forcing $v(u)$ odd and the deformation potential even in $u$.
- **Updates**:
  - Added explicit `§4, Lemma 4.1(b)` locators to `NeumannZagierParity.lean:13, 75` (`class NeumannZagierEvenPotential`), `FigureEightComplexVolume.lean:158` (`instance : NeumannZagierEvenPotential ℝ`), `NZBarEvenVolumeFace.lean:27`, `ObservableComplexVolumeVsFullPotential.lean:53`, `MathlibExt/CuspShapeBarParity.lean:36`, and `NeumannZagierCuspParity.lean:74`.
  - Fixed misspelled keys `[neumann-zagier-1985]` $\to$ `[neumann-zagier1985]` and `[ohtsuki-2016]` $\to$ `[ohtsuki2016]` in `JointOhtsukiGradedTower.lean:48–49`.

## 3. `qou-a92u` — `[garoufalidis-gu-marino2021]` (`2007.10190`) vs `[garoufalidis-gu-marino2023peacock]` (`2012.00062`)
- **Held-source verification (`library/arxiv-2007.10190v2` & `library/arxiv-2012.00062v3/source/files/GGM_peacock_20v4.tex`)**:
  - In `2012.00062v3` (`garoufalidis-gu-marino2023peacock`): **§1.4 eq. (19)** is the block factorization of the rotated index; **§3.1 Theorem 9**, **eq. (59a)**, **eq. (60)** (`\label{eq:S0u041}`, $S^+(0) = [[1,3],[0,1]]$), and **eq. (65)** govern $4_1$; **§3.2 eqs. (96)–(97)** ($S^\pm(0)$ factorizations) and **eq. (98)** (`\label{GZ52}`, the $3\times 3$ integer DT matrix with entries $\{0, \pm 3, \pm 4\}$) govern $5_2$. (In `2007.10190v2`, eq. (60) is Borel resummation $s(\Phi_\omega) = e^{-V_\omega/\tau}s(\phi_\omega)$, whereas §5.3 eqs. (96)–(98) give the $q$-dependent $5_2$ Stokes matrices and eq. (102) gives $\mathrm{Ind}_{5_2}^{\mathrm{rot}}(q)$.)
- **Updates**:
  - Fixed unregistered key `[ggm-2021]` $\to$ `[garoufalidis-gu-marino2023peacock] arXiv:2012.00062v3, §1.4 eq. (19)` in `PretzelLevelTwoBlockFactorization.lean:40`.
  - Split hybrid citation in `AdjointTorsionSaddlePrefactors.lean:74` (which mixed `CMP 386 (2021)` with `arXiv:2012.00062`) into clean `[garoufalidis-gu-marino2021]` + `[garoufalidis-gu-marino2023peacock] §3.1 eq. (60)`.
  - Corrected venue in `ThetaKAV5DefinitionReal.lean:47` from `Commun. Math. Phys. 400 (2023)` to `Res. Math. Sci. 10 (2023), Paper No. 29; arXiv:2012.00062, §3.1 eq. (60)`.
  - Disambiguated `§3.1 eq. (60)` ($4_1$) vs `§3.2 eqs. (96)–(98)` ($5_2$) in `FiveTwoDTSpectrumSplit.lean`, `Driver14CharacterVarietyDTMenu.lean`, `StokesDTCountExceedsRecursionOrder.lean`, and wired `\cite[§3.2, eqs.~(96)--(98)]{garoufalidis-gu-marino2023peacock}` into `mass-theory/dt-spectrum-bar-eigenspace.{ts,md}`.

## 4. `qou-47p1` — `[hikami2005brieskorn]` (`library/arxiv-math-ph-0405028v2`)
- **Held-source & Crossref verification**:
  - Crossref resolves `10.1063/1.1834694` to K. Choe (2005), *Uniqueness of the topological multivortex solution in the self-dual Chern–Simons theory*, *J. Math. Phys.* **46**, 012303 — **not** a Hikami paper.
  - All 12 divergent sites quote `math-ph/0405028` equations `(2.11), (2.12), (3.1), (3.8)` of K. Hikami (2005), *On the quantum invariant for the Brieskorn homology spheres*, *Int. J. Math.* **16**(6), 661–685 (`DOI: 10.1142/S0129167X05003004`, held at `library/arxiv-math-ph-0405028v2`).
- **Updates**:
  - Normalised `10.1063/1.1834694` $\to$ `10.1142/S0129167X05003004` across `BWVacuumRowHabiroBoundaryData.lean:40` (plus exact equation locators on `KeystoneLRAmplitudeReal.lean`, `KeystoneLRModulusFold.lean`, and `OneLoopPrefactorInvariance.lean`), all 11 Python computation scripts, and 2 audit docs, cleanly re-stamping `scriptHash` in the 11 direct `.witness.json` sidecars (`witness-parity.py` static check passes on all 11).

## 5. `qou-qzdm` (+ `qou-xg4l`) — `[kronheimer2004]` Placeholder & Mass-Calibration Miscitations
- `terminal-resolution.lean` was rewritten in `3cfa11131b6` (`#8893`) as the sorry-free `PairSkeinNucleon` module (`qou_proton_MeV` and its `[kronheimer2004]` placeholder citation already removed).
- Replaced the remaining 3 miscitations of `[kronheimer2004]` (*Witten's conjecture and Property P*) on CAL-2 muon-to-electron mass calibration theorems (`Calculations.lean:96, 239`, `MassDerivation.lean:200`) with `-- Ref: [leitner2026] Conjecture 4.25` and removed the unused header bullet in `HadronicMass.lean:45`, while preserving the genuine Property-P citations in `FiveTwoAPolynomialFromFareyWord.lean` and `knot-fundamental-groups-intro.md`.

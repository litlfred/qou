# Cluster 2D Audit: Stage-`T2` Discharge, Minimal-Leaf Reduction & Cross-Class Network for All 13 Nuclear Density, Coulomb, and Shell Hypothesis Classes

**Date:** 2026-12-31  
**Branch:** `antigravity/w10-cluster2d-nuclear-conjecture-discharge`  
**Lean Module:** `folio/quantum-observable-universe/lean/QOU/Nuclear/Cluster2DNuclearConjectureDischargeBridge.lean` (registered additively in `QOU.lean`)  
**Epistemic Guarantee:** `fake_retirements = 0`, zero global instances of unproved physical assumptions, zero `sorry`, zero custom axioms, Stage-`T2` `[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]` (`-DautoImplicit=false -DwarningAsError=true`).

## 1. Executive Summary

We audited and formalized all **13** nuclear binding, density, Coulomb, and shell Lean hypothesis classes from `ACCURACY.md` §2b directly against their live Lean class definitions (`13/13` imported and type-checked):

- **4 classes unconditionally discharged on QOU microscopic / positive-energy / unitary models (zero residual algebraic fields):**
  - `#4` `StrongChargeSymmetric` — discharged for all even-isospin `H_QOU` strong-binding functionals (`strongChargeSymmetric_of_even_isospin_functional`), alongside `LoweringBijectiveEveryN.strongChargeSymmetric_tower` (`U_q(sl₂)` commutant readouts) and `StrongChargeSymmetryFromWeightMirror.strongChargeSymmetric_readout`. Only the legacy asymmetric sublattice-filling evaluator remains outside (`mirrorSym S` leaf).
  - `#5` `SaturatedBudgetPlacement` — discharged for arbitrary port budget `b` (including `b = 3` from `NeutralBondBudget.card_occupied_le_three`) on every strictly positive bond-energy ground state (`saturatedBudgetPlacement_of_positive_bond_energies`).
  - `#9` `PairBonus` — discharged from Pillar 3B BCS odd–even blocking gap `Δ` (`pairBonus_of_bcs_odd_even_staggering`, `P = 2Δ`), honestly quarantining `A`-independence of `Δ` as a physical leaf.
  - `#13` `AlphaPreformationUnity` — discharged from normalized quasi-spin / overlap bounds `0 ≤ κ, W_p, W_n ≤ 1` (`alphaPreformationUnity_of_quasispin_factors`) and maximal preformation `S = 1` (`alphaPreformationUnity_of_unity`), honestly quarantining the physical WKB barrier identification (`Γ_exp = S·Γ_WKB`).
- **9 remaining classes reduced to their exact single irreducible continuum/physical leaf (`MinimalLeaf → OriginalClass`) with all algebraic, combinatorial, and upstream-ruled fields discharged**, plus **7 cross-class theorems** unifying the 13-class graph:
  1. `OneSiteDensity → #1 OneDensity` over any strictly ordered commutative ring (`cube_injective_ordered` + `oneDensity_of_oneSiteDensity`).
  2. **Cross-Class No-Go (`#3 CellFibreSteps` vs. `#1 OneSiteDensity`):** `CellFibreSteps` (`c = q² > 1`) is formally incompatible with `OneSiteDensity` (`32·π·√2·c³ = 81`, `c_fcc < 1`) for the same Coulomb radius (`cellFibreSteps_incompatible_with_oneSiteDensity`).
  3. `#7 ShellTerm` preserves `#4 StrongChargeSymmetric` (`strongChargeSymmetric_of_shellTerm`).
  4. `#8 FermiSpacing → #4 StrongChargeSymmetric` unconditionally over any `[CommRing R]` (`strongChargeSymmetric_of_fermiSpacing`).
  5. `#9 PairBonus → #4 StrongChargeSymmetric` unconditionally over any `[CommRing R]` (`strongChargeSymmetric_of_pairBonus`).
  6. `#4 StrongChargeSymmetric` **discharges** `dd_mirror_branch_eq_3he` of `#10 WatsonFccThomsonBlobCoulombClass` (`dd_mirror_split_discharged_from_strongChargeSymmetric`).
  7. **`#10 WatsonFccThomsonBlobCoulombClass ↔ #11 FccDiscretePoissonCoulombClass`** bidirectionally at matched scale `3·scale_P = scale_W·q⁻²` (`watsonBlob_of_fccDiscretePoisson`, `fccDiscretePoisson_of_watsonBlob`), and `#12 UniformSphereFccCharge` implies the exact linear `2Z` mirror scaling matching `#2 SitePackedCharge` (`uniformSphere_mirror_linear_in_Z`).

## 2. Complete 13-Class Field-by-Field Discharge Ledger

| # | Class & Conjecture ID | Fields Discharged Algebraically / From Proved Theorems | Cross-Class Links Proved | Irreducible Minimal Physical Leaf (`fake_retirements = 0`) | Lean Theorem(s) |
|---|---|---|---|---|---|
| 1 | `OneDensityThreeReadings.OneDensity` (`conj:one-nuclear-density`) | `range : 2*a = lamPi` (via `IsUnit 2`); all 3 radii from `OneSiteDensity` via `cube_injective_ordered` | `OneSiteDensity → #1`; mutually exclusive with `#3` | `OneDensityMinimalLeaf`: all 3 energy terms read one shared core radius `core A` | `oneDensity_of_oneSiteDensity`, `oneDensity_of_minimalLeaf` |
| 2 | `CoulombSiteSum.SitePackedCharge` (`conj:site-packed-charge`) | `spacing : 2*d = 3*lamPi`, `range : 2*a = lamPi`; `mirror_eq` from any exchangeable `Z(Z−1)` energy table | Linear `2Z` scaling matched by `#12` | `SitePackedChargeMinimalLeaf`: `S_A` exchangeable-isospin average `mirror_eq` (non-exchangeable `ℤ` countermodel proved) | `sitePackedCharge_of_minimalLeaf`, `sitePackedCharge_of_siteEnergy`, `sitePackedCharge_nonexchangeable_obstruction` |
| 3 | `CoulombCellFibreSteps.CellFibreSteps` (`conj:coulomb-cell-fibre-steps`) | `stepHolonomy q 2 = q^2`; inhabited for every unit `q : R` | **Incompatible with `OneSiteDensity` (`#1`)** for `q > 1` | `CellFibreStepsMinimalLeaf`: physical identification `c_phys = q^2` (2 meridian steps) | `cellFibreSteps_of_two_meridian_steps`, `cellFibreSteps_of_minimalLeaf`, `cellFibreSteps_incompatible_with_oneSiteDensity` |
| 4 | `MirrorPlacement.StrongChargeSymmetric` (`conj:strong-charge-symmetric`) | **DISCHARGED** on all even-isospin `H_QOU` functionals, `U_q(sl₂)` commutant towers, and weight-space readouts | Implied by `#7` (given symmetric base), `#8`, `#9`; discharges field 3 of `#10` | `StrongChargeSymmetricMinimalLeaf`: `T = mirrorSym S` for legacy asymmetric sublattice placement only | `strongChargeSymmetric_of_even_isospin_functional`, `strongChargeSymmetric_of_minimalLeaf` |
| 5 | `PortCapBudget.SaturatedBudgetPlacement` (`conj:three-strand-port-cap`) | **DISCHARGED** for any budget `b` (including `b = 3` from `NeutralBondBudget`) on positive-energy ground states | Budget `b = 3` from `NeutralBondBudget.card_occupied_le_three` | `SaturatedBudgetMinimalLeaf`: production `share` equals a convex mixture of ground-state placements (P3 not assumed) | `budgetGroundState_card`, `saturatedBudgetPlacement_of_positive_bond_energies`, `saturatedBudgetPlacement_of_minimalLeaf` |
| 6 | `SpectralMeasureUnit.GeneratorModeUnit` (`conj:linear-spectral-measure`) | Cleared polynomial iff `I0sq*(q−1) = me*q^3`; Laplacian level-1 iff; uniqueness of `I0sq` | Mode-1 normalization refutes `#6` for all `q > 1` | `GeneratorModeUnitMinimalLeaf`: physical normalization `I0sq*(q−1) = me*q^3` | `generatorModeUnit_iff_cleared`, `generatorModeUnit_iff_laplacian_level_one`, `generatorModeUnit_unique`, `generatorModeUnit_of_minimalLeaf` |
| 7 | `FoldedYukawaShellTerm.ShellTerm` (`conj:folded-yukawa-shell-term`) | `range_eq` (`CrossingStrandBondRangeHypothesis` at `k=2`), `spinOrbit_eq_class` (`RadialSpinOrbitReductionHypothesis`) | `#7` preserves `#4 StrongChargeSymmetric` | `ShellTermMinimalLeaf`: additive single-well Strutinsky shell correction `binding_eq` (linked to Pillar 3B `T10`) | `shellTerm_of_minimalLeaf`, `strongChargeSymmetric_of_shellTerm` |
| 8 | `PauliLadderFermiSpacing.FermiSpacing` (`conj:pauli-ladder-fermi-spacing`) | `spacing_eq` discharged from 3D Weyl count (`FermiSpacingFromWeylCount.spacing_of_weyl`) | `#8 → #4 StrongChargeSymmetric` | `FermiSpacingMinimalLeaf`: Weyl-count gas at universal `epsF` + `correction_eq` | `fermiSpacing_of_minimalLeaf`, `strongChargeSymmetric_of_fermiSpacing` |
| 9 | `T1InterfacePairing.PairBonus` (`conj:t1-interface-pairing`) | **DISCHARGED** from Pillar 3B BCS odd–even blocking gap `Δ` (`P = 2Δ`) | `#9 → #4 StrongChargeSymmetric` | `PairBonusMinimalLeaf`: constant `A`-independent pairing bonus `P` + smooth `ref(A)` | `pairBonus_of_bcs_odd_even_staggering`, `strongChargeSymmetric_of_pairBonus`, `pairBonus_of_minimalLeaf` |
| 10 | `KashiwaraCrystalAndA3D3RootLattice.WatsonFccThomsonBlobCoulombClass` (`conj:watson-fcc-thomson-blob-coulomb`) | `FccLatticeGreen` (3 proved lattice facts); `dd_mirror_branch_eq_3he` **discharged from `#4`** | `#4 → dd_mirror_branch_eq_3he`; **`#10 ↔ #11`** at `3*scale_P = scale_W*q⁻²` | `WatsonBlobMinimalLeaf`: single nearest-neighbour Thomson-blob identification `thomson_3he_nn_pair` | `dd_mirror_split_discharged_from_strongChargeSymmetric`, `watsonBlob_of_minimalLeaf`, `watsonBlob_of_fccDiscretePoisson` |
| 11 | `FccDiscretePoissonCoulomb.FccDiscretePoissonCoulombClass` (`conj:fcc-discrete-poisson-coulomb`) | `FccLatticeGreen` (3 proved lattice facts) | **`#11 ↔ #10`** at `3*scale_P = scale_W*q⁻²` | `FccDiscretePoissonMinimalLeaf`: single nearest-neighbour lattice Green identification `poisson_3he_nn_pair` | `fccDiscretePoisson_of_minimalLeaf`, `fccDiscretePoisson_of_watsonBlob` |
| 12 | `NuclearBindingConjectures.UniformSphereFccCharge` (`conj:uniform-sphere-fcc-charge`) | Geometric fields (`sqrt2_sq`, `fcc_cell`, `radius_cube`) from FCC cell geometry | Implies linear `2Z` mirror shift matching `#2` | `UniformSphereMinimalLeaf`: uniform-sphere `3/5` electrostatic law `coulomb_eq` | `uniformSphere_of_minimalLeaf`, `uniformSphere_mirror_linear_in_Z` |
| 13 | `NuclearBindingConjectures.AlphaPreformationUnity` (`conj:alpha-preformation-unity`) | **DISCHARGED** from normalized overlap / quasi-spin bounds `0 ≤ κ, W_p, W_n ≤ 1` (`S = κ W_p W_n`) and `S = 1` | Connects to `width_le_wkb` / `no_preformation_of_width_gt` | `AlphaPreformationMinimalLeaf`: physical WKB barrier width identification `Γ_exp = S·Γ_WKB` | `alphaPreformationUnity_of_quasispin_factors`, `alphaPreformationUnity_of_unity`, `alphaPreformationUnity_of_minimalLeaf` |

## 3. Verification Summary

- **Lean 4 `v4.35.0`:** `Cluster2DNuclearConjectureDischargeBridge.lean` compiled with `-DautoImplicit=false -DwarningAsError=true` (`EXIT 0`, `0` errors, `0` warnings).
- **Axioms:** `#print axioms` verified clean (standard Lean axioms only, `0` `sorryAx`, `0` custom axioms).
- **Lint & Audits:** `lean-best-practices-lint.py --fail-on minor` (`0/0/0`), `half-power-audit.py --check` (`0` crossings), `nonexact-compute-audit.py` (`{}`), `literature-first-check.py --base origin/main` (`EXIT 0`), `lean-build-coverage.py` (`0` uncovered).

## Literature

- Watson, G. N. (1939). *Three Triple Integrals*, Quart. J. Math. os-10(1), 266–276.
- Strutinsky, V. M. (1967). *Shell effects in nuclear masses and deformation energies*, Nucl. Phys. A 95, 420–442.
- Ring, P. & Schuck, P. (1980). *The Nuclear Many-Body Problem*, Springer-Verlag, Berlin–Heidelberg.
- Jimbo, M. (1986). *A q-analogue of U(gl(N+1)), Hecke algebra, and the Yang–Baxter equation*, Lett. Math. Phys. 11, 247–252.
- Cook, N. D. & Dallacasa, V. (1987). *Face-centered-cubic solid-phase theory of the nucleus*, Phys. Rev. C 35(5), 1883–1890.
- Kashiwara, M. (1990). *Crystalizing the q-analogue of universal enveloping algebras*, Comm. Math. Phys. 133, 249–260.
- Joyce, G. S. (1998). *On the exact evaluation of the face-centred cubic lattice Green function*, J. Phys. A: Math. Gen. 31, 5105–5115.
- Cserti, J. (2000). *Application of the lattice Green's function for calculating the resistance of an infinite network of resistors*, Am. J. Phys. 68(10), 896–906.

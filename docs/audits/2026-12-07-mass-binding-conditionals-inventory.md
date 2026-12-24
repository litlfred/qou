# Mass and binding conditionals on main: inventory and owners (2026-12-07)

Swept on litlfred/qou main at the #12776 merge (2026-12-07 08:20 +0100). Sources: ACCURACY.md §2b (Conditional rows and their Lean classes), `computations/scorecard_epistemic_status.py`, `docs/coordination/owner-rulings.md`, the 2026-12-06/07 audits (binding gaps status, mass-tower series), open PRs, and a scan of every Lean `class` under `folio/quantum-observable-universe/lean` with no `instance`/`haveI`/`letI` mention (368 such classes; the ones below are the ones a scored mass or binding row passes through). All files are under `folio/quantum-observable-universe/lean/` unless a path says otherwise.

"Discharge" means what a proof of the class would have to show. No measured value may enter such a proof; AME/CODATA stay comparison only.

## Literature

Inventory only; no gap is attacked here. The classical results the mass-tower items lean on are Jones, *Index for subfactors* (Invent. Math. 1983) and Ocneanu's conditional expectation on the Hecke tower (Freyd–Yetter–Hoste–Lickorish–Millett–Ocneanu 1985), Wenzl, *On sequences of projections* (1987) for the Jones–Wenzl recursion, and Jimbo's q-Schur–Weyl duality (1986) for A9. Each owning thread carries its own literature section.

## A. Production nuclear binding (every scored binding and rest-mass row passes here)

| # | Conditional | File | What would discharge it | Owner |
|---|---|---|---|---|
| A1 | `ThreeStrandPortCap`: bond share is `cap3Strand d = min(1, 3/d)` | `QOU/Nuclear/ProductionBindingHypotheses.lean` | Derive the per-nucleon share from the three-strand valence of a nucleon (bond port neutrality `BondPortNeutrality.lean` is proved; the cap as the share rule is not) | "Derive the port cap and spectral measure" |
| A2 | `LinearSpectralMeasure`: pair weight = `m_e·q·M₁(q⁻¹)·b₁` | same file | Show the pair weight is linear in the k = 1 spectral multiplier (the 1/ħ_q³ pole is proved; linearity of the measure is assumed) | "Derive the port cap and spectral measure" |
| A3 | `BondShareIsContactCount`: share s = 1/2 at every contact | `QOU/Nuclear/ContactDependentBudgetConjecture.lean` | Derive s from the tetra Stokes walk / Ocneanu normalisation for a bulk edge (lone edge = z_D(1) = 1/2 is derived; bulk is not) | "Derive the TF edge-share rule" |
| A4 | `ShellTerm` (with `CrossingStrandBondRangeHypothesis`, `RadialSpinOrbitReductionHypothesis`) | `QOU/Nuclear/FoldedYukawaShellTerm.lean`, `QOU/MassTheory/FramingSpinOrbitDiracScale.lean` | Derive range λ/2 and the spin-orbit factor 1/2 (7 PRs and the N43 series found it not universal) | "Derive the shell, Fermi and Coulomb classes" |
| A5 | Strong extensive term, TF reading: `EdgeShareLogAffineInClosure` | `QOU/Nuclear/EdgeLinkClosureShare.lean` | Prove the share is log-affine in link closure | "Derive the TF edge-share rule" |
| A6 | `OctahedralCellTerm` (every complete octahedron carries b·ρ⁴ × its cap); row `binding_one_density_octahedral` | `QOU/Nuclear/OctahedralCellTerm.lean` | Derive the octahedral cell weight from the cell complex | "Derive the octahedral binding term" |
| A7 | `ClosedLinkShareIsFramedAndMirrorInvariant` (mirror step, framing × 1/[2]) | `QOU/Nuclear/ClosedLinkMirrorShare.lean` (PR 12776) | Show the closed-link share is a framed share equal to its mirror; the balanced case (t·u = 1) is proved | "Restore the mirror charge row" |
| A8 | Isospin energy reads the bond tree, G5: `TwistGroundState` (G5a, G5b), `SpinReadingPShellPair` | `QOU/Nuclear/IsospinGroundBlock.lean`, `QOU/Nuclear/SpinReadingSWaveIsospin.lean` | Prove energy rises with the twist scalar Φ + Φ⁻¹ and the occupation rule | "Prove isospin energy reads the bond tree" |
| A9 | Schur–Weyl link: `UqSU4CasimirOfYoungShape` (Casimir difference = 2 × JM content difference) | `QOU/Nuclear/UqSU4CasimirOfYoungShape.lean` | Prove the U_q(sl₄) Casimir on a Young shape equals the JM content sum (classical result; needs the q-Schur–Weyl bridge in Lean) | "Prove isospin energy reads the bond tree" |
| A10 | Strong part is charge symmetric: `StrongChargeSymmetric` (mirror placement, min(Z, N)) | `QOU/Nuclear/MirrorPlacementSymmetry.lean` | Show the strong cell counts are symmetric in (Z, N). **Wiring check:** owner ruled it a Conditional row on 2026-12-05 (PR 11776 added it to `computations/mass_table_comprehensive.py`); that file on main no longer mentions the mirror rule and ACCURACY §2b lists no row for it | "Restore the mirror charge row" (wiring); "Fix the odd-odd N = Z binding sign" uses it |
| A11 | Pauli ladder: `FermiSpacing` | `QOU/Nuclear/PauliLadderFermiSpacing.lean` | Derive the ladder spacing from the radius-law Fermi energy | "Derive the shell, Fermi and Coulomb classes" |
| A12 | Pairing: `PairBonus` | `QOU/Nuclear/T1InterfacePairing.lean` | Derive one like-pair bonus from the T = 1 interface | "Derive the shell, Fermi and Coulomb classes" |
| A13 | One density for Coulomb, shell, ladder: `OneDensity`, `SitePackedCharge` | `QOU/Nuclear/OneDensityThreeReadings.lean`, `QOU/Nuclear/CoulombSiteSum.lean` | Derive the site spacing d = (3/2)λ̄_π (bean qou-mbfv) | "Derive the shell, Fermi and Coulomb classes" |
| A14 | Edge-share alternatives (columns): `EdgeShareIsMarkovPowerOfCellsUncapped`, `OneCellEdgeShareRule`, `BulkShareIsMarkovPowerSqrtTwo`, `PerNucleonPortBudget` | `QOU/Transcendental/Nuclear/…Uncapped.lean`, `QOU/Core/OneCellEdgeShareRule.lean`, `QOU/Core/BulkShareUnknownMechanism.lean`, `QOU/Nuclear/NuclearBindingConjectures.lean` | Same derivation as A3/A5; settled together with the edge share | "Derive the TF edge-share rule" |
| A15 | Odd-odd N = Z sign (T → P label in the ladder) | audit `docs/audits/2026-12-07-odd-odd-nz-sign.md` | Derive the label from the isospin channel | "Fix the odd-odd N = Z binding sign" |
| A16 | Strong-volume binding terms | — | — | "Find the strong-volume binding terms" |

## B. Mass tower (the per-bond binding sum under the chart)

| # | Conditional | File | What would discharge it | Owner |
|---|---|---|---|---|
| B1 | Production chart R̂_k uses the centre average E_Z, which is not a trace, so the proved cable-cut laws do not apply; the production per-bond sum is still a definition (`const_of_deficit_zero`, `exists_deficit_ne_zero` prove it cannot be derived as is) | `QOU/MassTheory/MTower/ChainChartFactorisation.lean`, `ChainChartRecursion.lean`; audits `2026-12-07-mass-tower-*.md` | Either show E_Z agrees with a trace on the words used, or move the chart to a trace (then `chart_chain` applies) | "Prove the fixed mass tower iteratively" |
| B2 | Colour k ≥ 2: the k-cabled trace is a braided Markov tower (not proved) | same | Prove the cabled tower satisfies the Markov and braided axioms | "Prove the fixed mass tower iteratively" |
| B3 | Hecke relation + Ocneanu expectation assumed wired for every tower instance | `HeckeTemperleyLieb/OcneanuExpectationLadder.lean`, `OcneanuExpectationHecke.lean` | Instance for each tower used in production | "Prove the fixed mass tower iteratively" |
| B4 | Jones–Wenzl sorted-word rule τ_k = [k+1]/[2]ᵏ used as an input | audit `2026-12-07-mass-tower-colour-walk-and-cabled-cut.md` | Prove it from the JW projector recursion | "Prove the fixed mass tower iteratively" |
| B5 | E_Z not invariant under Markov stabilisation (M5) | ruling 2026-12-04 (b = L) | Same as B1 | "Prove the fixed mass tower iteratively" |
| B6 | Verma origin: assumed principles 2 (slot additivity) and 5 (P+); N18 slot-level half not reached | `prop:mtower-verma-origin`, PR 11621; `ClusterLocality` (PR 12694) | Prove slot additivity from cluster locality | "Derive the deuteron and lepton mass inputs" |

## C. Light nuclei

| # | Conditional | File | What would discharge it | Owner |
|---|---|---|---|---|
| C1 | `DeuteronCounitSkeinBinding`: 3B_d = m_e[3][4](q² − 1 + q⁻²) | `QOU/MassTheory/DeuteronConwaySkeinJet.lean` | Derive the deuteron binding as the counit of the Conway skein jet | "Derive the deuteron and lepton mass inputs" |
| C2 | `RuledTraceDeuteronBond` | `QOU/Nuclear/NuclearBindingConjectures.lean` | Derive the ruled-trace bond | "Derive the deuteron and lepton mass inputs" |
| C3 | Coulomb for ³He–³H and mirror pairs: `CellFibreSteps`, `WatsonFccThomsonBlobCoulombClass`, `FccDiscretePoissonCoulombClass`, `UniformSphereFccCharge` | `QOU/Nuclear/CoulombCellFibreSteps.lean`, `KashiwaraCrystalAndA3D3RootLattice.lean`, `FccDiscretePoissonCoulomb.lean`, `NuclearBindingConjectures.lean` | Derive the charge placement on the FCC complex (shares A13's spacing) | "Derive the shell, Fermi and Coulomb classes" |

## D. Particle masses (proton, neutron, muon)

| # | Conditional | File | What would discharge it | Owner |
|---|---|---|---|---|
| D1 | C3 `DecayEnergyScale`: Q_β = \|ε\|·E₀ (feeds m_n, Δm_np, Q_β) | `QOU/Nuclear/DecayConjectures.lean` | Derive E₀ (ruled E₀ links, tower mode k = 1, jet coordinate, unit U-1) | "Pin down the neutron offset" |
| D2 | Neutron offset [2]/2 per strand, [2]⁶; loop release | PR 12778 | — | "Pin down the neutron offset" |
| D3 | One-sided vertex `OneSidedVertexNormalised` / `TwoVertexOneSided` (labelled comparison) | `QOU/Nuclear/OneSidedVertexNormalisation.lean` | Exponent 2 and replace-the-average step | "Pin down the neutron offset" |
| D4 | `EMInsertionAddsToQ` | `QOU/Nuclear/EMInsertionNeutronMass.lean` | Show the all-pairs charge insertion adds to Q_β | "Pin down the neutron offset" |
| D5 | n < p from the u/d letter rule | — | — | "Map the open problems behind the accuracy gap" |
| D6 | `MuonLeptonRelation`: m_μ = m_e·v/ħ_q² (ruled a calibration, #9952) | `QOU/MassTheory/MuonLeptonRelation.lean` | Rederive under the current lepton braid words | "Derive the deuteron and lepton mass inputs" |
| D7 | Proton identity: the 12 in m_p/m_e = 2(Vol/ħ_q²)F_Bor − 12 is a fitted integer (ruling 2026-11-18); 12 = 2·F_Bor(1) is a reading | `ACCURACY.md` §1; audits `2026-12-06-proton-twelve-*.md` | Derive 12 as 2·F_Bor at q = 1 from the identity | "Derive the deuteron and lepton mass inputs" |
| D8 | `HbarDerivativeCarrier` (row `kashaev_hbar_readout`) | `QOU/Transcendental/MassTheory/HbarCarrier/Defs.lean` | Show the ħ-derivative of the stripped log-mass is Vol/ħ² | "Derive the deuteron and lepton mass inputs" |
| D9 | `LeviColourGl3Braiding` (N34, Levi W with gl₃ braiding) | `QOU/StandardModel/ColourLeviA2.lean`, PR 12779 (open) | Prove the colour braiding on the Levi A₂ reading | **unowned** (colour thread closed; not on a scored mass or binding row) |

## Out of scope here

Weak sector (`v_weak`, `g_A`, `V_ud`, τ_n, `SharedGWithinLargeNcBand`), α_EM Forms B/C, nine-strand Q_β classes, and the ⁸Be width (`AlphaPreformationUnity`) are Conditional but not mass or binding rows.

## Owners after dispatch (2026-12-07 07:32Z)

Every item above has an owning thread except D9 `LeviColourGl3Braiding` (PR 12779), which sits on no scored mass or binding row. The first sweep found these unowned, in order of impact: A1–A2 (under every production binding row), A3 (the production share), the A10 wiring (ruled Conditional row missing from `computations/mass_table_comprehensive.py` and §2b), A7, A4/A11/A13/C3 (one spacing question, bean qou-mbfv), A9, A12, then C1–C2, D6–D8, B6.

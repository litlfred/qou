# Ten uploaded papers: ingest and gap review (2026-12-05)

Issue qou#12224. Scope (a): a verdict says what a paper does for a gap, never that an ingredient is excluded. Nothing is wired and no model number changed. Light ingest per the owner rule of 2026-12-04: bibliography entry with an ACCESS line, no PDFs in `library/`.

## Identification and dedupe

| File | Paper | Held before? | Action |
|---|---|---|---|
| 1406.4088v2 | Borsányi et al., Ab initio calculation of the neutron-proton mass difference (hep-lat) | yes: `borsanyi-et-al-2015`, `library/arxiv-1406.4088v2` | none |
| math/9806163v1 | Orellana, Weights of Markov traces on Hecke algebras | yes: `orellana1998`, `library/arxiv-math-9806163v1` | none |
| q-alg/9702017v2 | Aiston–Morton, Idempotents of Hecke algebras of type A | yes: `aiston-morton-1997`, `library/hecidem` and `arxiv-q-alg-9702017v2` | none |
| 1812.10928v2 | Lu, Li, Elhatisari, Lee, Epelbaum, Meißner, Essential elements for nuclear binding | no | new entry `lu-et-al-2019-essential-elements` |
| 1602.04539v2 | Elhatisari et al., Nuclear binding near a quantum phase transition | no | new entry `elhatisari-et-al-2016-quantum-phase-transition` |
| 0707.2851v1 | Morton–Manchón, Geometrical relations and plethysms in the Homfly skein of the annulus | no | new entry `morton-manchon-2007-homfly-annulus` |
| 0810.0084v3 | Snyder–Tingley, The half-twist for U_q(g) representations | no | new entry `snyder-tingley-2009-half-twist` |
| 1105.2012v1 | Brini–Eynard–Mariño, Torus knots and mirror symmetry | no | new entry `brini-eynard-marino-2011-torus-knots-mirror` |
| 2610.07867v1 | Terekli, quantum-group: exact symbolic verification of R-matrix and Yang–Baxter identities | no | new entry `terekli-2026-quantum-group-package` |
| qt7ws45990 (text) | Wu, Graphical categories and representations of quantum groups, UC Davis dissertation 2024 | no | new entry `wu-2024-graphical-categories-thesis` |

Searched: `folio/references/` by arXiv number, surname and title; `library/` directory names; `qou-private/library` directory names and a grep of its section texts. Journal fields I could not verify are marked UNVERIFIED in each note (arxiv.org and Crossref are blocked here). `check-references-bib.ts` loads the new registry without error; it reports `references.bib` drift, which is pre-existing (identical failure on `main` without these entries: 18833 against 19920 lines).

## Read depth

Read in full or nearly so: Lu et al. (7,200 words), Elhatisari et al. main text, Snyder–Tingley abstract, introduction, sections 5.4 and 5.5. Abstract, introduction and headings only: Morton–Manchón, Brini–Eynard–Mariño, Terekli, Wu (32,800 words; searched for Schur–Weyl, Casimir, twist). The three duplicates were not re-read; their verdicts are those of the earlier audits.

## Verdicts by gap

| Gap | Paper | What it gives | Verdict |
|---|---|---|---|
| Binding, shell, pairing (SU(4) structure) | Lu et al. 2019 | pionless SU(4)-invariant lattice interaction, C2 ρ̃²/2 + C3 ρ̃³/6, smearing sL, sNL; four parameters fitted to A ≤ 3 and neutron matter give A ≤ 48 within a few percent (largest 4 % for 16O) | comparator and context. The need for one SU(4) three-body contact matches the corpus count of one independent 3N contact per site; it is a fit, so it gives no derivation rule |
| Binding of alpha-like nuclei, edge share | Elhatisari et al. 2016 | with a nonlocal interaction A the alpha-like ground states are integer multiples of E(4He) (8Be 1.997, 12C 3.00, 16O 4.00, 20Ne 5.03); the locality of the interaction and the alpha-alpha scattering length decide gas versus liquid | comparator. Experiment for the same ratios, from the paper's own table: 8Be 2.000, 12C 3.257, 16O 4.510, 20Ne 5.677. Note the paper's 8Be experimental entry (56.591) equals 2 B(4He); AME2020 has B(8Be) = 56.4995, so the AME excess over integer multiples is −0.092, 7.27, 14.44, 19.17 MeV. Test now run, see the section below (fails) |
| Q_β ×2.236 and the QED part | Borsányi 2015 (held) | re-confirmed present in the corpus only | no change |
| Electron word σ₀σ₁σ₀, half-twist | Snyder–Tingley 2009 | a half-ribbon element t with C = t⁻²; for U_q(sl₂) only the non-standard ribbon element X⁻² is the square of one, and the standard-versus-diagram sign is a choice of pivotal structure; for sl₄ both ribbon elements come from half-ribbon elements via a Z/4 central twist | context. Probe below: Δ = σ₀σ₁σ₀ acts as q³, ±1 (trace 0), −q⁻³ on (3), (2,1), (1³); this reproduces the recorded electron (2,1) character 0 and gives no new number |
| z_D, Markov weights, t_N = −q^(2N−1) | Orellana 1998 (held), Aiston–Morton 1997 (held), Morton–Manchón | Orellana: type B and D weights through a reduction to type A; Aiston–Morton: framing eigenvalue f_λ = x^|λ| v^−|λ| s^(n_λ), n_λ = Σ 2(j − i); Morton–Manchón: Schur functions as the Homfly skein basis | used / background. The family z_N = q^N/[N]_q and its a = q^N reading are already in `ocneanu_weights_are_sl_n_quantum_dimensions.py`. The new papers give no statement that selects N = 2 |
| U_q(su4) Schur–Weyl link | Wu 2024, Snyder–Tingley | Wu records Schur–Weyl for orthogonal groups (line 5227) and reviews web categories; no statement about U_q(su4) Casimirs on Young shapes was found. Snyder–Tingley show the sl₄ ribbon element is defined only up to a fourth root of unity, a phase on irreps | none for the class `UqSU4CasimirOfYoungShape`; the Z/4 twist is a phase and does not change magnitudes of q-Casimir ratios |
| Hecke/R-matrix convention audits | Terekli 2026 | exact residual matrices for braid, Hecke, YBE and coproduct checks, found an R-matrix that satisfies YBE with the opposite coproduct | tool. It could audit a corpus R-matrix for coproduct convention; not run |
| Generation labels, Galois selection, mass, Coulomb, m_s/m̂, bond length d | all ten | nothing found at the read depth above | none |
| Torus-knot and web material | Brini–Eynard–Mariño, Wu | B-model curve for torus knots; web categories for G₂, A, C, orthogonal | background |

## Probe: half-twist on H_3(q)

Preregistration `computations/probes/uploads_ten_half_twist/PREREGISTRATION.md`, written before the run; script and output beside it, exact SymPy, no float. All of P1 to P5 pass. Honest weight: P1 and P2 are scalar arithmetic; P3 (det −1, trace 0, Δ² = identity on the 2-dimensional block, for all q) is the only content, and the corpus already records the electron (2,1) character as 0. The probe explains why the character carries no q-dependence; it does not select the electron word.

## Probe: alpha-multiple differences in the production binding (run after the coordinator's follow-up)

Preregistration `computations/probes/alpha_multiple_ratio_be8/PREREGISTRATION.md`, written before the run; script and output beside it. The script re-implements the three production lines of `mass_table_comprehensive.main` (strong contact budget minus corpus `coulomb_energy_mev` plus the shell term) because the committed table has no 4He row; it reproduces the committed rows for A = 8, 12, 16 to all printed digits (44.721178, 73.384152, 117.699305). Needed `python-flint` and `scipy`, which this container lacked.

| A | strong | E_C (corpus Coulomb) | shell | B_pred |
|---|---|---|---|---|
| 4 | 20.8665 | 0.6992 | 0 | 20.1673 |
| 8 | 47.9981 | 3.2769 | 0 | 44.7212 |
| 12 | 80.5122 | 7.1280 | 0 | 73.3842 |
| 16 | 118.5946 | 12.0679 | 11.1726 | 117.6993 |
| 20 | 158.1254 | 16.4455 | −0.1233 | 141.5567 |

B(4He) is 20.17 MeV against AME 28.296 (−28.7 %). Δ_n = B(4n) − n B(4He), model against AME2020:

| n | A | model Δ | AME Δ | difference |
|---|---|---|---|---|
| 2 | 8 | +4.387 | −0.092 | +4.478 |
| 3 | 12 | +12.882 | +7.275 | +5.607 |
| 4 | 16 | +37.030 | +14.436 | +22.594 |
| 5 | 20 | +40.720 | +19.167 | +21.554 |

Both preregistered predictions fail, as expected. The model puts 8Be bound by 4.39 MeV against two alphas where nature has it unbound by 0.092 MeV. Coulomb column for A = 8: E_C(8Be) − 2 E_C(4He) = 1.879 MeV, strong part 47.998 − 2 × 20.867 = 6.265 MeV, so the wrong sign sits in the strong part, not in Coulomb. Scope (a): this is a statement about the production fold at these nuclei, not about any ingredient. The sizeable 4He underbinding drives the n = 2, 3 excess. Not tested: the lattice paper's interaction-locality mechanism has no counterpart in the braid model.

## Tests and Lean

* New test enabled and run: alpha-multiple differences in the production binding, fails (below).
* New Lean statement: written. `folio/quantum-observable-universe/lean/HeckeTemperleyLieb/HalfTwistTwoDimBlock.lean` proves, over any field with `q ≠ 0` and `q² + 1 ≠ 0`, that the explicit 2-dimensional block satisfies the Hecke and braid relations and that the half-twist σ₀σ₁σ₀ has Δ² = 1, trace 0 and determinant −1. Verified with `lean -DautoImplicit=false -s 65536` against the restored cache, exit 0, no warnings; `#print axioms` on the five main theorems shows only `propext`, `Classical.choice`, `Quot.sound`; no `sorry`. The `lake build` was not run (it evicts the restored cache).
* No empirical value enters any proof; the AME ratios above are comparison data only.

## Not done

No PDF is in `library/` (licence not verified). Journal fields stay UNVERIFIED. `references.bib` was not regenerated (pre-existing drift, owner or merge steward to decide).

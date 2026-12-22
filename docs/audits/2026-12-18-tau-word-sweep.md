# τ-word sweep: Whitehead C0 → σ₀⁶σ₁⁻¹ (T(2,6)), 2026-12-18

**Authorisation.** Owner card tap 16:06Z, 2026-12-18 (thread "Separate charm from
strange in the quark labels"), on "Sweep the other ~24 blocks that still use the
Whitehead τ word?": *"Sweep all, re-derive results"* (option text: "A follow-up PR
moves every block to σ0⁶σ1⁻¹; results that used the Whitehead word are recomputed,
and the old text goes to fsh-guts."). Row added to
`docs/coordination/owner-rulings.md`.

**Ruling applied.** τ⁻ = σ₀⁶σ₁⁻¹ ∈ B₃, closure the torus link T(2,6) = 6²₁ = L6a3,
two components, linking number 3, volume 0 (rows 2026-11-29 and the 2026-12-04
confirmation). Electron σ₀σ₁σ₀ → T(2,2), muon σ₀⁴σ₁⁻¹ → T(2,4). The Whitehead word
C0 = σ₀²σ₁⁻¹σ₀σ₁⁻¹ (5²₁ = L5a1, Vol = 4G ≈ 3.66386, lk 0) is an excluded candidate.

**Literature.** T(2,6) invariants checked against the Rolfsen table (6²₁) and
KnotInfo/LinkInfo (L6a3): two-component (2,6) torus link, Seifert-fibred (volume 0),
|lk| = 3, two-variable Alexander polynomial 1 + t₁t₂ + (t₁t₂)² for the parallel
orientation, Jones polynomial of the positive link
−q^{17/2} + q^{15/2} − q^{13/2} + q^{11/2} − q^{9/2} − q^{5/2} (the same normalisation
as the paper's Hopf and Solomon rows). Morton (coloured Burau / Alexander) is cited
as the existing hypothesis H5, not proved.

**Method.** Every algebraic value was recomputed by exact arithmetic (sympy 1.14) in
`computations/tau_word_sweep_2026_12_18/recompute.py`: components, writhe and linking
number from the braid; the H₃(q) two-row character χ; the coloured Burau minor; the
Jones polynomial by Kauffman-bracket state sum on the braid closure (checked on the
Hopf, Solomon and Whitehead rows already in the paper, which it reproduces); the
SL(2,ℤ) connector images. Volumes of braid ∪ axis and of the τe⁻¹ punctured-torus
bundle are SnapPy 3.3.2 high-precision numerics (not interval-verified); they are
tabulated values only, never used in a proof. No measured value enters any step; no
choice was made by comparing with data.

## Per-block classification

(a) label only: the word, closure name and invariant columns changed; (b) a result
re-derived with σ₀⁶σ₁⁻¹; (b-retired) a result that becomes false and was retired;
(s) the Whitehead word is the subject, reworded as an excluded candidate.

| block | class | change |
|---|---|---|
| appendix-knot-periodic-table/master-atlas-particles | a | τ row word/closure → σ₀⁶σ₁⁻¹, T(2,6) = 6²₁, lk 3 |
| appendix-standard-model/sm-params-lepton-masses | a + b | carrier → T(2,6); ladder text "least-crossing" → "T(2,2k), lk = generation"; τ: lk 0 → 3, Vol 4G → 0, braid ∪ axis volume 9.503404 → 6.755195; bare-ratio parenthesis recomputed (see below) |
| braids-and-knots/knot-notation-convention-table1-data | a | 𝔎_τ: Whitehead / 5²₁ = L5a1 → T(2,6) / 6²₁ = L6a3 |
| braids-and-knots/knot-notation-convention | a | ladder wording; 𝔎_τ⁻ = T(2,6); mirror sentence T(2,6) ≠ T(2,−6) |
| brings-surface/cohomological-embedding-table2-data | a | H^{1,0} row → T(2,6) from σ₀⁶σ₁⁻¹ |
| brings-surface/lepton-ladder-burau-alexander (+ Lean `LeptonColouredBurau`) | b | recomputed (below) |
| brings-surface/lepton-ladder-confinement-chirality (+ Lean `LeptonConfinementChirality`) | b | recomputed; conclusion changes (below) |
| brings-surface/lepton-ladder-annulus-index | b-retired | false for the ruled word (below) |
| brings-surface/annulus-index-generation-count | b-retired | identification fails (below) |
| brings-surface/orientation-annulus-index (.ts note only) | a | status note: not a generation criterion for the ruled words |
| brings-surface/brings-surface (manifest) | — | the two retired blocks removed from the section list |
| information-theory/jet-planck-particle-spectrum | a | Step 5 no longer carries τ; new Step 6: σ₀⁶σ₁⁻¹ → T(2,6), shares the Z boson's link class |
| information-theory/jet-planck-steps-table1-data, -table2-data | a | τ moved from the quintic row to a new sextic row (c = 6) |
| introduction/intro-named-choices (.md + .ts note) | b | "both connectors conjugate to V" → μe⁻¹ conjugate to V, τμ⁻¹ = σ₀² (below) |
| knots-particles-confinement/binding-knots-visual-inventory | a | ladder sentence → T(2,6), lk 3, Vol 0 |
| knots-particles-confinement/binding-knots-visual-inventory-table1-data | a | new T(2,6) row (Z boson in B₂, τ in B₃); Whitehead row → "excluded tau candidate C0" |
| knots-particles-confinement/knot-particle-generation-table-data | a | primary τ⁻ → σ₀⁶σ₁⁻¹ → T(2,6) |
| knots-particles-confinement/lepton-meson-parallel | a | two mentions → T(2,6) |
| knots-particles-confinement/unmapped-torus-knots | a | primary τ⁻ → σ₀⁶σ₁⁻¹ → T(2,6) |
| knots-particles-confinement/tau-excluded-braid-closure-figure (.md + .ts) | s | "earlier candidate / earlier tau word" → "excluded candidate"; construction-history sentence removed (§4d); names the ruled word |
| mass-theory/topological-field-ansatz-table-data | a | τ row → T(2,6), lk 3, Vol 0 |
| mass-theory/conj-lepton-tower-h-n-plus-1-branching (.md + .ts note) | a | ladder list 2²₁, 4²₁, 5²₁ → T(2,2), T(2,4), T(2,6) |
| mass-theory/muon-n5-connector-and-frechet (+ -proof, .lean sibling, Lean module and 3 dependents) | b | τ–μ connector recomputed (below) |
| mass-theory/rem-vol41-from-connector | b | "No extension to τ" bullet recomputed (below) |
| observations/building-block-knots | a | ladder bullet → T(2,6), Vol 0, lk 3 |
| observations/building-block-knots-table1-data | a | septafoil rows: primary τ^± word → σ₀⁶σ₁⁻¹ |
| observations/building-block-knots-table3-data | a | new T(2,6) row (L6a3, Jones by exact computation, Vol 0); Whitehead row → excluded candidate C0 |
| observations/building-block-knots-table4-data | a | τ^± → T(2,6) / T(2,−6) |
| observations/building-block-knots-table7-data | a | τ⁻: 5²₁, n_c 5, Vol 3.6639 → 6²₁ = T(2,6), n_c 6, Vol 0 |
| observations/m-tau-knot-prediction | b | bare-ratio parenthesis recomputed (below) |
| observations/mass-comparison-table-table1-data | a | τ⁻ word → σ₀⁶σ₁⁻¹ → T(2,6) |
| observations/symmetry-preserving-leptons | b | the "2 + 1 split" of the three-strand ladder recomputed: there is none (below) |
| observations/terminal-resolution-cz | a | τ row: Whitehead, Vol 4G → T(2,6), Vol 0 |
| predicted-spectra/knot-formula-table-table2-data | a | three-strand word 5²₁ → σ₀⁶σ₁⁻¹ → T(2,6) |
| predicted-spectra/linking-relations-table-table2-data | a | primary τ⁻: 5²₁ → T(2,6) |
| predicted-spectra/topology-geometry-boundary | a | "Whitehead carrier 5²₁" → T(2,6) |

Counts: (a) 25 blocks, (b) 8 results re-derived (one of them, sm-params-lepton-masses,
also carries label edits), (b-retired) 2, (s) 1.

## What was recomputed (old → new)

| quantity | Whitehead C0 (old) | σ₀⁶σ₁⁻¹ (new) |
|---|---|---|
| components, writhe, lk | 2, 1, 0 | 2, 5, 3 |
| volume of the closure | 4G ≈ 3.663862 | 0 (torus link) |
| braid ∪ axis volume (SnapPy) | ≈ 9.503404 | ≈ 6.755195 (t09754 / L12n1948) |
| coloured Burau minor M₀₀ | −(t₁t₂)⁻¹(1−t₁)(t₁−1)(t₂−1) | t₂⁻¹(1−t₁)(1 + t₁t₂ + (t₁t₂)²) |
| Alexander polynomial under H5 | (t₁−1)(t₂−1) | 1 + t₁t₂ + (t₁t₂)² |
| χ(τ) on the H₃(q) two-row block | +(q²−1)(q⁸−q⁶+q⁴−q²+1)/q⁵ | −(q²−1)(q⁴+1)(q⁸+1)/q⁷ |
| sign of χ for q > 1 | χ(τ̄) < 0 < χ(τ) | χ(τ) < 0 < χ(τ̄) |
| τ–μ connector β_τβ_μ⁻¹ | σ₀Vσ₀⁻³, so σ₀⁻¹γσ₀³ = V | σ₀² (pure full twist; exponent sum 2, not conjugate to V) |
| ρ(τe⁻¹) ∈ SL(2,ℤ), trace | [[5,−8],[2,−3]], 2 (parabolic) | [[6,−7],[1,−1]], 5 (Anosov; bundle m023, Vol ≈ 2.989120) |
| ρ(τμ⁻¹), trace | [[3,−7],[1,−2]], 1 (elliptic) | R² = [[1,2],[0,1]], 2 (parabolic) |
| bare ratio Vol(K_τ)/ħ_{q₀}² | ≈ 373.2 | 0 at every q |
| Jones polynomial | q^{7/2} − 2q^{5/2} + q^{3/2} − 2q^{1/2} + q^{−1/2} − q^{−3/2} | −q^{17/2} + q^{15/2} − q^{13/2} + q^{11/2} − q^{9/2} − q^{5/2} |
| oriented Seifert genera (parallel, antiparallel) | (1, 1) | (2, 0) |
| orientation-annulus index | 2 | 1 (same as the muon) |

Results whose conclusion changed:

1. **`prop:lepton-ladder-confinement-chirality`.** Before: the χ ≥ 0 condition kept the
   ruled τ and the mirror of the ruled μ ("not the same one"). Now: it keeps the mirror
   of both, μ̄ and τ̄ ("the same one for both"). Lean restated and proved
   (`confinement_chirality`, `chi_tau`, `chi_tauBar`, `numTau_pos`).
2. **`prop:lepton-ladder-burau-alexander`.** Same shape, new values; Lean `minor_tau`
   now closes by `ring` without the unit hypotheses, `tabulated_delta_of_burau` gives
   Δ_τ = 1 + t₁t₂ + (t₁t₂)². It no longer feeds the retired annulus proposition; it now
   reads as the Alexander polynomials of T(2,2), T(2,4), T(2,6).
3. **`thm:muon-n5-connector-and-frechet` item 1.** `tauMuonConnector_shifted_eq_V`
   (σ₀⁻¹ γ_{τμ} σ₀³ = V) is false for the ruled word and is replaced by
   `tauMuonConnector_eq_sig0_sq` (γ_{τμ} = σ₀²), with `tauBraid_eq_sig0_sq_mul_muon`
   (β_τ = σ₀²β_μ). The τ conjunct of the three packages that re-exported it
   (`n5_and_n8_welded_to_photon_vertex_and_minimal_chiral_closure`,
   `subadditive_tower_refutes_t29_fission_and_artinB3_replaces_odd_ladder`,
   `b3_stabilised_electron_and_photon_vertex_order_three`) is restated to γ_{τμ} = σ₀²,
   and the intro-named-choices sentences that said "both connectors conjugate to V"
   now say only μe⁻¹ does. This removes a claimed link between the τ step and the photon
   vertex; it agrees with `TauConnectorMonodromy.tauR_mul_mu_inv` (already on main).
4. **`rem:vol41-from-connector`, "No extension to τ".** Before: τe⁻¹ parabolic, τμ⁻¹
   elliptic, so no τ volume. Now: τe⁻¹ is Anosov (trace 5, bundle m023) and τμ⁻¹ is
   parabolic; whether the τ mass reads that bundle's volume is stated as open.
5. **`rem:symmetry-preserving-leptons`.** The claimed 2 + 1 split of the three-strand
   ladder (τ hyperbolic) disappears: all three closures are zero-volume torus links
   with lk 1, 2, 3; the split is stated to belong to the two-strand model only.
6. **`rem:m-tau-knot-prediction`, `sm-params-lepton-masses`.** The parenthetical
   "Vol(5²₁)/ħ² ≈ 373.2 misses 3477.23" becomes "Vol(T(2,6)) = 0, so the bare ratio
   vanishes"; the census verdict itself is unchanged.

## Results lost (retired to fsh-guts)

- **`prop:lepton-ladder-annulus-index`** (conditional on H4): "e, μ, τ take the index
  values 0, 1, 2". With τ = T(2,6) the genus pair is (2, 0), so gen(τ) = 1 = gen(μ);
  the ladder takes the values 0, 1, 1 and the proposition is false. No replacement was
  written.
- **`ident:annulus-index-generation-count`**: "a generation is an orientation-annulus
  index class". It rested on the retired proposition; with the ruled words μ and τ fall
  in one class, so the identification no longer separates the generations (the
  owner-adopted grading is linking number = generation, which it does not replace).

Bin locations (branch `cat/cat-harness/fsh-guts`): the two retired blocks (.md, .ts,
.jsonld) under `fsh-guts/retired-blocks/tau-word-sweep-2026-12-18/retired/brings-surface/`
(bin commit ae4f5ec66a); the pre-sweep text of every block and Lean file edited in place
under `fsh-guts/retired-blocks/tau-word-sweep-2026-12-18/replaced/` (bin commit
237154107). Each directory has a `RETIRED.md` row per file with the owner's words.

## Lean

Changed and compiled with `lean` direct against the restored cache (toolchain
v4.24.0; eleven missing or stale QOU oleans in the import cones were rebuilt locally
from source first, not committed):

- `QOU/BringsSurface/LeptonColouredBurau.lean` — OK; `#print axioms
  tabulated_delta_of_burau`: `propext`, `Quot.sound`.
- `QOU/BringsSurface/LeptonConfinementChirality.lean` — OK; `confinement_chirality`:
  `propext`, `Classical.choice`, `Quot.sound`.
- `QOU/MassTheory/MuonN5ConnectorAndFrechet.lean` and block sibling
  `mass-theory/muon-n5-connector-and-frechet.lean` — OK.
- `QOU/PreTranscription/PostLandingNTableClosures.lean`,
  `QOU/StandardModel/PostLandingSmClassDischarges.lean`,
  `QOU/Core/NamedChoiceWave2Closures.lean` — OK (one pre-existing `ring does nothing`
  lint warning in the last).

**Not changed (follow-up).** These Lean modules define the Whitehead word under a τ
name but are not the Lean sibling of any block whose statement changed; their theorems
stay true of C0, only the naming is outdated: `BringsSurface/LinkAnnulusGenerationIndex`
(the `LadderSpanHypothesis` / `ladder_genIndex*` part; the classification part is still
cited by `prop:annulus-index-classification` and `def:orientation-annulus-index`),
`BringsSurface/EssentialSeparatingLinkCount`, `Observations/ConnectorVol41Chain` (τ
section), `Observations/ConnectorObstructions`, `Observations/LeptonColouredBurau`,
`Observations/LeptonWordsCatMap`, `Observations/LeptonTwoColourHabiroRatio`,
`Observations/LeptonMassAtI`, `StandardModel/KoideSingletDoubletEquipartition` (§5),
`StandardModel/LeptonFramedGNSAndStrainOrder`,
`StandardModel/ConstituentStrandFibreGrowthAndFatComplex`,
`StandardModel/NeutralCurrentVertexRow34EulerAndMirrorExclusion`,
`StandardModel/Particles/DictionaryChecks`, `MassTheory/QuantumSl2LinkDiagram`, the
`BraidKnotOctonion/Whitehead*` files, and probe scripts under `computations/probes/`.
Renaming them to C0 (or retiring the ladder part) is a separate Lean PR. The follow-up PR on branch `claude/tau-c0-lean-rename-2026-12-19` does the renames: every declaration whose τ name denotes C0 in these modules (and in `Observations/LeptonLinkLadderReadings` and `BraidsAndKnots/AdjointTorsionSaddlePrefactors`) is renamed to a C0 name, with its docstring; the ladder part is not retired.

## Also seen, not changed

- Many blocks keep "alt. T(2,7)" (two-strand comparison model) beside the τ entry; the
  T(2,6) ruling did not address the two-strand model, so those were left.
- `QOU/StandardModel/LeptonLadderSeifertRibbonGenusCutoffN5.lean`
  (`photon_connector_s3_order_three_and_generation_steps`) uses β_τ = σ₀⁶σ₁ (the
  excluded C2b word, σ₁ not σ₁⁻¹) and β_μ = σ₀⁴σ₁; it is not the Whitehead word, so it is
  outside this sweep, but it does not match the ruled words and wants its own check.

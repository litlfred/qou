# Mass-tower open flags → text → work items (F9, 2026-11-30)

Owner directive, verbatim: *"acknowledge inconsistencies or open questions where appropriate in the text. And make sure they are also work items."*
Source list: `docs/audits/2026-11-30-mtower-open-questions.md` (Q1–Q13) plus the day's results. No mathematical statement was changed.

| flag | acknowledged in (block, PR) | bean |
|---|---|---|
| colour-level combination not forced (w_k a named choice; F12c #10539) | def:mass-tower-colour-fidelity item 3 (#10538) | qou-2y6k (new) |
| vacuum form: D chosen (owner), vacuum 0 forced by piece-locality; F and S are backups | def:mass-tower-colour-fidelity item 4 | qou-wfiy (closed by ruling) |
| MeV scale chosen (Q_β(n), CAL-2; E₀, m_e unscored) | def:mass-tower-colour-fidelity open list (#10538) | qou-6tos (new) |
| slot-functional choices: (a) levels = one-strand framings, (S2) exclusion / fugacity sign (#10543) | rem:mtower-derivation-gap item 1; conj:mtower-verma-origin note (#10541) | qou-uptl (new) |
| orientation (v), particle/hole | rem:mtower-derivation-gap item 2 (main) | qou-uptl (may coincide with S2) |
| Jones–Wenzl general-k bar invariance (DONE: Lean in F8 #10546, `QOU.MTower.JonesWenzlBar.bar_jw`; citation replaces the prose once merged) | prop:mtower-radial-trace-log (#10541) | qou-qqyw (completed) |
| binding under-predicted; derived couplers fail the ratio test (under re-verification); paused (F10j #10537, F10j(b) #10540; audit Q1) | rem:mass-tower-colour-fidelity-vs-endomorphism (#10538) | qou-splp (existing, note appended) |
| piece-local B fixes the ratios 2 and 3 by construction (F7 #10545, `AmeBindingNotPairwise`) | rem:mass-tower-colour-fidelity-vs-endomorphism (#10538) | qou-nyo9 (new) |
| flag dependence of the 𝔨⊕𝔭 split | prop:photon-cartan-split (#10535, already in text) | qou-ug27 (new) |
| missing critical planar graph for the massive Kenyon chain | prop:colour-ladder-massive-kenyon-chain (#10536, F3c; already stated as open in the block; bean note via F3c) | qou-mx0b (new) |
| colour recurrence / tower tail (Q8) | rem:mtower-derivation-gap items (main) | qou-mtrc (existing) |
| descended-level-zero proof | conj:descended-level-zero (main) | qou-3d49 (existing) |
| two-term form vs derived form | conj:mass-endomorphism-tower note (this PR) | qou-splp, qou-mfx2 |
| braid-closure geometry (#10531, F7) | not swept by F9: no flag found in the list for it; F7 owns the block | — |

Beans pushed to `origin/cat/cat-harness/beans` (5c320bdbf, 53b35691c), all children of epic qou-mfx2.

## Backups (unchosen alternatives)

Owner, verbatim (2026-11-30): *"Keep alternatives as backups in flagged in audit"*. Each alternative below was not chosen. It is kept here, with its ruling and the reason, so that it can be revived if a later derivation favours it.

| area | backup | ruling / status | why not chosen |
|---|---|---|---|
| vacuum form | **D** = Σ_k w_k (f(1) − f(x_k)) ≥ 0 | owner-rulings 2026-12-01 "switch the scored vacuum form to S" (supersedes "D = −S, masses ≥ 0") | satisfies piece-locality; its sign is opposite to the stretch principle (binding grows with excess resistance). D = −S flips every binding (Lean `towerMassS_eq_neg_D`) |
| vacuum form | **F**, unsubtracted Σ_k w_k f(x_k) | same | violates piece-locality: M_F(unknot) = [2]² f(1) ≠ 0 (Lean `vacuum_forced_zero`, F10k #10550) |
| binding unit | **E₀** = 4.2275 MeV, tower-summed | owner rulings 2026-11-30 (#10528): unit Q_β(n), CAL-2 | posited, not derived; shown as an unscored alternative in the provisional row |
| binding unit | **m_e** (CAL-1) | same | a calibration with no derivation for this role; shown unscored |
| fidelity chart | **dagger σ† = σ⁻¹** (a unitary dagger) | owner on F10l: "Keep, flag presentation-dependent (Recommended)" | not an involution at real q > 1: a linear map with σ† = σ⁻¹ forces h = 0 (Lean `unitary_dagger_obstruction`, #10551); it exists only at \|q\| = 1 with bar on scalars |
| fidelity chart | **minimal-strand presentations** | same | the braid index is not computable in general, and it is undefined for Hecke words (#10551) |
| fidelity chart | **conjugation averaging** | same | pending front F10m; not yet tested |
| level reading | **w_k-normalised** combination (one level per path) | F10k #10550 | violates per-level additivity (A1), which is owner-ruled |
| level reading | **top-block only** | F10k #10550 | violates per-level additivity (A1) |
| slot statistic | **bosonic** −h Σ ln(1 − xK) = Li₂^q(x) = −f(−x) | **superseded by P+** (owner "Adopt P+ (Recommended)", F12e #10554) | the bosonic product turns negative past x = q₀ (Lean `bosonic_factor_neg`), violating P+ (the slot product is positive for every positive fugacity). Exclusion is derived |
| slot statistic | **spin-doubled exclusion, shared weight**: two strands per level, both at K_m, factor (1 + xK_m)², slot 2f(x) | added 2026-12-13 (owner "go", thread "Derive N18 and N20 mass-tower extensivity", PR #14187) | arises if framing is read as a vertical central grading (`FramingLevelNotExclusive.sameLevel_pair_ne_zero`): the sign channel of V⊗V survives at a shared level. Not chosen because the derived Verma weights force one weight state per level (`PolarisationFromVermaWeights.polarisation_forced`, under the reading "slot level = strand state × framing step"). If revived it doubles every binding at a fixed energy unit and leaves every ratio unchanged |
| slot statistic | **spin-doubled exclusion, state-weighted**: both states of V at each level, weights q·q^(−2m) and q⁻¹·q^(−2m), slot 2f(x) + h ln(1 + xq) | same | the unpolarised form of the same reading. Not a rescaling of f: the extra h ln(1 + xq) term changes ratios. Excluded by the same forced polarisation |
| slot statistic | **Gentile, occupation ≤ r (r ≥ 2)**: factor Σ_{n≤r}(xK_m)^n | same | passes fugacity totality for every finite r (`GentileSlotTotality.gentile_fugacityTotal`), so totality alone does not select exclusion outside the two-letter alphabet {exclusion, boson}. Exclusion (r = 1) is selected by the cited exclusion principle plus the forced polarisation |

The scored vacuum form is S = Σ_k w_k (f(x_k) − f(1)) ≤ 0 (owner-rulings 2026-12-01); every ruled-but-underived principle is listed as relaxable in rem:mtower-assumed-principles. The fidelity alternatives of #10551 are marked as backups here, and the chart in use is the presentation-dependent R̂ (def:mass-tower-colour-fidelity).

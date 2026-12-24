# Red-team B: step 3 (Alexander + Markov), the tetrahedra / Vol(4₁) layer, step 4 (Bring)

Date: 2026-12-04. Read-only audit of `/home/user/qou` working tree (no git; no `lean`/`lake` run, so
"sorry-free" below means **no `sorry`/`axiom` token in the code of the named file and its QOU imports I
opened**; a kernel check is unverified). Starting points: `docs/canonical-derivation-cheat-sheet.md`
§0 table rows 3–4 and §2, `docs/audits/2026-09-08-l2-1ppq-research-program-gaps.md` §2.1, §2.2, §5.3.

## Headline

1. **The cheat sheet's step-3 row is stale, and in the direction that matters.** It says "🟢 derived,
   0 sorries, 2 cited external-proof axioms `markov_trace_unique_axiom`, `jones_markov_trace_exists`".
   **Both axioms were false and both are gone.** `markov_trace_unique_axiom` was refuted
   (`QOU.Hecke.MarkovTraceClassNotUnique.markov_trace_unique_axiom_false`, H₄ counterexample: a cyclic
   trace with all class fields at `z_param = Z` gives `Z³+6` on σ₀σ₁σ₂) and removed 2026-10-10;
   `jones_markov_trace_exists` was refuted (`not_forall_jonesMarkovTrace`, one-point carrier) and removed
   2026-11-15. While they stood, the Lean environment was **inconsistent**. A third one,
   `JonesMarkovCoefficient_sum_eq_one` (Σ_λ y_λ = 1), was also false and is removed
   (`not_jonesMarkovCoefficient_sum_eq_one`). The cited path `QOU/Hecke/MarkovTrace.lean` does not
   exist; the file is `lean/HeckeTemperleyLieb/Hecke/MarkovTrace.lean`.
2. **"6 basis elements ↔ 6 torus knots ↔ 6 particles" is numerology, and the corpus's own Lean for it is
   a self-assigned constant.** `QOU.Archimedean.cohomological_embedding`
   (`brings-surface/cohomological-embedding.lean:76–123`) "proves" the 6×5 character matrix has rank 5
   by carrying `spanning_rank : ℕ` with field `spanning_rank_eq : spanning_rank = 5` and filling it with
   `spanning_rank := 5; rfl`. No matrix is formed. The corpus's own `rem:torus-evaluation-block-rank`
   and `prf:genus-from-hecke-completeness` prove the opposite: the matrix is block-diagonal and has
   **rank ≤ 2 + 2 = 4 < 5 for every q**. So `prop:cohomological-embedding` (iii) "completeness" is false
   as stated and its Lean is a tautology dressed as a theorem.
3. **`m_μ/m_e = Vol(4₁)/ℏ_q²` is postulated, and it is inside the default (proton) pin too.**
   `observations/skein-mass-relation.md` says "no result in this paper derives the relation", and the
   muon's own word is σ₀⁴σ₁⁻¹ = T(2,4), not 4₁. The proton pin that all compute defaults to,
   `qou_substrate/constants.py:121–162` (`_solve_q_proton_f64`, `q_at`), solves
   `m_p/m_e = 2·(Vol(4₁)/ℏ_q²)·F_Bor(q) − 12`, so the same ansatz, plus an integer 12 that
   `mass-theory/partition-sum-proton-residual.md:32` calls **fitted**, fixes q₀ for every observable.

## (1) Sub-step table

| # | Sub-step | Class | Evidence | What would close it | Day? |
|---|---|---|---|---|---|
| 3.1 | Braid closure ⇄ knot (Alexander) | DERIVED (cited) | classical [alexander1923]-type theorem; corpus treats as citation; `ClosureUnseen.lean` per cheat-sheet §3a is "not yet merged" (unverified) | nothing needed beyond citation | — |
| 3.2 | Markov's theorem (closure invariance under conjugation + stabilisation) | DERIVED (cited) | used as cited input in `prop:helicity-conservation` twin (cheat-sheet §3a: "frozen-in and Markov inputs are cited, not proved") | cite properly; no Lean needed | yes |
| 3.3 | **Uniqueness** of tr_M given z | DERIVED, sorry-free, **with the (M3) cross-level hypothesis** | `QOU.Hecke.markov_trace_unique` (`HeckeTemperleyLieb/Hecke/MarkovTrace.lean:215`) via `JonesNormalForm.markov_unique_of_adjoin_eq_top`; no `sorry`/`axiom` tokens in either file. The class-only version is **false** (`markov_trace_unique_axiom_false`) | done; fix the cheat-sheet row | yes (doc) |
| 3.4 | **Existence** of a Markov trace on H_n(q) | DERIVED for n = 2, 3, 4 only; **cited/unformalised for n ≥ 5** | `isMarkov_H2/H3A/H4A`, `markovTraceH4A_unique` (`QOU/BraidsAndKnots/MarkovTraceIsMarkov.lean:109–314`); MarkovTrace.lean docstring: "No `MarkovTrace` on H_n(q) is constructed for n ≥ 5". The general existence axiom was false; repaired only at n = 3 (`jones-markov-trace.lean` §"Repaired form at n = 3"; bean `qou-n2un` open). Nuclei use H_{3A} (n = 6, 9, 12 …) | Ocneanu's construction on the Jones normal form, general n | no (weeks) |
| 3.5 | Normalisation Σ_λ y_λ = 1 | was ASSERTED (false axiom), now removed | `JonesMarkovSumCounterexample.lean:138`; the true statement is Σ y_λ d_λ = 1 | state and prove the weighted form at n = 3 | yes |
| 3.6 | **Convention D**, z_D = q³/(q²+1), in the **mass channel** | CONDITIONAL — derived from "fibre has dim_q = [2]_q" | `threeRow_eq_zero_of_jones_ocneanu`, `ocneanu_param_eq_of_fibre_qdim` (`BraidKnotOctonion/FibreDimensionForcesTL.lean:119–252`): z·[N]_q = q^N. N = 2 comes from `QOU.su2_emergence_rank_forced` whose hypothesis (1) Λ²V ≅ 1 is an **assumed axiom** of a QOU; hypothesis (2) is a stated realisation assumption (`su2-emergence.md`). Converse: `markovWeights_eq_jones_of_threeRow_eq_zero` (TL ⟹ D) | nothing short of deriving N = 2 from the substrate | no |
| 3.7 | z_D vs z = q | DERIVATION in mass channel (z = q is exactly the N = 1 case, the 1-dim trivial character; `markovWeights_degenerate_root`), **RULING in the decay channel** | owner D7 (2026-09-07) and 2026-09-08 ruling; audit §5.3: "transfer to the decay channel forbidden by its own source"; `ConventionDAdmissibleRoots.lean` lists both as admissible | derive which fibre the β-decay channel uses | no |
| 3.8 | Live convention-C object in the substrate module | ASSERTED, contradicts R1 | `QOU.BraidsAndKnots.QSubstrate.markovParameter := 1/(q₀^{1/2}+q₀^{-1/2})` (`QSubstrate.lean:109`), consumed by `MarkovTrace.lean:359` and 4 other files | replace with z_D (corpus-derived exemption) | yes |
| 3.9 | Measured value in Lean | GUESSED CONSTANT (a pin) inside a Lean `def` | `QSubstrate.q_0 := 1.10997858275138080759…` (`QSubstrate.lean:68`), the proton pin, used for `q_0_gt_one` by `norm_num` | make q₀ a variable with hypothesis `1 < q` | yes |
| T.1 | Vol(4₁) = 2·Cl₂(π/3) (two regular ideal tetrahedra) | DERIVED (cited) | `VOL_4_1 := 2·Cl₂(π/3)` is a **def** (`FigureEightVolume.lean:162`); geometry cited to [thurston1978], held at `library/thurston` | none needed | — |
| T.2 | KVC for 4₁ (Kashaev limit → Vol) | DERIVED, sorry-free (token check) | instance `volumeConjecture41_of_literature` (`FigureEightVolumeLiterature.lean:54`) from `FigureEightVolumeSqueeze.lean` / `…Saddle.lean`, no `sorry` in code | `#print axioms` run (unverified here) | yes |
| T.3 | KVC general (`VolumeConjecture q`) | CONDITIONAL (class, no instance) | `mass-theory/kashaev-volume-conjecture.lean:66`. Off its two anchors the class is still nearly vacuous (pick `kashaevInvariant β N = 1`, all values 0); its parameter `q : ℝ` is unused | per-knot classes like `VolumeConjecture41` | partly |
| T.4 | **m_μ/m_e = Vol(4₁)/ℏ_q²** | ASSERTED (the CAL-2 definition) | `skein-mass-relation.md`: "it is the equation solved for q₀ … no result in this paper derives the relation"; `figure-8-muon-mass-cross-check.lean`: `cal2_identity_pinned` is `h.symm`, `vol_4_1 : ℝ := 2.0298832128` (10-digit literal, not `VOL_4_1`) | a derivation linking a root-of-unity limit to a real-q₀ prefactor 1/ℏ_q²; literature has real-ξ asymptotics for 4₁ (`library/arxiv-2109.04664v4`, Murakami) but nothing of the form Vol/ℏ_q² at fixed q | no |
| T.5 | ℏ_q = 1 − q⁻¹ | ASSERTED (def) | `QSubstrate.hbarQ`, `MuonVolForm.hbarQ` are defs; audit §2.2 item 6 "no derivation of 1 − q⁻¹ from steps 1–8" | — | no |
| T.6 | "the muon is 4₁" | CENSUS/SELECTION (dictionary) | muon word is σ₀⁴σ₁⁻¹ = T(2,4) (`skein-mass-relation.md`; `figure-8-muon-mass-cross-check.md` "Higgs knot"); 4₁ is the "neutral word"; audit: `skeinDescendants` list entry | — | no |
| T.7 | Where the muon pin enters | CAL-2 ideal layer; **also inside the proton pin** | `constants.py:121–162,387–416`: proton pin solves `2(Vol(4₁)/ℏ²)F_Bor − 12 = m_p/m_e`; `q_muon_at` is the closed form; the 211.2 ppb m_μ "prediction" is the ~11.6 ppb gap between two uses of the same ansatz | — | — |
| T.8 | The −12 (= 2·6·m_e) in that pin | GUESSED CONSTANT (fitted integer) | `partition-sum-proton-residual.md:32`: "The integer 12 is fitted … `12 = dim V_(2,1)·|S₃|` is an arithmetic reading" | — | no |
| T.9 | q-tetrahedron fold → σ₀σ₁⁻¹… words (4₁ at k=4, Borromean at k=6) | ASSERTED (chosen readout) | `computations/knots/qtet_fold_ribbon_probe.py:8` "Readout (chosen dictionary)"; preregistration: "NOT derived; it is the conjecture-class content" | — | no |
| T.10 | q-cell edge ℓ = 2 ln q, FCC deficit | ASSERTED input, closed form then proved | `docs/audits/2026-12-03-q-tetra-fcc-deficit.md`: edge from Taylor–Woodward "stated without proof"; `QTetFccDeficitClosedForm.lean`; does not reproduce any mass scale (scope a) | — | — |
| T.11 | Facet 1→3 subdivision centre | RULING | `2026-12-04-facet-q-spiral…md:148` "Which centre … is an owner ruling (Kennelly q-barycentre)" | — | — |
| 4.1 | Bring Σ₄ = (1,2,3) CI in ℙ⁴ ⇒ g = 4, χ_eu = −6 | DERIVED (arithmetic of adjunction) | `brings_adjunction_invariants`, `brings_euler_characteristic` (`lean/QOU/MassTheory/brings_euler_characteristic.lean:110,207`), no sorry; the adjunction formula itself is encoded by definition (`topologicalEulerChar := −deg K`) | smoothness and adjunction cited | — |
| 4.2 | Why genus 4 / why Bring | ASSERTED (definition) + SELECTION | `def:archimedean-condition` *defines* a Descartes universe by g(M₀) = 4; `genus-filtration-ideal.md`: "g = 4 is taken as given … rather than derived"; `prop:cohomological-embedding` (iv) selects g by requiring T(2,9) in and T(2,11) out | — | no |
| 4.3 | 6 torus knots T(2,3…9), T(3,4), T(3,5) | DERIVED as a count, under an ASSERTED premise | `bringsTorusKnotFinset`, `torus_knot_generators_finite` (sorry-free). Premise "T_{m,n} embeds in Σ_g iff Seifert genus ≤ g" is a relabelling: every torus knot lies on a genus-1 torus. Generator set is **7** with the unknot (`torus-knot-generators.md`), 6 without | state the premise as Seifert-genus ≤ g, not "embeds" | yes (wording) |
| 4.4 | 6 = \|S₃\| = dim H₃(q) | DERIVED (trivial) | `three-parameters-wedderburn.md:21` 1+4+1 | — | — |
| 4.5 | **6 basis ↔ 6 torus knots** | numerology (no map) | no Lean statement (audit §2.1); closures of the six T_w are unlinks / unknot / Hopf-type links, none is a T(r,s) of the list; the evaluation matrix has rank ≤ 4 (`rem:torus-evaluation-block-rank`); `cohomological_embedding` sets `spanning_rank := 5` by fiat | either a real rank theorem (it will say 4) or retire the claim | yes (rank ≤ 4 Lean) |
| 4.6 | **6 ↔ particle content** | CENSUS/SELECTION (hard-coded dictionary) | `lepton-meson-torus-knot-dictionary.ts` caveat: Lean proves only label arithmetic; electron canonical word σ₀σ₁σ₀ (Hopf link) is not T(2,3); muon T(2,4) is not in the 6-list; `fivefold-symmetry-table2-data.md` "Particles | 6 embeddable torus knots" | — | no |
| 4.7 | Under D the trace sees 5, not 6 | structural tension | intro miniature: y_(1³) = 0, "the trace radical of H₃(q)"; tr_M at z_D factors through TL₃, dim 5 (Catalan) — the 6th basis direction is invisible to every observable | state which algebra (H₃ or TL₃) the "6" refers to | yes (doc) |

## (2) Three most serious gaps, ranked

1. **Vol(4₁)/ℏ_q² is a postulate that fixes q₀ for everything, and the default proton pin adds a
   fitted 12 to it.** It is not a theorem (`cal2_identity_pinned` is `h.symm`), the knot is not the
   muon's own word, KVC (proved for 4₁) lives at roots of unity and says nothing about a 1/ℏ_q²
   prefactor at real q₀, and `_solve_q_proton_f64` composes it with F_Bor and the fitted −12. Every
   MeV number rides on this. Not closable in a day.
2. **The "6 ↔ 6 ↔ 6" bridge in step 4 is numerology with a vacuous Lean proof.**
   `cohomological_embedding` asserts rank 5 by `spanning_rank := 5`; the corpus proves rank ≤ 4.
   Genus 4 is a definition chosen so that T(2,9) fits and T(2,11) does not. The cheat sheet marks the
   step "🟢 derived / settled".
3. **Step 3 is cited as resting on two axioms that were false (environment inconsistent until
   2026-10-10 / 2026-11-15); what now stands is uniqueness under (M3) and existence only for n ≤ 4.**
   Every nuclear trace (n = 3A ≥ 6) uses an existence the Lean does not have, and the decay-channel
   choice of z_D is a ruling, not a derivation. The mass-channel z_D is conditional on the assumed
   volume axiom Λ²V ≅ 1 (N = 2).

## (3) Claimed derived that is not

- Cheat-sheet row 3 "🟢 derived … 2 cited axioms": the axioms were false and are removed; existence for
  n ≥ 5 is not in Lean.
- Cheat-sheet row 4 "🟢 derived — settled": g = 4 is definitional; "dim H₃(q) = 6 = # torus knots ↔
  particles" has no proof and its Lean (`cohomological_embedding`) is a self-assigned `5`.
- `prop:cohomological-embedding` (iii) "Jones polynomials of embeddable torus knots span": false
  (rank ≤ 4).
- `figure-8-muon-mass-cross-check.lean`: "Verifies Vol(4_1)/ℏ_q² = m_μ/m_e" — it restates its
  hypothesis, with a 10-digit decimal for Vol(4₁).
- `QSubstrate.markovParameter` still convention C in the module the Markov file imports.
- `markov-trace-frobenius-selection.md:71` says z_D "derived in step 3b"; `markov-axioms-primitive.md:40`
  says "stipulated" (audit §5.3, not re-checked here).

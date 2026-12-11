# Exhaustive character table of Λ(V ⊕ W\*) and the central ℤ/6 completeness test (2026-12-05)

Issue: see PR body. Producer: `computations/audits/character_completeness_table.py`. Blind QA: `computations/audits/character_completeness_qa.py` (independent re-derivation; run output at the end). Lean: `QOU/StandardModel/CharacterCompletenessTable.lean` (core Lean, `decide`, no axioms for the window theorem).
No measured values enter any statement here. Exact `Fraction` / `ℤ` arithmetic throughout.

## Anomalies (listed first, as asked)

**What fits.** Every one of the 32 states lands in a Standard Model multiplet (even half: ν^c, e^c, Q, u^c, d^c, L; odd half: their conjugates), the central ℤ/6 generator acts trivially on all of them, all six central classes (s,t) ∈ ℤ/2×ℤ/3 are occupied, and within the window "fundamental type, every electric charge |Q| ≤ 1" the ℤ/6‑allowed irreps of SU(3)×SU(2)×U(1) are **exactly** the 11 irreps realised (11 of 11, none extra, none missing). No state of the table is an anomaly.

**What does not fit, or is not yet a theorem** (classes: (a) missing from the model, (b) not physical, (c) pointer to a symmetry):

| # | Item | Class | Statement |
|---|---|---|---|
| A1 | The window is a named choice | Open (choice) | Completeness holds for |Q| ≤ 1 and fundamental type. It fails at |Q| ≤ 4/3: the algebra allows (1,3,−4/3), (1,3̄,+4/3), (2,3,−5/6), (2,3̄,+5/6) and the model does not contain them (`window_not_complete_wider`). Nothing in the corpus derives the window; it is the content "matter is Λ(5)" (N35–N37), not a consequence of the ℤ/6 quotient. Class (a) if the model claims the algebra forces matter, class (b) if it only claims one generation. Needs a ruling. |
| A2 | Gauge adjoints are not in Λ(V ⊕ W\*) | (a), covered elsewhere | (8,1)_0, (1,3)_0, (1,1)_0 are in End(5), not in Λ(5). The corpus carries them through the Lie algebras (`Su3StructureConstants`, `Su2Generators`, `Su3Su2U1Z6GroupAndCommutant`, the torus links W, Z, H), but there is no single list that ties the gauge reps to the matter reps. This table does not close that. |
| A3 | Higgs doublet shares quantum numbers with L̄ | (c) pointer, Open | (2,1)_{+1/2} occurs in the odd half (states 1, 2) and is the conjugate of L. A Higgs doublet has the same SU(3)×SU(2)×U(1) label, so these labels cannot separate Higgs from anti-lepton. The model assigns H to a torus link T(2,8) (N12, N15); that is a different datum. Whether a second doublet beyond Λ(5) is needed is not decided. |
| A4 | Two singlets with Y = 0 | Open | ν^c (state 0) and its conjugate (state 31) are both (1,1)_0. Allowed by the algebra; whether they are one Majorana state or two Weyl states is not fixed by characters. |
| A5 | Multiplicity is not a character | Open | Characters say each irrep occurs, not how often. Three generations come from Bring's surface and are outside this table (`BringThreeGenerationsAndTauSatellite`). |
| A6 | The labelling of W\* as the SU(3) fundamental | (b) convention | The outer automorphism of SU(3) swaps 3 and 3̄. With the sign N37 the table is the Standard Model; the other sign gives the conjugate. No statement changes. |
| A7 | "8" | pointer only | See the section on the eight. The count 8 = dim su(3) = 2g (genus 4) is not an input to any statement here. |

## The 32 states: characters, weights, eigenvalues

Convention: yV = 1/2 on V₁, V₂; yW = −1/3 on W₁, W₂, W₃ (`2yV + 3yW = 0`, QuarkHyperchargeFromDeterminant); T₃ = ±1/2 on V₁, V₂. SU(3) column: Λ^j of the W\* fundamental (j = 1: 3, j = 2: 3̄). K is the U_q(sl₂) Cartan element acting as q^(2T₃) on a weight vector (so for q > 1 real the K‑eigenvalues are q^m with m integer, m ≡ number of V lines mod 2). Colour column: eigenvalues (I₃ᶜ, Y₈) of the two SU(3) Cartan generators (Y₈ = (n₁+n₂−2n₃)/3 for occupation numbers n of W₁..W₃). ℤ/6 column: exponent mod 1 of the central generator z = (ω, −1, e^(2πi/6)) acting by exp 2πi (j/3 + nv/2 + Y).

| # | subset | half | SU(2) | SU(3) | Y | T3 | Q | K | colour (I3, Y8) | ℤ/6 | model multiplet |
|---|---|---|---|---|---|---|---|---|---|---|---|
| 0 | [] | even | 1 | 1 | 0 | 0 | 0 | q^0 | (0, 0) | 0 | nu^c (singlet) |
| 1 | [0] | odd | 2 | 1 | 1/2 | 1/2 | 1 | q^1 | (0, 0) | 0 | L (conjugate) |
| 2 | [1] | odd | 2 | 1 | 1/2 | -1/2 | 0 | q^-1 | (0, 0) | 0 | L (conjugate) |
| 3 | [2] | odd | 1 | 3 | -1/3 | 0 | -1/3 | q^0 | (1/2, 1/3) | 0 | d^c (conjugate) |
| 4 | [3] | odd | 1 | 3 | -1/3 | 0 | -1/3 | q^0 | (-1/2, 1/3) | 0 | d^c (conjugate) |
| 5 | [4] | odd | 1 | 3 | -1/3 | 0 | -1/3 | q^0 | (0, -2/3) | 0 | d^c (conjugate) |
| 6 | [0, 1] | even | 1 | 1 | 1 | 0 | 1 | q^0 | (0, 0) | 0 | e^c |
| 7 | [0, 2] | even | 2 | 3 | 1/6 | 1/2 | 2/3 | q^1 | (1/2, 1/3) | 0 | Q |
| 8 | [0, 3] | even | 2 | 3 | 1/6 | 1/2 | 2/3 | q^1 | (-1/2, 1/3) | 0 | Q |
| 9 | [0, 4] | even | 2 | 3 | 1/6 | 1/2 | 2/3 | q^1 | (0, -2/3) | 0 | Q |
| 10 | [1, 2] | even | 2 | 3 | 1/6 | -1/2 | -1/3 | q^-1 | (1/2, 1/3) | 0 | Q |
| 11 | [1, 3] | even | 2 | 3 | 1/6 | -1/2 | -1/3 | q^-1 | (-1/2, 1/3) | 0 | Q |
| 12 | [1, 4] | even | 2 | 3 | 1/6 | -1/2 | -1/3 | q^-1 | (0, -2/3) | 0 | Q |
| 13 | [2, 3] | even | 1 | 3bar | -2/3 | 0 | -2/3 | q^0 | (0, 2/3) | 0 | u^c |
| 14 | [2, 4] | even | 1 | 3bar | -2/3 | 0 | -2/3 | q^0 | (1/2, -1/3) | 0 | u^c |
| 15 | [3, 4] | even | 1 | 3bar | -2/3 | 0 | -2/3 | q^0 | (-1/2, -1/3) | 0 | u^c |
| 16 | [0, 1, 2] | odd | 1 | 3 | 2/3 | 0 | 2/3 | q^0 | (1/2, 1/3) | 0 | u^c (conjugate) |
| 17 | [0, 1, 3] | odd | 1 | 3 | 2/3 | 0 | 2/3 | q^0 | (-1/2, 1/3) | 0 | u^c (conjugate) |
| 18 | [0, 1, 4] | odd | 1 | 3 | 2/3 | 0 | 2/3 | q^0 | (0, -2/3) | 0 | u^c (conjugate) |
| 19 | [0, 2, 3] | odd | 2 | 3bar | -1/6 | 1/2 | 1/3 | q^1 | (0, 2/3) | 0 | Q (conjugate) |
| 20 | [0, 2, 4] | odd | 2 | 3bar | -1/6 | 1/2 | 1/3 | q^1 | (1/2, -1/3) | 0 | Q (conjugate) |
| 21 | [0, 3, 4] | odd | 2 | 3bar | -1/6 | 1/2 | 1/3 | q^1 | (-1/2, -1/3) | 0 | Q (conjugate) |
| 22 | [1, 2, 3] | odd | 2 | 3bar | -1/6 | -1/2 | -2/3 | q^-1 | (0, 2/3) | 0 | Q (conjugate) |
| 23 | [1, 2, 4] | odd | 2 | 3bar | -1/6 | -1/2 | -2/3 | q^-1 | (1/2, -1/3) | 0 | Q (conjugate) |
| 24 | [1, 3, 4] | odd | 2 | 3bar | -1/6 | -1/2 | -2/3 | q^-1 | (-1/2, -1/3) | 0 | Q (conjugate) |
| 25 | [2, 3, 4] | odd | 1 | 1 | -1 | 0 | -1 | q^0 | (0, 0) | 0 | e^c (conjugate) |
| 26 | [0, 1, 2, 3] | even | 1 | 3bar | 1/3 | 0 | 1/3 | q^0 | (0, 2/3) | 0 | d^c |
| 27 | [0, 1, 2, 4] | even | 1 | 3bar | 1/3 | 0 | 1/3 | q^0 | (1/2, -1/3) | 0 | d^c |
| 28 | [0, 1, 3, 4] | even | 1 | 3bar | 1/3 | 0 | 1/3 | q^0 | (-1/2, -1/3) | 0 | d^c |
| 29 | [0, 2, 3, 4] | even | 2 | 1 | -1/2 | 1/2 | 0 | q^1 | (0, 0) | 0 | L |
| 30 | [1, 2, 3, 4] | even | 2 | 1 | -1/2 | -1/2 | -1 | q^-1 | (0, 0) | 0 | L |
| 31 | [0, 1, 2, 3, 4] | odd | 1 | 1 | 0 | 0 | 0 | q^0 | (0, 0) | 0 | nu^c (singlet) (conjugate) |

## The 11 distinct irreps, with weight diagrams

Multiplicity = how many times the irrep occurs among the 32 states. Weight diagram: SU(2) weights T₃ ∈ {±1/2} (doublet) or 0, times the SU(3) weights of 3 = {(+1/2,1/3), (−1/2,1/3), (0,−2/3)} or 3̄ = negatives. Sum of multiplicity × dimension = 32 (checked by QA).

| SU(2) | SU(3) | Y | charges Q | mult | central class (s,t) | in model as | Lean |
|---|---|---|---|---|---|---|---|
| 1 | 1 | 0 | 0 | 2 | (0,0) | ν^c, conjugate | `OddExteriorAnomalyFreedom` |
| 1 | 1 | +1 | +1 | 1 | (0,0) | e^c | `neutral_lepton_iff_six_yQ` |
| 1 | 1 | −1 | −1 | 1 | (0,0) | e^c conjugate | same, complement |
| 2 | 1 | −1/2 | 0, −1 | 1 | (1,0) | L | `yL_eq_neg_three_yQ` |
| 2 | 1 | +1/2 | +1, 0 | 1 | (1,0) | L conjugate | `yLodd_eq_neg_three_yQodd` |
| 2 | 3 | +1/6 | 2/3, −1/3 | 1 | (1,1) | Q | `yL_eq_neg_three_yQ` |
| 2 | 3̄ | −1/6 | 1/3, −2/3 | 1 | (1,2) | Q conjugate | complement |
| 1 | 3̄ | −2/3 | −2/3 | 1 | (0,2) | u^c | `slot_forced` (EightfoldWay) |
| 1 | 3 | +2/3 | +2/3 | 1 | (0,1) | u^c conjugate | complement |
| 1 | 3̄ | +1/3 | +1/3 | 1 | (0,2) | d^c | `slot_forced` |
| 1 | 3 | −1/3 | −1/3 | 1 | (0,1) | d^c conjugate | complement |

## Completeness statement (what "done" can mean here)

Let 𝒜(B) be the set of irreps of SU(3)×SU(2)×U(1)_Y with SU(2) dimension ≤ 2, SU(3) in {1,3,3̄}, whose central ℤ/6 character is trivial (so they descend to G = S(U(2)×U(3))) and whose electric charges all satisfy |Q| ≤ B.

* **Theorem W (B = 1), Derived given N34, N35–N37 and the hypercharge assignment.** 𝒜(1) = the set of irreps occurring in Λ(V ⊕ W\*). Lean: `window_complete`; Python: both scripts. Scope: finite check over 6Y ∈ [−24, 24].
* **Theorem F (faithfulness), Derived.** The 32 weights span the character lattice ℤ⁵/ℤ(1,1,1,1,1) of the maximal torus of S(U(2)×U(3)) (the singletons are weights), so Λ(V ⊕ W\*) is a faithful representation of G; by the standard Tannakian/Chevalley argument every irrep of G occurs in a tensor power. This is literature (Fulton–Harris, Rep. Theory §§15–16) and is not formalised here.
* **Not a theorem: "allowed = realised" without a window.** It is false (A1). So "we are done" cannot be a statement about all allowed characters. It can be the statement: *every ℤ/6‑allowed irrep with charge in the window occurs, and every state occurs in the model*; plus a ruling on whether the window is part of the model.
* **Central ℤ/6 content.** Each class (s,t) fixes Y mod 1 (Y ≡ −(j/3 + s/2) mod 1). That is the form of N42 as a central character (Reading). All six classes are occupied; the neutral-lepton input of N42 is then the statement that the class (1,0) contains a charge‑0 state.

## Where the anomalies go (placement, 2026-12-05)

Literature first. Sources: Tong, *Line operators in the Standard Model*, [arXiv:1705.01853](https://arxiv.org/abs/1705.01853) (the global form (SU(3)×SU(2)×U(1))/ℤ₆ = S(U(3)×U(2)), representations that descend are those with trivial central ℤ₆ character, and the choice of quotient is physical only through line operators); Georgi–Glashow SU(5) ([overview](https://en.wikipedia.org/wiki/Georgi%E2%80%93Glashow_model)): 24 → (8,1)₀ + (1,3)₀ + (1,1)₀ + (3,2)₋₅/₆ + (3̄,2)₊₅/₆; García-Etxebarria–Montero, [arXiv:1808.00009](https://arxiv.org/abs/1808.00009) (ν^c needed for the ℤ/16 count); charge quantisation survey [arXiv:2507.01777](https://arxiv.org/abs/2507.01777). Corpus: `HyperchargeZ16Count` / `weyl-fermion-count-mod-sixteen.md`, `OddExteriorAnomalyFreedom`, `Su3Su2U1Z6GroupAndCommutant`, `BaryonNumberSuperselection`, `OqSU2HaarYukawaAndPodlesHiggs`, `electron-higgs-conjugation`.

| # | Anomaly | Where it goes | Class | Evidence | What is still needed |
|---|---|---|---|---|---|
| A1a | Absent doublet irreps (2,3,−5/6), (2,3̄,+5/6) at |Q| ≤ 4/3 | They are the 12 **broken roots of sl₅**: 20 roots of sl₅ = 8 gluon + 2 SU(2) + 6 + 12 broken; the 12 have Y = ±5/6 and charges ±4/3, ±1/3, three each. Checked by QA (3 PASS lines). | (c) pointer to a symmetry: SU(5) ⊃ S(U(2)×U(3)) acts on Λ(V ⊕ W\*) and preserves the trivialisation of Λ⁵. | QA output; literature above | The model has V and W as separate objects (Λ²V ≅ 1, Λ³W ≅ 1), so SU(5) is not a symmetry of the model, only of the module Λ(5). Whether the 12 are absent *particles* is then the model's baryon-number superselection (`BaryonNumberSuperselection`, a Reading there). Owner call: is SU(5) a pointer or a symmetry? |
| A1b | Absent singlet irreps (3,1,−4/3), (3̄,1,+4/3) | Occur in the tensor square of the realised singlets (e.g. d^c-conjugate ⊗ e^c-conjugate). Checked by QA. | (b) not an anomaly of the table | Theorem F: every irrep of G is in a tensor power | none; "absent from Λ(5)" is not "absent from the representation ring" |
| A2 | Gauge adjoints | Adjoint of G = 8+3+1 inside sl₅ = End₀(Λ¹); carried by `Su3StructureConstants`, `Su2Generators`, `Su3Su2U1Z6GroupAndCommutant` (commutant is 1-dimensional, spanned by Y₀) | (a) gap in bookkeeping, not in content | corpus | one row set tying (8,1)₀, (1,3)₀, (1,1)₀ to those files; W, Z, H as torus links is a separate datum (N12, N15) |
| A3 | Higgs doublet vs L̄ | Characters do not carry spin or statistics; (2,1)₊₁/₂ in Λ(5) is the fermion L̄. The scalar H is placed by the torus link H = σ₀⁸ and the Podleś projector in `OqSU2HaarYukawaAndPodlesHiggs`. | (b) for the table; (a) for the model | corpus grep: no theorem found that H carries (2,1)₊₁/₂ | a theorem assigning the gauge character to the Higgs word, with the Y thread's sign convention (N37) |
| A4 | Two Y = 0 singlets | The odd one is the CPT conjugate, not a second state. The singlet itself is required: without ν^c the ℤ/16 count is 15, not 0 (`weyl-fermion-count-mod-sixteen`; García-Etxebarria–Montero). | (b) for the doubling; the ν^c itself is Derived given Spin-ℤ/4 | corpus + literature | Majorana versus Dirac mass is `appendix-standard-model/sm-params-neutrino.md`, N8 unknot; not a character question |
| A5 | Multiplicity, generations | `BringThreeGenerationsAndTauSatellite`; N5 even ladder versus old odd windings is flagged Conflict in the status report | (a), already tracked | status report 2026-12-05 | owner ruling on N5 versus odd windings |
| A6 | 3 versus 3̄ labelling | outer automorphism of SU(3); fixed by N37 | (b) | table | none |
| A7 | The 8 | dim su(3) = 8 is the colour adjoint (A2). dim H¹(Bring) = 2g = 8 is a different eight. No map between them is derived; `2026-07-12-octonion-recovery…` warns against reading 8 dims as octonions. | not placed | audits listed above | the owner's recalled item is still not located |

Summary of the placement: of seven anomalies, none is a state of Λ(5) failing to fit. Two are the same thing seen from the dual side (A1a, A2: the adjoint of sl₅ splits into the gauge algebra of G and 12 broken generators). That is the one place the table points at a possible new symmetry, SU(5) acting on V ⊕ W\*, which the model's separate V and W objects do not contain. It also lines up with the model's own statement that the weak mixing angle is the unification value 3/8.

## Literature results proved in Lean (`Sl5BrokenRoots.lean`, core Lean, `lean` direct exit 0, no `sorry`)

| Literature statement | Source | Lean theorem | Axioms |
|---|---|---|---|
| sl₅ has 24 generators: 20 roots + rank 4 | Georgi–Glashow | `sl5_dimension` | none |
| Of the 20 roots, 8 stay in S(U(2)×U(3)) (6 colour + 2 weak) and have Y = 0; 12 are broken | Georgi–Glashow, Tong | `gauge_roots_count`, `gauge_neutral`, `broken_count` | none |
| The 12 broken roots are the X, Y bosons: Y = ±5/6 | Georgi–Glashow | `broken_hypercharge` | none |
| Their electric charges are ±4/3 and ±1/3, three each | Georgi–Glashow | `broken_charges` | none |
| Any irrep that descends to (SU(3)×SU(2)×U(1))/ℤ₆ has 6Q ≡ −2t (mod 6): charge is quantised in thirds, with class fixed by triality, for **all** such irreps, no window | Tong, arXiv:1705.01853 | `charge_quantisation`, `three_Q_integral` | propext, Quot.sound |

These are statements about sl₅ acting on the module and about the quotient; they do not make SU(5) a symmetry of the model. Result: the literature facts behind A1a and A1 are now machine-checked, and the quantisation theorem is the window-free form of the ℤ/6 content.

## The eight

* **dim H¹(Bring surface) = 2g = 8**, genus 4, with S₅ acting. Sources: `docs/audits/2026-07-12-octonion-recovery-from-genus4-analysis.md` (8 = dim 𝕆, with the warning that "8 dims plus exceptional symmetry ⇒ octonions" is a seductive pattern), `2026-11-25-photon-jet-and-hearing-the-shape.md` (dim ker Δ₁ = 8, exact rank, not Lean), `2026-12-03-discussion-review.md` S13. `S5CharactersOnBringDeformations.lean` (`hochschild_invariants_of_base`) carries the S₅ character table (seven irreps) and counts Hochschild invariants 1, 2, 0, 0, 0.
* **dim su(3) = 8** is a different 8 (colour adjoint, `2026-11-22-g2-colour-strand-map.md`, `2026-12-01-gluon-meson-selection.md`).
* **Lead (reported by the q-Gamma thread, PR 11938; not independently verified here):** the Bring functional-equation files carry H¹(Γ₄,ℚ) ≅ ℚ⁸ and H¹(A₅,ℚ) = 0, group cohomology of the Bring group. This is a cohomological dimension equal to 2g = 8, and is the best current candidate for the owner's recalled "8". Pointer only; no map to the SM characters is derived.
* Neither feeds the completeness argument: the table uses only Λ(5) and the central ℤ/6. If the user's "eight invariants on SU(2)" is a third object (a functional-equation or cohomological-dimension statement), the lead above is the candidate. Confirm with the owner.

## What this table does not cover (so nobody reads it as covering them)

Flavour SU(3) multiplets (octet 8, decuplet 10: `decuplet_dim`, `adjoint_card_of_flavour_volume`), the S₅ representations of Bring's surface, Lorentz/spin content, and higher SU(2)/SU(3) reps (they occur in tensor powers by Theorem F). Each needs its own row set if the user wants them in the same list.

## QA verdict

QA verdict: see `computations/audits/character_completeness_qa.py` output (committed as `docs/audits/character-completeness-qa.out.txt`).

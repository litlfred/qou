# Round-trip blind audit, pass 24 (2026-12-22)

Bean `qou-da6d` (RT-3, epic `qou-ncxf`). Previous pass:
[pass 23](2026-12-22-roundtrip-blind-audit-pass23.md); method in
[pass 4](2026-12-19-roundtrip-blind-audit-pass4.md) §1.

This pass **records findings and fixes no block.** Fixes in §4 are owner
decisions.

## 1. Sample

`scripts/roundtrip-blind-sample.py 60 --offset 570`, minus the labels audited
in passes 1 to 23: the first **20** fresh packets. Population 881.
Cumulative: 485 of 881 audited.

## 2. Lean proof class (leg B)

| Class | Count | Blocks |
|---|---|---|
| G | 7 | P02, P04, P06, P07, P08, P10, P19 |
| A | 3 | P09, P11, P12 |
| T | 7 | P03, P13, P14, P15, P17, P18, P20 |
| W | 3 | P01, P05, P16 |

No `sorry`, `axiom` or `native_decide`.

## 3. Findings

"verified" = checked by hand in this session; "agent" = one blind leg's report.

| # | Label | B | Finding |
|---|---|---|---|
| P01 | prop:mirror-baseline-cancellation | W | The fourth conjunct is the hypothesis on f rewritten; "avg" and the functionals are undefined (agent). |
| P02 | thm:hyperelliptic-z5-classification | G | **Missing g ≥ 2 (verified):** "minimal genus" with hyperelliptic meaning only "has a degree-2 map to ℙ¹" admits ℙ¹ itself: z ↦ z² has involution z ↦ −z, which commutes with z ↦ ζ₅z. The statement needs g ≥ 2 (the usual definition). With that, minimality gives g = 2; the proof's "smallest admissible branch count" step relies on minimality and should say so (y² = x¹⁰ − 1, genus 4, also carries the action) (agent, leg C; checked). |
| P03 | prop:h2o-bond-angle-shift | T | "The sign of the shift is structural" overstates: it comes from the assumption b > 0 (agent). |
| P04 | prop:nucleon-block-spectral-coordinates | G | The H₃ quadratic relation is not stated, and item 2 depends on it (agent). |
| P05 | lem:group-like-quantum-stress | W | "Group-like" is defined without ε(ρ) = 1, so 0 qualifies; "Hopf-algebraic" with only a bialgebra assumed (agent). |
| P06 | prop:fivetwo-discriminant-vanishes | G | Discriminant identities check (agent, sympy); "the GGM curve" and disc(x) are undefined in the statement (agent). |
| P07 | prop:frobenius-gram-matrix | G | 6×6 Gram matrix, determinant and kernel check (agent, sympy); L± and the quadratic relation are not stated (agent). |
| P08 | thm:lepton-seifert-cutoff-and-boson-bar-plancherel-order | G | "Two boundary cycles": the closure has 3 Seifert circles and 2 components (agent). M_{2n} undefined (agent). |
| P09 | prop:habiro-tail-archimedean-action | A | A₀ = π²/5 checks (agent). For real q ≠ 1 the series S(q) diverges, so item 1 is a formal identity only; Li2 is a structure field, not Mathlib's dilogarithm (agent). |
| P10 | prop:t-beta-markov-frobenius-collapse-convention-d | G | Uses q > 1 without stating it; "convention D" undefined in the statement (agent). |
| P11 | prop:spin-involution-lp-dual-invariance | A | "The optimal dual variable y₀*" assumes a unique dual optimum (agent, legs C, D). |
| P12 | thm:ew-triplet-charge-spin-from-involution | A | 2s(c) is fixed by the postulated sector assignment, so the result restates it (agent, legs A, D). "Markov-trace value" should be the ordinary block trace (agent). |
| P13 | prop:q-beta-cos-resummation | T | **False side claim (verified):** with z(q) = q³/(q² + 1), z(q⁻¹) = z(q) iff q⁴ = 1, so q = −1 also gives equality; "z(q⁻¹) ≠ z(q) whenever q ≠ 1" needs q > 0. The dressing factor is selected against CODATA at the proton-anchored q₀, an empirical choice (agent). |
| P14 | prop:ice-pauling-residual | T | A bare arithmetic fact with no link to the model in the Lean (agent). |
| P15 | cor:interface-never-realises-isospin-weight | T | h ≥ 0 is unstated; the percentages refer to an unnamed q (agent). |
| P16 | thm:kuperberg-a2-spider-coend-and-qcd-scale-bridge | W | Identities check (agent, sympy); "on every deformed spacetime patch" is physical reading only (agent). |
| P17 | prop:color-spacetime-s5-factorization | T | Items 1–2 are facts about S₂ × S₃ ⊂ S₅ on coordinates; the knot framing overstates (agent). |
| P18 | prop:jet-prolongation | T | **Wrong reason (verified):** "O(TG) has no nonzero integral, since TG contains the vector group Lie(G)" is insufficient: SL₂ contains 𝔾_a and is reductive, with a nonzero invariant integral (in characteristic 0). Sym(Ω¹) = O(TG) needs G smooth (agent). |
| P19 | prop:categorical-self-duality | G | ∫F∧F = ⟨F, ⋆F⟩ and the class-dependence of the topological term are not justified (agent). |
| P20 | prop:frakD-energy-decomposition | T | Even/odd decomposition in characteristic ≠ 2; "order-2 ring endomorphism" should be "involutive automorphism" (agent). |

## 4. Owner decisions surfaced

1. **P02**: add g ≥ 2 to the statement and say the proof uses minimality.
2. **P13**: restrict "z(q⁻¹) ≠ z(q) for q ≠ 1" to q > 0.
3. **P18**: replace the vector-group reason.
4. **P01, P03, P12, P13, P14, P15, P17, P20**: tautological or
   field-carried; candidates for the same hand check and marking.

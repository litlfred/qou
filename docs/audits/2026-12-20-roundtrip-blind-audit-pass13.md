# Round-trip blind audit, pass 13 (2026-12-20)

Bean `qou-da6d` (RT-3, epic `qou-ncxf`). Previous pass:
[pass 12](2026-12-19-roundtrip-blind-audit-pass12.md); method in
[pass 4](2026-12-19-roundtrip-blind-audit-pass4.md) §1.

This pass **records findings and fixes no block.** Restatements, kind changes
and disclosures in §4 are owner decisions.

## 1. Sample

`scripts/roundtrip-blind-sample.py 40 --offset 230` (population 849, sampler
with the PR #16054 fixes), minus the 247 labels audited in passes 1 to 12: the
first **20** (P01 to P20). Cumulative: 267 of 849.

Packet defects (sampler, not block): P06's statement was split across the
statement/proof markers, so leg A could not read it; P13's context was cut off by
the length limit; P17's context declares `inductive QuarkType` twice
(extraction artefact); P10's context defines `lagrangeResolvent`/`cyclicPerm`
over ℂ while the statement uses `lagrangeResolventTransform`/`cyclicShift` over
a general ring.

Legs C and D were told the photon ruling (fourth term σ₀σ₁⁻¹) and to flag
convention-C Markov parameters. Both screens came back clean: no item uses the
photon element, and every pinned Markov parameter is z = q³/(q²+1) (P01, P14,
P17). No measured value appears inside a proof; P01's statement names an
instance built on a tabulated binding energy (see P01).

## 2. Lean proof class (leg B)

| Class | Count | Blocks |
|---|---|---|
| G | 14 | all others |
| A | 2 | P05, P20 |
| T | 1 | P03 |
| W | 3 | P01, P14, P19 |

No `sorry`, `axiom`, `native_decide` or explicit `Classical` in any proof;
`decide` only in P02, for small `Finset` facts. Leg B noted that P09's
conjuncts 2 and 4 (`Nonempty L.tower.Exact` from `L.towerExact`) may be
structure-field projections (not checked).

## 3. Per-block findings

**verified** = checked against the files by this session; **agent** = blind-leg
finding not yet checked by hand.

| # | Label | Lean | Findings |
|---|---|---|---|
| P01 | prop:rigid-monoidal-structural-gap-invariance | W | The Lean content is `markovTrace_convention_unique` restated pointwise; `Φ`, `M` and `regularizer` do no work (agent). "Operator-volume convention" and "regularizer" are undefined, so once trace uniqueness is granted the invariance is a tautology (agent). The statement names the instance Δ_cat = B − m_eρ\|τ(β)\| with "B a tabulated binding energy" (verified): a measured quantity in the statement of a structural result, though not a proof premise. |
| P02 | prop:cl3-zeta5-orbit-sum-identity | G | Identity correct (agent). The proof uses the Li₃ distribution relation without citation, asserts the regulator-image span and "no closed form known" without proof, and carries a 50-digit numerical value inside the proof block (agent). |
| P03 | prop:confinement-level-unique | T | `Nat.le_antisymm` on the `level_min`/`level_valid` fields (verified): a least element is unique. The text says no more than this, so the label is honest. |
| P04 | prop:hoefsmit-seminormal-form | G | Real construction via `Hecke.lift` (agent). The narrative's braid-relation step states only coefficient differences; c₁ := 0 is not checked against the formula; invertibility of q^{2k} − 1 sits in a remark (agent). |
| P05 | lem:qou-exists-axiom-3 | A | The conclusion is hypothesis `hc` applied to `e` (verified). The prose claim that the level-k replacement Rep_k(ĝ) absorbs the anomaly is unproved; "Axiom 3" is stated as an implication (agent). |
| P06 | prop:descent-eigenspaces | G | Range ⊕ kernel of an idempotent (agent). Reads boson/fermion classes into an algebraic splitting; "longitudinal/ladder modes", "curvature" undefined in the block (agent). |
| P07 | prop:trace-ratio-observable | G | Lean proves the finite-product truncation; `q`, `hq` unused (agent). The headline \|𝓜_q\|² ∝ \|s_q\|²·(ratio)² is a postulate, which the proof says, but the opening paragraph states it as fact (agent). |
| P08 | prop:qbeta-c8-c10-silver-rationals | G | Rational arithmetic at q = 1+√2 only; c₃ = −2 is an input and the c₃^i b^{2j} ansatz for c₈–c₁₀ is evaluated, not derived (agent; the proof says both). |
| P09 | prop:kron-tower-resistance | G | Aggregator of cited lemmas (agent). The monotone directions in item 3 are not stated; rational conductances are assumed silently (agent). |
| P10 | prop:lagrange-resolvent-transform | G | Correct (agent). "Hermitian quadric" names a complex-bilinear form; the "pair conjugate modes" claim holds only in degree 2; primitivity of ζ and invertibility of 2, 3, √5 are implicit (agent). |
| P11 | prop:sorting-color-energy | G | Lean proves the Hecke spectral idempotents; the context's `sorting_color_energy` and `inversionCount` are unused (agent). The .md identifies im e₊ = Sym², im e₋ = Λ² without an R-matrix, and assigns one crossing per transposition after showing no algebra element performs the swap (agent). |
| P12 | prop:bar-apply-transfer | G | "P continuous" for a Prop-valued predicate makes the positive half trivial (agent). The "Use" paragraph inside the proof asserts Δ(𝓔_q) < 0 for all q > 0 with no proof (agent). |
| P13 | thm:maximal-torus-kms-csco-and-sl3-modular | G | The statement says End_R(Rⁿ ⊗ Rⁿ) has "rank n²" (verified); it is free of rank n⁴, so the deficit 2n² − (2 + n(n+1)) has no stated source. The Lean proves the polynomial identity and the integer inequalities `2n² ≤ 2 + n(n+1) ↔ n = 2` (verified), which is much less than the theorem's KMS/CSCO/sl₃ content; most of item 2 rests on "direct expansion verifies" (agent). |
| P14 | thm:half-twist-dihedral-framing-and-pion-sphere-ladder | W | Conjuncts are consequences of assumed `HalfTwistRibbonDatum` fields or of hypothesised polynomial relations among m_N, m_π, a_K2, …; the `FermiSpacing` clause unpacks an instance; the E_oct clause cancels by (Z+1)+N = Z+(N+1) (agent). Item 4 depends on conjectures, so the result is conditional; physical labels exceed the ring algebra (agent). |
| P15 | prop:shell-filling-exchange | G | Clean; conditional on cited conjectures and says so (agent). |
| P16 | prop:frobenius-positivity-filter | G | Counts sign patterns, not channel configurations; never combines the parent and daughter conditions; "Frobenius-positive" undefined in the block (agent). |
| P17 | prop:pn-averaging-uniqueness | G | Correct under convention D (agent). Uniqueness holds only among constant c (c = ½ + g with ḡ = −g also works); the Bring "derivation chain" in the narrative is asserted (agent). |
| P18 | prop:reeb-beltrami-regular-flow | G | Computations correct (agent). L_Def, L_H, L_B and the orientation behind ⋆(θ¹∧θ²) = θ³ are used without being stated (agent). |
| P19 | prop:higgs-singlet-adjoint-channels | W | The statement sets "the loop value d = −[2]" and e = q − σ (verified), while item 2 and the Lean prove e² = (q + q⁻¹)e (verified): the loop the proof closes has value +[2]. One of the two signs, or the convention linking them, must be named. e is called an element of V ⊗ V* while σ acts on V ⊗ V; the three charge pieces and their quantum dimensions are never set up (agent). |
| P20 | cor:lr-tensor-character-bridge | A | The conclusion is class field `tensorChar_eq_multiplicitySum` regrouped (verified). `iteratedLR` is a degenerate stand-in and the class has an all-zero model (agent). The boxed statement has no semisimplicity hypothesis, so it fails at roots of unity as written (agent). |

## 4. Owner decisions surfaced

1. **P19**: name the loop-value convention, or change d = −[2] to agree with e² = [2]e.
2. **P13**: "rank n²" for End_R(Rⁿ ⊗ Rⁿ) is n⁴; restate the deficit count, and the Lean covers only the integer inequalities.
3. **P01**: the Δ_cat instance puts a tabulated binding energy in a structural statement; move it to a remark or keep it.
4. **P20**: the corollary rests on a class field with a degenerate `iteratedLR`; relabel as conditional, and add a genericity hypothesis.
5. **P14**: the bundle is identities under assumed relations and conjectures; relabel as conditional or split it.
6. **P07**: the headline proportionality is a postulate; move "postulate" into the statement.

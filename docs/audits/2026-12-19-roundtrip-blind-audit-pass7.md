# Round-trip blind audit, pass 7 (2026-12-19)

Bean `qou-da6d` (RT-3, epic `qou-ncxf`). Previous pass:
[pass 6](2026-12-19-roundtrip-blind-audit-pass6.md); method in
[pass 4](2026-12-19-roundtrip-blind-audit-pass4.md) §1.

This pass **records findings and fixes no block.** Restatements, kind changes
and disclosures in §4 are owner decisions.

## 1. Sample

`scripts/roundtrip-blind-sample.py 30 --offset 90` (population 849), minus the
128 labels audited in passes 1 to 6: **19** blocks (P01 to P19). One label was
skipped as `decl-not-found`: `prop:seniority-alpha-preformation-and-qalpha-split`
(a `lean.ref` defect of the `qou-5d0x` class).

### Packet limitation (new sampler defect, not fixed here)

- **P09:** a theorem whose proof is a structure instance (`... where` followed
  by field definitions) has no top-level `:=`, so the splitter cut at the first
  field's `:=` and leg A saw `where hbar_unit` (verified). The splitter should
  also cut at a trailing `where`.

## 2. Lean proof class (leg B)

| Class | Blocks |
|---|---|
| G | P02, P03, P05, P06, P10, P16, P19 |
| A | P14 (`hA`, `hB`, `hC`), P15 (`hphysical`), P17 (`PolarMean` law field) |
| T | P07 |
| W | P01, P04, P08, P09, P11, P12, P13, P18 |

Unused classes in context: P04, P05, P08, P11, P13. Most proofs call lemmas not
in the packet.

## 3. Per-block findings

**verified** = checked against the files by this session; **agent** = blind-leg
finding not yet checked by hand.

| # | Label | Lean | Findings |
|---|---|---|---|
| P01 | prop:mtower-q-base | W | Geometric-series sums and one rational identity; needs \|q\| > 1 stated (agent). |
| P02 | prop:q-cell-fcc-deficit-closed-form | G | `qInt2Sq q` is defined as `q² + q⁻²` (`QOU/Core/QTetFccDeficitClosedForm.lean:41`), which is [2]² − 2, not [2]²; the identity `qInt2Sq = qInt3 − 1` is correct, the name is not (verified). Eight bundled conjuncts including a polynomial identity in x (agent). |
| P03 | prop:colour-weighted-channel-collapse | G | Short linear derivation; σ⁻¹ = σ − h used before it is stated; needs A faithful (agent). |
| P04 | prop:otsuka-monopole-tensor-iron-peak | W | Elementary facts under nuclear names. Narrative item 3: the cleared isospin excess is N − Z, but strict maximality at N = Z needs \|N − Z\| (with N − Z = −1 the sign flips); item 4 uses the empirical spin-orbit filling order; value table lists (6,0) twice (agent). |
| P05 | thm:yukawa-resolvent-formfactor-a3-coulomb-shape | G | Narrative item 3: uniqueness assumes F_k(0) = 0 then takes F₁ = 1, an index error; R must contain ℚ (agent). |
| P06 | prop:beta-stability | G | Lean is generic completing the square. Narrative hypothesis (H) is the semi-empirical mass formula; omits the n–p mass term and integrality of Z; 𝔪_𝔢 in MeV inside the claim (agent). |
| P07 | prop:quantum-plane-module-algebra | T | Conclusions read off the fields of `planeRep`; only the twisted Leibniz rules are new; formulas for E, F not given in the narrative (agent). |
| P08 | prop:qou-canonical-action | W | Trace expansion under the name "action"; narrative needs a pivotal category for a cyclic trace; statement gives two displays of 𝔖_q and is closer to a definition (agent). |
| P09 | prop:muon-cone-bloch-mass | W | The relation follows from defining the cone series through (1 − p)⁻²; proof shown above makes that explicit (verified); ℤ[[p]][p⁻¹] should be R[[p]][p⁻¹] (agent). |
| P10 | prop:tower-geometric-lower-bound | G | w_std(k) ≥ (√2)ᵏ/30 checked step by step by leg C; classical vs q-deformed Plancherel not stated (agent). |
| P11 | prop:confinement-nf-partial-proof | W | The final conjunct is trivial: with the gap equal to 0, `\|δResid\| ≤ gap` forces δResid = 0 for any reals (verified). Legs A and D call the existence of an optimum without a boundedness hypothesis suspicious; the file is sorry-free, so it holds for the file's definitions, which this pass did not open (agent). The narrative's multiplicative Markov-trace factorisation is asserted (agent). |
| P12 | prop:jet-filtration-binding-extensive | W | Monotone growth of a sum of nonnegative terms, presented as extensivity in A; A names both the cutoff and the nucleon count (agent). |
| P13 | prop:kutzelnigg-hybridization-and-zero-fit-lvap | W | Elementary order facts; narrative item 3 ends in an incoherent fragment and "Bring–Schwinger cubics" are undefined (agent). |
| P14 | prop:fivetwo-level-seven-ladder | A | Five-term relations assumed as hypotheses; certificate misprinted (7T₁ should read 7T₁ − 17L₁) (agent). |
| P15 | thm:geometry-of-incompleteness | A | The conclusion is `∃ d, Inaccessible FormallyProvable d`; it never names `boundaryDatum`, so it is weaker than the intended `Inaccessible FormallyProvable boundaryDatum`. The proof's witness is `boundaryDatum`, so the stronger form is available (verified). |
| P16 | prop:tetrahedral-hbond-directions | G | Sound; ice geometry stated as a premise inside the claim (agent). |
| P17 | prop:bohr-wheeler-quadrupole-shape-factors | A | Arithmetic through an assumed `PolarMean` field; E_C half is cited, not derived (agent). |
| P18 | prop:germ-commutator-q-curvature | W | Hypotheses `hσ₁`, `hσ₂` make the curvature claim hold by definition; the other conjunct is [1+a, 1+b] = [a, b] (agent). |
| P19 | prop:faddeev-phib-uniqueness | G | Narrative: hypothesis (i) with Liouville already forces the result, so the difference equations are unused; ‖·‖ undefined; t = ln q₀ brings a measured value into the parameter (agent). |

## 4. Owner decisions raised (not applied)

1. **P15:** strengthen the conclusion to name `boundaryDatum` (the proof
   already supplies it).
2. **P11:** drop or restate the shift-decomposition conjunct, which is trivial
   once the gap is 0.
3. **P02:** rename `qInt2Sq` (it is [2]² − 2).
4. **W blocks P01, P04, P08, P09, P12, P13, P18:** restate the Lean to the
   `.md`, narrow the `.md`, or split.
5. **Narrative errors:** P04 sign of the isospin excess, P05 index, P14
   certificate misprint.

## 5. Running total

Passes 1 to 7 have audited **147** of 849 eligible blocks. Next draw: offset 120.

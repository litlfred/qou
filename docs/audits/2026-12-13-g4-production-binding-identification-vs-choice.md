# G4 production binding: identification fields versus choice fields (2026-12-13)

Thread "Close mass-tower and nuclear named choices". Group G4 of
`docs/audits/2026-12-13-derived-vs-conditional-audit.md` §6. Owner rulings 2026-12-13: pursue
Conditional to Derived; distinguish a Conditional premise from an identification (a term
definition, not a Lean-provable assertion). Preregistration for the new result:
`computations/probes/g4_charge_symmetry/PREREGISTRATION.md`.

## Literature

- Jimbo, Lett. Math. Phys. 11 (1986) 247–252 (`jimbo1986`): the image of `H_n(q)` on
  `(ℂ²)^{⊗n}` commutes with `U_q(sl₂)`.
- Henley–Miller; Miller, Nefkens, Šlaus, Phys. Rep. 194 (1990) 1: charge symmetry is the strong
  interaction commuting with the isospin reflection. Okamoto–Nolen–Schiffer: measured breaking of
  about 10 % of the ³He–³H difference (comparison only).
- Earlier corpus attempts on the same classes: `2026-12-07-port-cap-spectral-measure.md`,
  `2026-12-04-nuclear-binding-conjecture-tests.md`, `2026-12-03-edge-isospin-channels.md`.

## 1. Field-level split

"Identification" = a field that says a model quantity *is* a closed form (a term definition; no
proof can discharge it, it becomes a `def`). "Choice" = a field that selects among alternatives
the corpus does not decide.

| Class (file) | Field | Kind | Status |
|---|---|---|---|
| `ThreeStrandPortCap` (ProductionBindingHypotheses) | `share_eq : share d = cap3Strand d` | identification (production share := ground-state occupancy) | derived from P1–P3 (`threeStrandPortCap_of_placement`); P1–P3 satisfiable (`cap3Strand_placement`) |
| `SymmetricSaturatedStrandPlacement` P1 | one pair per bond | rests on the identification "⁴He = K₄ uses all six ports" | `bond_uses_one_pair` |
| same, P2 | saturation | selection rule: energy minimisation (owner ruling 2026-11-22) | `groundState_iff` |
| same, P3 | permutation invariance | choice: bond-independent pair energy | `permInvariant_of_card` |
| `LinearSpectralMeasure` | `pair_eq` | identification; its argument `q⁻¹` is derived (Dirac law), its prefactor needs the energy unit `I₀²` | unit = the E₀ choice (U-1 Reading); not derivable here |
| `BondShareIsContactCount` | `share d = s` | choice (constant share) | competing rule |
| `BulkBondPortHalving` | `2·p_bulk = p_K₄` | choice ("nothing in the corpus supplies it") | competing rule |
| `OneCellEdgeShareRule` | `z_D` if ≤ 1 cell, `half` if ≥ 2 | choice | competing rule |
| `EdgeShareIsMarkovPowerOfCells` (+Uncapped) | `share = z_D^{min(1, nTri/nEdges)}` | choice (a shape, not a value) | competing rule |
| `PerNucleonPortBudget` | `edge = min(cap(d), cap(d'))` | choice, singled out by maximality (`min_rule_maximal`) | competing rule |
| `ShellTerm` | `range_eq : range = λ/2` | choice (half the bond range) | open |
| same | `spinOrbit_eq_class` | identification (defers to `RadialSpinOrbitReductionHypothesis` = N43) | N43 |
| same | `binding_eq` | identification (binding := placement + shell) | definition |
| `StrongChargeSymmetric` (MirrorPlacementSymmetry) | `symm` | **derived** for weight-space readouts (§2) | new |
| `StrongChargeSymmetryK3` (NineStrandConditionalDischarge) | `χpp = χnn` | **derived** for pair readouts (§2) | new |

The five bond-share classes (C2) are one question: which share rule. None is derived; they are
alternatives and should become one `BondShareRule` choice with the others as comparison columns.

## 2. New result: charge symmetry from the weight-space mirror

Files: `QOU/Nuclear/StrongChargeSymmetryFromWeightMirror.lean`,
`QOU/Nuclear/StrongChargeSymmetryK3FromWeightMirror.lean`.

- `strongReadout t s z n := weightSpaceTrace (t (z+n)) (s (z+n)) (z − n)`.
- `strongReadout_symm`, instance `strongChargeSymmetric_readout`: the readout satisfies
  `StrongChargeSymmetric`.
- `strongReadout_eq_mirrorSym`: a readout agreeing with a placement evaluator on `z ≤ n` equals
  `mirrorSym S`.
- `pairReadout_pp_eq_nn`, instance `strongChargeSymmetryK3_pairReadout`: `χpp = χnn` for pair
  readouts.

Checks: `lean -DautoImplicit=false -s 65536`, exit 0 on both files (cones built lean-direct with
`scripts/lean-direct-cone.sh`); `#print axioms` on all five: `propext, Classical.choice,
Quot.sound`. No `sorry`, no measured value.

**What this does and does not establish.** The premise is no longer a choice: any strong part
that is a weight-space readout of an `H_n(q)` word in the Jimbo representation is charge
symmetric. What remains is (a) an identification, that the model's strong part *is* such a
readout (a term definition of the model, of the kind the owner asked to separate), and (b) the
block form `1 ⊗ M`, cited from Jimbo 1986 and checked numerically in the edge-isospin probe, not
formalised. The production placement evaluator is not a readout: it fills a preferred sublattice
with protons first (⁴⁰Ar / ⁴⁰Ti strong parts differ). So the defect is in that evaluator, and the
mirror rule `mirrorSym` is what a readout forces once one fixes which side the evaluator is right
on. That side (`z ≤ n`) remains a named choice; its effect on rows is the ⁴⁰Ar/⁴⁰Ti-type
difference, not a scale.

The measured charge-symmetry breaking (Okamoto–Nolen–Schiffer) is outside the strong readout by
construction; in this model it has to come from the Coulomb and n–p mass terms.

## 3. Register and label consequences (owner card, nothing changed here)

1. Rows resting only on `StrongChargeSymmetric` / `StrongChargeSymmetryK3` (the mirror-rule rows
   and the tritium `Q_β` row via `fifteen_strand_tritium_qbeta_reduction`) could move from
   "Conditional on charge symmetry" to "Derived given the readout identification", with the
   neutron-rich-side choice named. The tritium row is in G3 and still has its other premises.
2. `ThreeStrandPortCap` could become a `def` (the share is the ground-state occupancy) with the
   K₄ reading and bond-independent energy recorded as identification and choice.
3. The five share rules become one `BondShareRule` choice (C2).
4. `LinearSpectralMeasure` stays blocked on the energy unit, which is the E₀ question.
5. `ShellTerm`: its real choices are the half range and N43.

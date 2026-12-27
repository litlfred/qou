# The electroweak triplet from explicit premises (bean qou-odi6, 2026-12-26)

Thread "Derive electroweak hypercharge and Higgs", branch
`claude/odi6-triplet-instance-2026-12-26`. Bean qou-odi6 ("SM gap: instance of
EWHiggsTorusLinkTriplet, and the weak carrier reading").

## Question

The block `ident:electroweak-higgs-torus-link-triplet` formalises the identification
`W ↔ T(2,4)`, `Z ↔ T(2,6)`, `H ↔ T(2,8)` as three classes with no instance: C1
`EWSelectionPrinciple`, C_sector `EWSectorAssignment`, and the top node
`EWHiggsTorusLinkTriplet` (C2 `EWSectorEnumeration` hangs off C1). The bean asks for a
derivation of the genus budget and of C_sector, and then an instance.

1. Do the genus budget and C_sector follow from what is on main, in particular the
   2026-12-20 N12 restatement (unique maximiser of the even-twist trace)?
2. If yes, build the instance. If no, name the residual premise and prove the reduction.

## Verdict

**Reduced, not derived.** The instance is built *conditionally*: sorry-free constructors
produce all four classes (C1, C2, C_sector, top node) from two premise structures whose
fields are the restated N12 row, the mass-map reading, and the quartic inequality tied to
F4. No unconditional instance is declared. The genus budget is not derived: its total `6`
and the window `g ≤ 3` are still premises. Its initial-segment half is now derived.

## Literature and corpus

- Seifert genus of `T(2, 2k)` is `k − 1`. Classical; Rolfsen, *Knots and Links*
  (1976), and the Seifert algorithm on the closed braid `σ^{2k}`.
- On two strands the Hecke relation `σ² = (q − q⁻¹)σ + 1` makes `σ²` satisfy
  `X² = (q² + q⁻²)X − 1`, so any linear trace of `σ^{2k}` obeys a three-term
  (Chebyshev/Lucas) recurrence. Jones, Ann. of Math. 126 (1987) 335–388. Convexity of
  such sequences when the root ratio is real is elementary.
- Tree-level masses `4m_W² = g²v²`, `4m_Z² = (g² + g′²)v²`, `m_H² = 2λv²`, so
  `m_W = m_Z cos θ_W` (Weinberg 1967). `m_Z < m_H` is not a consequence of the gauge
  structure. It is a statement about the free quartic (Peskin–Schroeder, ch. 20). The
  N12 swap test (`docs/audits/2026-12-15-n12-higgs-slot-swap-test.md`) found the same.
- Corpus checked before the verdict (corpus-grep-checklist):
  - owner rulings 2026-12-13 (W = σ₁⁴ forced; C1 + C2 reduce to the genus budget),
    2026-12-15 (Higgs slot independent of every proved result), 2026-12-19 (H/B bar
    split derived, `MathlibExt/BarParityCoupling.lean`; H/Z ordering collapsed into the
    quartic premise, `MathlibExt/HiggsZOrdering.lean`), 2026-12-20 (N12 restated as an
    action maximiser; "what stays chosen is the count three and that carriers maximise
    the action"), and 2026-12-24 (N12 narrowed);
  - Lean: `EWEulerBudget`, `EWGenusBudgetCandidates`, `EWQuotientFibreTilingN12`,
    `EWBringDifferentialsExact`, `EWCarrierLadder`, `WeakCarrierComponents`,
    `ElectroweakSectorCanonicalCriteriaN12`, `InvolutionBridgeN12`,
    `knots-particles-confinement/even-twist-action-convexity.lean`
    (`ew_triple_unique_maximiser`);
  - audits `2026-12-13-ew-genus-budget.md`, `2026-12-15-n12-higgs-slot-swap-test.md`,
    `2026-12-19-n12-hb-split-derived.md`,
    `2026-12-24-attack-n12-partition-uniqueness-and-parity.md`.
  - No file on main defines an instance of, or a constructor for, any of the four
    classes (grep `EWSectorAssignment`, `EWSelectionPrinciple`: only the sibling and two
    audits).

## Result (Lean, sorry-free, Mathlib only)

`folio/quantum-observable-universe/lean/QOU/StandardModel/EWHiggsTorusLinkTripletReduction.lean`,
namespace `QOU.StandardModel.EWTripletReduction`, imported in `lean/QOU.lean`. It works over
commutative rings and strictly ordered commutative rings, with no division, `Matrix`,
`LinearMap`, or `sorry`. Axioms: `propext`, `Classical.choice`, `Quot.sound` (checked with
`#print axioms` on `SelectionPremises.genera`, `SlotPremises.slots_forced`,
`one_one_four_beats`, and both witnesses).

### Selection (genus triple)

The trace is any sequence `f` with `f(k+2) + f(k) = (d² − 2) f(k+1)`, where `d = q + q⁻¹`
(`loop_value_sq`). Real `q > 1` is `d² > 4`. The file does not use `even_twist_triple_excess`,
which takes a `LinearMap` trace. This sequence form says the same thing without one.

| Lean | Statement |
|---|---|
| `second_difference` | `f(k+2) + f(k) − 2f(k+1) = (d² − 4) f(k+1)` |
| `triple_excess` | `T₁₂₃ − T₂₂₂ = (d² − 4) f 3` |
| `saturating_excess` | `T₁₁₄ − T₁₂₃ = (d² − 4)(f 3 + f 4)` |
| `admissible_cases` | `Admissible` (sorted, `1 ≤ g ≤ 3`, total `6`) ⇒ `(1,2,3)` or `(2,2,2)` |
| `triple_of_maximiser` | a maximiser over admissible triples is `(1,2,3)` |
| `maximiser_exists` | `(1,2,3)` is a maximiser |
| `two_two_two_admissible` | maximality is needed |
| `one_one_four_beats` | the window `g ≤ 3` is needed: without it, `(1,1,4)` wins |
| `SelectionPremises.carrier_iff` | C2, both inclusions |
| `SelectionPremises.window`, `carrier_two` | C1's fields |
| `SelectionPremises.genus_set` | genera = `Icc 1 3`, total `6` (the initial-segment half of `EWEulerBudget`'s budget, derived) |
| `lucasTrace_premises` | integer witness `d = 3`, `f = 2, 7, 47, 322, …` (the trace `q^{2k} + q^{−2k}`) |

### Sector (slot map)

`SlotPremises` gives an injective `slot : Boson → {2,3,4}`, the tree masses,
`g′ ≠ 0`, `g² + g′² < 8λ`, and `mass_mono` (mass increases with the twist; the proved
ladder `2P₂ < 2P₃ < 2P₄` of `EWCarrierLadder` has this shape).

| Lean | Statement |
|---|---|
| `SlotPremises.w_lt_z` | `g′ ≠ 0 ⇒ m_W < m_Z` |
| `SlotPremises.z_lt_h` | `g² + g′² < 8λ ⇒ m_Z < m_H` |
| `SlotPremises.slots_forced` | `slot W = 2`, `slot Z = 3`, `slot H = 4` |
| `slotPremises_witness` | integer consistency check `(g, g′, v, λ) = (6, 8, 1, 18)`, masses `(3, 5, 6)`; these are not physical values |

### Constructors (block sibling)

Appended to `knots-particles-confinement/electroweak-higgs-torus-link-triplet.lean`.
No existing statement changed. The sibling now imports the module above.

- `selectionOfPremises : SelectionPremises R → EWSelectionPrinciple`. `isCarrier k` is
  "`k − 1` is one of the three genera", not a hand-picked set.
- `enumerationOfPremises : … → EWSectorEnumeration` (C2, both inclusions).
- `sectorOfPremises : SlotPremises R → EWSectorAssignment`. The singlet is the slot of
  the scalar `H`, and the charged member is the slot of `W`. Every field follows from
  `slots_forced`.
- `tripletOfPremises S P : EWHiggsTorusLinkTriplet`. Crossings are `2 · slot b`, derived
  rather than set to `(4, 6, 8)` by hand.

## Assumption count, before → after

Before (main): the top node rests on two primary classes, both without an instance.
That is 8 postulated Prop fields: C1 `subSaturating`, `carrier_realised`, and C_sector
`higgs_singlet`, `w_doublet`, `z_doublet`, `w_charged` (the documented *free label*),
`z_neutral`, `higgs_neutral`. C2's reverse inclusion is a 9th, dependent conjecture. On
the reduction route of 2026-12-13, C1 + C2 come from the genus budget, which has two
halves (initial segment, total 6).

After: every one of those fields is a theorem of the premise structures. The premises left
are these:

| Premise | Status |
|---|---|
| three carriers (count) | N12, still chosen (owner row 2026-12-20) |
| carriers maximise the total even-twist trace | N12, still chosen (owner row 2026-12-20) |
| each genus `1 ≤ g ≤ 3` (nontrivial, sub-saturating) | domain of the restated N12; `one_one_four_beats` shows it is needed |
| total genus `= −χ(Σ₄) = 6` | domain of the restated N12; not derived (see below) |
| trace data: recurrence, `d² > 4`, `f 3 > 0` | proved properties of the Hecke trace at real `q > 1`, entered as hypotheses |
| mass increases with the twist (`mass_mono`) | N12 mass-map reading |
| `g′ ≠ 0` | structural (non-zero hypercharge coupling) |
| `g² + g′² < 8λ` | the quartic premise (F4 / 2026-12-19 ruling) |
| H is the scalar, W the charged vector (dictionary) | particle data; spin ⇒ sector is `thm:ew-triplet-charge-spin-from-involution` |

**Removed (now theorems):** C1 `carrier_realised`; C2's reverse inclusion; the
initial-segment half of the genus budget; all six C_sector fields, including the free label
`w_charged` (from `g′ ≠ 0`) and the Z/H slot (from the quartic inequality). That is 8 of the
9 lattice fields, plus the initial-segment premise. C1 `subSaturating` is not removed: it is
restated as the domain premise `g ≤ 3` and is not derived.

**Not fewer premises in raw count.** The six C_sector fields become three QOU-level premises
(mass map, `g′ ≠ 0`, quartic) plus dictionary data. The selection side trades
{initial segment, total} for {count three, maximality, `g ≤ 3`, total}. The gain is that
every premise is now named, small and separately necessary, and that each class field is
derived from them. The raw number of hypotheses does not go down.

## Why the genus budget is not derived

- **Total 6.** Euler additivity gives it only if the carriers' centre-quotient Milnor
  fibres `F_k/m` (with `χ = −g`) tile Bring's surface. That tiling is itself a hypothesis
  on the carriers (`EWQuotientFibreTilingN12`). The pieces for `(1,1,4)`, namely `F₂/m`
  twice and `F₅/m`, have total boundary 4 and also glue in a chain to a closed genus-4
  surface. So tiling does not give `g ≤ 3` either.
- **Window `g ≤ 3`.** It is C1's sub-saturation postulate. The maximiser does not supply
  it: `one_one_four_beats` shows that without the window the maximum moves to a genus-4
  carrier.

## Finding: the classes are weak

All three primary or top classes can be inhabited by bare data: `isCarrier := (· = 2)`;
`isSinglet`, `t3Label` as literal functions; crossings `![4,6,8]`. The 2026-11-28 audit
already flagged the top node as VACUOUS-LEAN for this reason. An instance alone therefore
carries no content. The content is in the derivation of each field from premises, which is
what the constructors provide. Strengthening the class statements (for example, making
`EWSelectionPrinciple` carry the maximiser premise) would be a math change and needs the
owner. This audit does not make it.

## Not changed

No block prose, no N-table row, no named-choice count. No measured value enters any
statement, proof or witness. No probe was run (all results are exact Lean).

## Checks

- `lean -DautoImplicit=false` (v4.24.0, lean-direct) on the new module and on the sibling:
  clean, no warnings.
- `#print axioms`: standard three only.
- `bash scripts/kg-update-check.sh --check`: PASS (6234 siblings up to date).
- `python3 scripts/strangler-ratchet-diff.py --base origin/main`: clean against 5390ce19fb (16 ratchets).

# Pulling the neutral line back to braid words and the ribbon twist (preregistration)

Date: 2026-12-14. Owner card choice, verbatim: *"Yes, preregister and test"* on "Test whether hypercharge pulls back to coloured-strand Hecke words?". The owner also asked: *"What can we pull back two ribbon twist?"*
Premise: the neutral line of `V` (inside N12), in the winding form `w = ±1` with `6Q = 3t − 3w` on the `V` line of `T₃ = t/2` (`HyperchargeScaleNotAnomalyFixed.sixQV`).
Analysis only. No measured value enters. Predictions are written before any probe runs.

## Corpus read first

- `NeutralLineNotHecke.lean` (PR #14273): `label_charge_constant`, `degree_eq_zero_of_quadratic`.
- `SchurWeylCasimirContent.lean`, `JucysMurphyCentralElementsQOU.lean`: the full twist acts on an isotypic block by `q^{2c(λ)}`, and the Casimir equals content plus a constant.
- `FramedBraidRibbonTwistHypercharge.lean`: per-strand twist multisets `u = {0,1,1}`, `d = {0,0,−1}`, `ν = {0,0,0}`, `e = {−1,−1,−1}`.
- `sm-open-problems.md`, hypercharge row: the twist battery "collapses to … `T = 3Q` per flavour", and "deriving the per-fermion twist multisets from framework states — rather than enumerating them — remains open."
- `HyperchargeWittClass.lean`: twist `θ = exp(2πi q(a))`, and sign blindness.

## Claims

- **P1 (prediction: already proved).** A charge on coloured strands is a sum over strand labels. It is invariant under every permutation of strands, so the braid action puts no relation on the label charges `(y_V, y_W)` (`label_charge_constant`).
- **P2 (prediction: already proved).** The Hecke quadratic relation forces every crossing to carry charge degree 0 (`degree_eq_zero_of_quadratic`). So no Hecke relation, coloured or not, constrains the label charges.
- **P3 (Lean, prediction: true).** At generic `q` (`q^n = 1 ⇒ n = 0`) and `κ ≠ 0`, the electromagnetic ribbon twist `q^{κ (6Q)²}` on a `V` line is trivial iff that line is neutral. So the neutral line is the same as "some `V` strand has trivial electromagnetic twist", and that holds iff `w = ±1`. This is a restatement in ribbon language, not a derivation.
- **P4 (Lean, prediction: true).** At a root of unity the twist cannot separate the windings: if `q^144 = 1`, the twist on the `t = 1` line at `w = 5` (`6Q = −12`) is trivial.
- **P5 (recorded).** The framed-braid route reads `Y` from per-strand twists, but the multisets are enumerated, and the battery reduces to `T = 3Q` by definition (`sm-open-problems.md`). So it defines the scale and does not derive it.
- **P6 (grep, prediction: negative).** Search for a corpus derivation of an untwisted `V` strand (the `ν = {0,0,0}` multiset) from braid words or H₃(q) relations. Prediction: none.

## Results

Preregistration commit: `b14e604469`. Lean: `folio/quantum-observable-universe/lean/QOU/StandardModel/NeutralLineRibbonTwist.lean` (ring-free, over any group; sorry-free; axioms `propext`, `Classical.choice`, `Quot.sound`).

| Claim | Prediction | Outcome |
|---|---|---|
| P1 | already proved | Confirmed: `NeutralLineNotHecke.label_charge_constant`. |
| P2 | already proved | Confirmed: `NeutralLineNotHecke.degree_eq_zero_of_quadratic`. |
| P3 | true | Proved: `emTwist_trivial_iff`, `neutral_iff_trivial_twist`. |
| P4 | true | Proved: `root_of_unity_twist_at_five`. |
| P5 | recorded | Confirmed. `eightfold-open-problems.md` item 2 and `flavor-charge-assignments.md` both say passing the battery means choosing `t` with `Σ tᵢ = 3Q`, which is always possible. The latter also records a derived-twist repair, tested and refuted. |
| P6 | negative | Confirmed. The only zero-twist strands in the Lean are the enumerated `nuSurvivorTwist` and the identity framed word. Nothing derives an untwisted `V` strand. |

**What this shows.** Braid words and Hecke relations do not see the label charges at all (P1, P2). The ribbon twist is the first braid-level object that does see them. It sees `Q²`, and at generic `q` it sees it exactly. So the neutral line pulls back to a clean ribbon statement: *one `V` strand carries trivial electromagnetic twist* (P3). At a root of unity even that fails to separate winding 1 from winding 5 (P4), so generic `q` is needed. The statement is a restatement, not a derivation. To derive it, the framework would have to force an untwisted `V` strand, for example the neutrino strand, from the braid words. The corpus has no such fact (P5, P6), and that open question is the same one `eightfold-open-problems.md` item 2 already names.

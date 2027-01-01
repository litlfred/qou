---
# qou-elwj
$schema: bean/1.0.0
title: "One Lean theorem for every item: golden quartet, dihedral symmetry, bar duality, pair sums, q-Hankel"
status: in-progress
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-28T14:40:00Z
updated_at: 2027-01-01T05:05:00Z
parent: qou-pcg1
---

Thread "Prove cited information and knot results in Lean" (R5-N7). Issue: https://github.com/litlfred/qou/issues/21300

Pages: golden-quartet-galois; moduli-symmetry-d4; bar-t-duality-substrate; two-weight-pair-sum-casimir; q-hankel-inversion-plancherel.

## Done when
- [ ] Each page has one Lean theorem that states all of its items.
- [ ] Second reading (signed 2026-12-28 at c648136afd, on 4 clauses); owner card; merged.

## Second reading, 2026-12-28 (thread "Prove cited formal-group results in Lean")

Read at c648136afd: the five page texts with their proofs, the five theorems named by `lean.ref`, and the main definitions they use. The changed files and everything they import were compiled here without errors (oleans reused only for byte-identical files, all sources equal the commit). Each theorem depends only on propext, Classical.choice and Quot.sound.

The numbered items and displayed formulas of all five pages are proved as the pages state them. Signed on four clauses:

1. **Golden quartet and dihedral symmetry, the author notes.** The paragraph "Over other rings" is `golden_quartet_symmetry`, and the paragraph "In a commutative group" is `dihedral_translation_inversion`. The named theorems do not have them, but the notes say that one theorem states every item. Name the two theorems in the notes. The older notes that say the orbits and the faithfulness are not formalised are out of date.
2. **Bar duality.** The last paragraph says that the reflection of the parameter does not preserve the cubic. `descartes-reflection-cubic.lean` proves it, for a commutative ring with `4 ≠ 0`, with the symmetry in `X` and `z`. Add it, or name it in the note.
3. **Two-weight pair sum.** The text after the formula says that `C` is the quadratic Casimir of `SU(4)`, and checks the deuteron state. The theorem takes `C` as a definition. `two-weight-su4-casimir.lean` proves that four times `Σ E_ab E_ba - (1/4)(Σ E_aa)²` acts by `16n - n² + 8X` (`su4_casimir`), from an identity for any number of labels (`casimir_gl`), and proves the deuteron check over every ring in which 4 is a unit (`deuteron`). Add them.
4. **q-Hankel inversion.** The last paragraph is about real numbers: the limits, the two formulas with convergent series, and the extension to a unitary self-inverse operator on the square-summable sequences. The theorem has only the finite form. `q-hankel-unitary-real.lean` proves all of it (`q_hankel_unitary`), with the series `Σ_s h(k,s) c(s)` convergent for every square-summable `c`. It belongs under `QOU/Transcendental/`. Its positive limit `e` of `E_n` is not identified there with the product `(Q;Q)_∞`; write `e`, or prove that step too. The last sentence, on the classical Hankel transform, needs a citation.

The files are in the project folder `second-readings/`, with the same three axioms.

**Four clauses settled, read at 5b4a7b9390.** (1) The author notes name `golden_quartet_symmetry`, `golden_ring_embeds` and `dihedral_translation_inversion`, and the older notes are marked superseded. (2) `colourF_symmetries` proves the last paragraph of the bar duality page. (3) `su4_casimir` and `deuteron` prove the text after the formula. (4) `q_hankel_unitary` proves the paragraph on the real numbers, now with the value `(Q;Q)_∞` of the limit; the sentence on the classical Hankel transform is cited. The cited source was not opened here. All five pages are signed, with no open clause. Compiled here; axioms propext, Classical.choice, Quot.sound.

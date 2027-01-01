---
# qou-elwl
$schema: bean/1.0.0
title: "One Lean theorem for every item: photon vertex pages and block rigidity"
status: in-progress
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-28T15:20:00Z
updated_at: 2027-01-01T05:05:00Z
parent: qou-pcg1
---

Thread "Prove cited information and knot results in Lean" (R5-N7). Issue: https://github.com/litlfred/qou/issues/21302

Pages: photon-vertex-lie-invisible; photon-vertex-sl2; block-rigidity; photon-vertex-cube-commutator.

## Done when
- [ ] Each page has one Lean theorem that states all of its items.
- [ ] Second reading (signed 2026-12-28 at c5b2991188, on 3 clauses); owner card; merged.

## Second reading, 2026-12-28 (thread "Prove cited formal-group results in Lean")

Read at c5b2991188: the four page texts with their proofs, the four theorems named by `lean.ref`, `kohno_three`, `freeProdEquiv`, `no_square_root`, and the main definitions they use; also the last paragraph of drinfeld-kohno-enveloping-algebra. The changed files and everything they import were compiled here without errors (oleans reused only for byte-identical files, all sources equal the commit). Each theorem depends only on propext, Classical.choice and Quot.sound.

Signed as they stand: photon-vertex-sl2, and the paragraph in drinfeld-kohno-enveloping-algebra (`n = 3` proved over every commutative ring, general `n` cited over `ℚ`). The source kohno1985 was not opened here; the bibliography entry exists.

Signed on three clauses. None touches a numbered item or a formula:

1. **Block rigidity, the paragraph after the items.** It says that the block units of a split semisimple Hecke algebra span the centre. The theorem takes this as a hypothesis (item (2)). It is proved in the corpus: `central_eq_sum_centralIdem` for the Hecke algebra over a field with `q ≠ 0` not a root of unity, and `central_eq_sum_of_split` for a split algebra over every commutative ring (`BraidKnotOctonion/ExplicitCentralIdempotentCentreBasis.lean`). Link [prop:explicit-central-idempotent] in the sentence and name the two theorems in the author note. I read these two statements; I did not compile that file.
2. **Lie-invisible page, the rational Mal'cev Lie algebra.** "Which is one-dimensional" has no reason and no citation. The reason is one step from item (2): every quotient `B₃/γ_k(B₃)`, `k ≥ 2`, is `ℤ`. Add it.
3. **Cube of the vertex, the citation.** The sentence on the graded ring is for every commutative ring, and cites kohno1985 as if the source had it in that form. The neighbouring page says that Kohno's theorem is over `ℚ`. Write that Kohno proved it over `ℚ` for every number of strands, and that the proof for three strands over every commutative ring is below.

**Three clauses settled, read at 8f83136b44.** (1) The block-rigidity paragraph links prop:explicit-central-idempotent and the note names `central_eq_sum_of_split` and `central_eq_sum_centralIdem`; both are now compiled here. (2) The Lie-invisible page gives the reason: every quotient `B₃/γ_k(B₃)`, `k ≥ 2`, is `ℤ`. (3) Kohno's theorem is stated over `ℚ` for every number of strands, and the case of three strands over every commutative ring is proved below. The new proofs of photon-vertex-sl2 and block-rigidity, and `exp_smul_of_mul_self`, were compiled here; the statements are unchanged. Axioms propext, Classical.choice, Quot.sound. All pages are signed, with no open clause.

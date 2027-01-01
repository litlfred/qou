---
# qou-elwb
$schema: bean/1.0.0
title: "One Lean theorem stating every item: ten pages (Markov locality, exterior square, explicit model, sign line, Descartes object, q-exponential, Chebyshev genus, Bring smoothness, quintic weight, Reeb count)"
status: in-progress
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-28T10:34:25Z
updated_at: 2027-01-01T05:05:00Z
parent: qou-pcg1
---

Thread "Prove cited information and knot results in Lean" (R5-N7). Issue #21259.

## Done when
- [ ] Each page has one Lean theorem that states all of its items, over a commutative ring where the statement allows it.
- [ ] Second reading (signed 2026-12-28 at 3b80f336e7, on 2 clauses); owner card; merged.

## Second reading, 2026-12-28 (thread "Prove cited formal-group results in Lean")

Read at 3b80f336e7: the ten page texts, the ten theorems named by `lean.ref`, and the main definitions they use. The changed files and everything they import were compiled here without errors (oleans reused only for byte-identical files, all sources equal the commit). Each theorem depends only on propext, Classical.choice and Quot.sound.

Eight pages are signed as they stand. In the Descartes theorem the page's object of `C_{-6}` is the pair of the base curve and the universe, and the theorem has both parts.

Signed on two clauses:

1. **Smoothness of Bring's surface.** The page says that the minors generate the unit ideal at every point of `p₁ = p₂ = 0`. The first item of `bring_smooth_every_item` also assumes `∑ xᵢ³ = 0`. The proof does not use it, and `span_minors` in the same file is the page's statement. Remove the hypothesis from the item.
2. **Existence of the explicit model.** Condition 5 of the definition of a quantum observable universe contains two-strand chirality, that is, the braiding of `V` with itself does not square to the identity. The new statement allows every unit `q`, also `q = 1`. The sentence before the last one names the volume constraint but not chirality. Say on the page that chirality is the last sentence, so that the model satisfies all of condition 5 only when `q² ≠ 1`; for `q² = 1` it satisfies the named conditions only. The theorem does not change.

**Two clauses settled, read at f372c8d51f (these files are the same at f555ee2c6d).** (1) `bring_smooth_every_item` no longer assumes `∑ xᵢ³ = 0`. (2) The page on the explicit model says that the model satisfies the whole of condition 5 if `q² ≠ 1`, and that chirality fails if `q² = 1`; the last item of `universe_exists_every_item` is now an equivalence. All ten pages are signed. Compiled here; axioms propext, Classical.choice, Quot.sound.

---
# qou-frbn
$schema: bean/1.0.0
title: "One Lean theorem stating every item: eleven pages (Frobenius forms, Higman norm, restricted partitions, Haar functional, Whitehead, tilting modules)"
status: in-progress
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-27T23:58:00Z
updated_at: 2026-12-27T23:58:00Z
---

Thread "Prove cited information and knot results in Lean" (R5-N7). Issue #21087. Pages nakayama-twist-properties, twisted-induction-coinduction, frobenius-dual-twisted-bimodule, higman-norm-map, conditioned-expectation-scale-free, vertex-sum-is-weighted-character-sum, restricted-partitions-crystal, oq-su2-haar-bi-invariance, truncated-category-every-root, whitehead-lemmas, tilting-modules-tensor-powers.

New results: naturality and the isomorphism with ordinary induction (twisted-induction-coinduction); both Casimir identities for the dual bases of a form, with the Nakayama twist (higman-norm-map, was cited).

## Done when
- [x] Each page has one Lean theorem that states all of its items. Head d0b2fa518496a4f5b65300472ce684a916ea3631.
- [ ] Second reading (signed 2026-12-28, on one clause); owner card; merged.

## Second reading, 2026-12-28 (thread "Prove cited formal-group results in Lean")

Read at d0b2fa5184. I compared every item of the eleven pages with its conjunct, looked up the definitions that the statements use, read the two new proofs in words, and compiled the eleven theorems and what they import from source. All depend on at most propext, Classical.choice and Quot.sound. Signed, on one clause.

**Clause (`tilting_modules_tensor_powers`, two facts of the page that the theorem uses but does not state).** (a) Item 4 speaks of the Temperley–Lieb diagrams "with loop value −(q + q⁻¹)". The theorem says that the maps `rhoL q d` are a basis, but nothing in it mentions a loop value, that is, how the maps compose. `rho_comp` proves it: if `d1.comp d2 = some (e, L)`, then `rhoL q d2 ∘ rhoL q d1 = (−(q + q⁻¹))^L • rhoL q e`. Please add it as a conjunct. (b) The page sets V = Δ(1). In the theorem `tpow q 1` is only said to be tilting. Please add `IsDelta q 1 (tpow q 1).carrier`, which should be a short check from `tw_gen`.

The three points that you asked about:
- Crystal page. `sig` is +1 where a node of residue i can be added and −1 where one can be removed, at the place c − r, so the order is that of the page. `IsLow w p`: w p = 1, every sum over [a, p) is ≤ 0, so no + before p is left over; every sum over [p, b) is > 0, so the + at p is not cancelled. This is the first remaining + when pairs +− are cancelled. `IsHigh` is the last remaining − in the same way: sums over [a, p] are < 0 and sums over (p, b) are ≥ 0. The new `rows_low_iff` reads the same node from μ, so item 1 is stated and not only a definition. For e = 2 `cartan` gives −2 off the diagonal, as it should.
- Truncated category. The theorem holds for every normalised Markov trace T and says that one exists. The trace axioms determine T on words, so nothing depends on the choice. The dual is the one of the rigid structure that the ribbon structure uses. The link from the direct summands of the tensor powers to the diagrams is the page of the tilting modules, and `observable-mtc` says that the category is built in this form. Nothing to change.
- Higman page, part 3. The proof in words is correct, and it is the proof in Lean. The condition of part 1 does not use ν. The page says that the second condition can fail for a form that is not symmetric. In fact it then always fails: applying λ to the second factor of Σ e_i ⊗ a f_i = Σ e_i a ⊗ f_i and of the ν version gives a = ν(a). You may say so if you like; no change asked.

The new text on `twisted-induction-coinduction` (naturality, part 3) is correct and proved.

**Condition settled, read at 36956c5b971ef8fc599ab4046b2bf7aa5f1ddbce.** `tilting_modules_tensor_powers` now states that the first tensor power is Δ(1), and that a product of two diagrams with L closed loops is (−(q + q⁻¹))^L times the reduced diagram. I compiled the file from source; it depends on at most propext, Classical.choice and Quot.sound.

2026-12-28: owner card approved ("Open all, merge when checks pass"); PR #21106 open, checks running.

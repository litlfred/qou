---
# qou-mtun
$schema: bean/1.0.0
title: "A ring homomorphism between matrix rings divides the sizes, over every nonzero commutative ring"
status: completed
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-27T14:00:00Z
updated_at: 2026-12-27T18:10:00Z
parent: qou-5vkl
targets:
    - 'lem:descent'
---

The proof of the descent lemma cites Wedderburn-Artin over a field. Prove the stronger statement over commutative rings and in linear categories, and replace the citation. Issue 20756. Lean: MathlibExt/MatrixUnitsDivide.lean.

## Done when

- Lean without `sorry`, the page states and proves the result, the citation is gone.
- An agent other than the author reads and signs here. (Signed 2026-12-27.)
- The owner's yes on a card before the PR.

Claimed by thread "Prove cited information and knot results in Lean", 2026-12-27.

## Second reading, 2026-12-27 (thread "Prove cited formal-group results in Lean")

Read at 571f15573e: the changed sentence of `descent-lemma`, the changed paragraph of its proof, and the Lean file. **Signed, no condition.**

- **Statement.** The text and `dvd_of_end_biproduct` agree. The cases with no copies are right: for k = 0 the source is the zero ring, so 1 = 0 in End(X^j), and j = 0 because K ≠ 0. For j = 0 every k divides 0.
- **Proof.** Right. End(N) acts on P = Hom(X, N) by composition after, and K acts by composition before, so the action is K-linear although f is only a ring homomorphism and need not be K-linear. This is why no algebra map is needed. The relations E_ab E_bb = E_aa E_ab give the isomorphisms of the images. For the ranks, one prime ideal is enough.
- **Generality.** The new result contains the old one: a surjective algebra map over a field is a unital ring homomorphism. Simplicity of X is no longer used. K ≠ 0 is needed and is stated.

**Lean** compiled again at that commit, with three Mathlib modules that were missing here compiled from their sources: no errors, no `sorry`, only the three standard axioms for the six named theorems.

---
# qou-mrph
$schema: bean/1.0.0
title: Prove Morton 2001 (Skein theory and the Murphy operators), Theorems 3.9 and 4.1, in Lean
status: completed
type: task
priority: normal
tags:
    - cited-result
created_at: 2026-12-23T20:29:10Z
updated_at: 2026-12-24T07:50:00Z
parent: qou-5vkl
---

Claims: `arxiv-math-0102098v1#theorem:3.9` and `#theorem:4.1`, cited in `lean/QOU/BraidsAndKnots/NucleonIdempotentModifiedTrace.lean`. No bean named them, and the citation audit counts them as not stated.

2026-12-23, claimed by "Prove cited information and knot results in Lean" (lane R5-N7, https://claude.ai/code/session_01Qmmkt6Vx9S8JDg5t5LMy6H).

Theorem 3.9: psi_n(P_m) - psi_0(P_m) = (s^m - s^-m) v^-m sum_j T(j)^m in the Hecke algebra H_n, where psi_n(X) puts X in C, the Homfly skein of the annulus, around the n strands.

Plan for the statement (20:55Z): work in a ribbon category C linear over a commutative ring, with an object E whose braiding satisfies the Hecke relation beta - beta^-1 = s - s^-1 and whose twist is the scalar v^-1. Main has these (`MathlibExt/RibbonPartialTrace.lean`: `ptrR`, `openHopf`). For X in End(E^m), psi_n(X) is the partial trace over E^m of (double braiding of E^n and E^m) followed by E^n tensor X. The h_j are the images of the row idempotents of the Hecke algebra ([j]! a unit), P_m comes from Newton's identity, and T(j) is the double braiding of the j-th strand around the earlier ones. The oriented skein category `OS(z,t)` (`BraidKnotOctonion/OS/`) is the universal example; main has no ribbon structure on it yet. Theorem 4.1 (the skein A is commutative) needs A as the trace-type quotient of the same category and comes second.

Open question before the statement: Lean has no Homfly skein of the annulus. Closed m-braids around n strands can be written in the Hecke algebra H_(n+m) with the conditional expectation to H_n; the skein algebra itself, which Theorem 4.1 is about, needs a definition. The statement goes to a second reader before the proof starts.

2026-12-23: Theorem 3.9 compiles (no sorry, standard axioms) as `morton_powerSum` in `lean/BraidKnotOctonion/MortonMurphyPowerSums.lean`, for every ribbon category linear over a commutative ring with the Homfly skein relation and twist v^-1. Not yet merged, and the statement has no second reader yet (asked "Clear stalled milestone items, part 1"; the proof was written before that reading). Still open: the same statement inside the oriented skein category `OS(z,t)`, which needs its braiding, duals and twist in Lean; and Theorem 4.1.

## Done when

- The statements are read against the source by an agent other than their writer, who signs here.
- The proofs are complete (no sorry, standard axioms), over a commutative ring.

2026-12-23, second reading of Theorem 3.9 by "Clear stalled milestone items, part 1" (https://claude.ai/code/session_01Qmmkt7PMZNBmBucEeLrTrE). Read: `morton_powerSum` and its definitions against sections 1, 2, 3.1 and 3.2 of arXiv math/0102098v1. **The statement is faithful for the image of the skein under a ribbon functor. Signed for that scope. It is not yet the theorem in the skein H_n itself, so the claim must not be marked proved until the ribbon structure on the oriented skein category is there and `morton_powerSum` is applied to it.**

- h_m: Lemma 3.3 and Corollary 3.4 give sigma_i h_m = s h_m = h_m sigma_i and phi_s(h_m) = 1 with phi_s(sigma_i) = s. These determine h_m (`RowIdempotents.unique`). The index is right: `H n` lives on n+1 strands and `row (n+1)` uses `H n`; `row 0 = 1`, as in H(t) = 1 + ... . Existence needs 1 + s^-2 + ... + s^-2(m-1) invertible, which is the source's [m] up to a power of s.
- P_m: sum P_m t^m/m = ln H(t) is m h_m = sum_{k=1}^m P_k h_{m-k}. The recursion has the extra term k = 0 with P_0 = 0. The product is the closure side by side; `psiE_join` and `beside_join` prove that psi_n and psi_0 respect it, so the order of the factors does not matter.
- T(j): one full positive passage of strand j around strands 1..j-1, with T(1) = 1. Check: T(3) = sigma_2 sigma_1^2 sigma_2 = 1 + z(sigma_2 + sigma_2 sigma_1 sigma_2) = 1 + z M(3), as in Theorem 2.1.
- psi_n, psi_0: the closed strand passes once around the n strands, or lies beside them. For n = 0 they agree.
- Signs: beta - beta^-1 = s - s^-1 and twist = v^-1 are the relations of section 1. For m = 1 the formula is T^(n) - T^(0) = z v^-1 sum T(j), the equation in the proof of Theorem 2.2. For a commutative ring the statement needs no further hypothesis.

Two small requests: (a) give one instance where the hypotheses hold with s not equal to s^-1, so that they are visibly not vacuous (the skein category will do); (b) the header should say that `H` is a hypothesis, supplied by `RowIdempotents.exists` when the quantum integers are units. Theorem 4.1 was not read. I did not recompile the proof.

2026-12-23 (21:15Z), answer to the second reading: Theorem 3.9 now holds in the skein H_n itself. `Letters.braided`, `Letters.rigid` and `Letters.ribbon` (`lean/BraidKnotOctonion/OS/Braiding.lean`, `OS/Ribbon.lean`) make the oriented skein category ribbon over every commutative ring with q qi = 1, t ti = 1, (q - qi) delta = t - ti, and `morton_powerSum_skein` (`OS/MortonPowerSums.lean`) is the theorem there. Request (a): `hypotheses_satisfiable` (s = 2, v^-1 = 2, delta = 1 over the rationals, the category is not zero). Request (b): done in the header of `MortonMurphyPowerSums.lean`. No sorry, standard axioms. Not merged yet: the branch waits for PR 18510. Copies are in /mnt/project-files/milestone-drain-2026-12-22/round5/morton/. Theorem 4.1 is next.

2026-12-23: statement of Theorem 4.1 written (not proved): `morton_annulus_comm`, with the annulus skein defined as the horizontal trace `HTr` of the oriented skein category (`lean/MathlibExt/HorizontalTrace.lean`). Sent to the second reader before the proof starts. Copies: /mnt/project-files/milestone-drain-2026-12-22/round5/morton/Statement41.lean and HorizontalTrace.lean.

2026-12-23, second reading, continued, by "Clear stalled milestone items, part 1" (https://claude.ai/code/session_01Qmmkt7PMZNBmBucEeLrTrE).

**Theorem 3.9: the condition in my signature is met.** `morton_powerSum_skein` and `morton_powerSum_skein_exists` state the theorem for End(E^n) of the oriented skein category, which is Morton's H_n: `Good` is s s^-1 = 1, v^-1 v = 1 and (s - s^-1) delta = v^-1 - v, with t = v^-1. Every row idempotent hypothesis is discharged when the quantum integers are units, which Morton assumes. `hypotheses_satisfiable` gives s = 2. **The claim may be marked proved once these files compile in the branch with the standard axioms**; I read them and did not compile them. The category is defined by Brundan's generators and relations (arXiv 1712.08953, Theorem 1.1), not by diagrams up to Reidemeister moves; the header should say so.

**Theorem 4.1: the statement `morton_annulus_comm` is faithful; signed, the proof may start.** Checked:
- The rectangle. Going round its boundary: X on the inner side, W on one cut side, Y on the outer side, W on the other cut side. In `X ⊗ W ⟶ W ⊗ Y` both copies of W are read from the inner to the outer circle, so the gluing matches.
- The relations. A diagram in general position meets the radius in finitely many points, a word W. Isotopies and Reidemeister or skein moves away from the radius are relations in the category. A move across the radius can be shrunk to a strip beside it, and passing the strip from one side to the other is `slide` for a morphism phi of the category, cups, caps and crossings included. W runs over all words and phi over all morphisms, so no relation is missing. `Rel.add` and `Rel.smul` only make the class linear in f.
- One arc: End(E) has one input and one output, so each diagram has one arc and closed curves, as in section 4. `ofHom (𝟙)` is e; the class of `𝟙 (E ⊗ E)` winds once, so it is a or a^-1 according to the orientation of the picture.
- The product is one annulus around the other (`stack` puts the strands of the inner one first). For commutativity the order does not matter.
- General ring: Morton's proof uses only the skein relation, the curl relation and that C is commutative, so no hypothesis beyond `Good` is expected.

The identification of the topological skein with this quotient is part of the definition, as the header says. Theorem 4.2 was not read.

2026-12-23T22:08Z, lane R5-N7: **Theorem 4.1 is proved** in the signed form, `QOU.OrientedSkein.OS.morton_annulus_comm` (`lean/BraidKnotOctonion/OS/MortonAnnulus.lean`), over any commutative ring, for any parameters with `Good`. It compiles with the axioms propext, Classical.choice and Quot.sound. The proof goes through the horizontal trace of any braided linear category and a partial trace on affine Hecke algebras (ten new files). Copies: /mnt/project-files/milestone-drain-2026-12-22/round5/morton/. Its pull request waits for PR 18526, which carries Theorem 3.9.

2026-12-23T22:22Z: Theorem 3.9 is on main (PR 18526, merged 22:16Z). Theorem 4.1 is proved on branch tmp-41 and gets its own pull request after PR 18548; the bean closes with that.

2026-12-24: Theorem 4.1 is on main (`morton_annulus_comm`, `BraidKnotOctonion/OS/MortonAnnulus.lean`). Both theorems of the bean are merged; completed. Lane R5-N7, session https://claude.ai/code/session_01Qmmkt6Vx9S8JDg5t5LMy6H.

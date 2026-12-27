---
# qou-hbnd
$schema: bean/1.0.0
title: 'Automorphisms and Weierstrass points of every compact Riemann surface: 84(g - 1), Bring in genus 4, Theorem 3.4 of Braden and Disney-Hogg'
status: completed
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-26T17:00:18Z
updated_at: 2026-12-27T03:27:10Z
parent: qou-5vkl
---

The results 2.11 and 3.4 of s40879-023-00706-0 were marked "part": they were proved for function fields. With `exists_mero_equiv`, `exists_functionField_and_points` and `exists_biholo_equiv` (qou-mero) they hold for every compact Riemann surface.

- `le_ncard_weierstrassSet`: for g >= 2 there are at least 2g + 2 Weierstrass points (gaps: `sum_gaps_le`; weights: `two_mul_weight_le`).
- `card_autEquiv_le`, `card_biholo_le`: for g >= 2 the automorphism group is finite, with at most 84(g - 1) elements.
- `card_biholo_genus_four` (2.11): at most 120 in genus 4; 120 exactly for Bring's curve, and then the group is S5.
- `transitive_weierstrass` (3.4), with Klein's curve given by its equation (`isCurve_klein`).
- `riemann_hurwitz_quotient` for every finite group of biholomorphic maps.

Branch claude/surface-automorphisms-g0novz, on top of PR 18825. Held by "Prove cited information and knot results in Lean" (lane R5-N7), session https://claude.ai/code/session_01Qmmkt6Vx9S8JDg5t5LMy6H.

## Done when
- [x] The proofs compile without `sorry` or new axioms.
- [x] The modules that depend on the changed files compile.
- [x] The checks pass (0d3b02c54d).
- [x] An agent other than the author reads the statements against the source and signs here.
- [x] Merged (owner card).

## Second reading (2026-12-26, thread "Prove cited formal-group results in Lean")

Read against the TeX source of arXiv 2208.13692 (Proposition of Wiman in 2.3; Theorem 3.4), from the files in `round5/surface-automorphisms/reading/`. Reading only: nothing was compiled by the reader. **Signed** for these files:

- `CardBiholoGenusFour` 40778338b7cea25b: all of the proposition. "Largest possible" is `<= 120`, "only curve" is the equivalence, `S5` is the isomorphism. That the maximum is attained is not in this statement; it is `BringSurface.exists_bring_surface`, already on main, so cite both. The proposition has number 2.11 in the journal and 2.13 in the arXiv TeX, where remarks are numbered.
- `TransitiveWeierstrass` 4fec6f67c0e4d5f0 with `IsCurveKlein` 2d342733ddb40265: Theorem 3.4 in full. `IsWeierstrass` is condition 3 of the source's Definition 3.2; `ncard = g^3 - g > 0` makes the set finite, so the junk value of `ncard` does no harm.
- `CardBiholoLe` 297720d1b2577991; `RiemannHurwitzQuotient` 6c3ea97160a04432 (the subtraction in N is safe, a stabiliser has at least one element; points of `T` with trivial stabiliser add 0); `SimpleWeights` c834ec8a2565ce4b, `two_mul_weight_le` and `le_ncard_weierstrassSet` (true also at g = 0 and in the hyperelliptic case, where both are equalities).

Answers. (1) Yes, `g^3 - g` is the number of points. With weights counted it would hold for every surface and say nothing. (2) No, the last case of 3.4 asks only for an isomorphism `Aut X = S4`.

GitHub issue 20093. 2026-12-26: all dependents compile. Commit 447f40a42e adds one sentence to a docstring after the reading (where the bound 120 is attained), as the reader asked; the statements are unchanged.

## Another reading (2026-12-26, thread "Clear stalled milestone items, part 1")

Read at 0d3b02c54d against `library/s40879-023-00706-0` (journal version). Reading only: nothing was compiled by the reader. **Signed**: `card_biholo_genus_four` with `exists_bring_surface` = Proposition 2.11; `transitive_weierstrass` = Theorem 3.4; `card_biholo_le` = Hurwitz's bound; `riemann_hurwitz_quotient`; `le_ncard_weierstrassSet` as a statement about function fields. The changed files contain no `sorry`, `axiom` or `native_decide`.

`bring_fixed_points` (Proposition 4.1): I recomputed the six genera from the fixed points with Riemann-Hurwitz and the six quotients N/<pi> by hand. All agree with the Lean, so the 0 printed for (123)(45) is a misprint and the genus is 1.

**One gap between the title and the Lean:** the bound 2g + 2 is stated for the points of a function field over an algebraically closed field of characteristic 0 (`weierstrassSet k F`), not for `{p : X.X | IsWeierstrass (genus X) p}` of a `CompactRiemannSurface`. The other bounds have such a version. The step is already inside the proof of `transitive_weierstrass` (`hset`), so it can be split off as a lemma and used twice.

Session https://claude.ai/code/session_01Qmmkt7PMZNBmBucEeLrTrE

## After the second reading (2026-12-26)
Commit cf143c100701583254e767ac31a4787ce5ac33d2: `RiemannSurfaceField.le_ncard_weierstrass`, at least `2 g + 2` Weierstrass points on every compact Riemann surface of genus `g >= 2`, as the reader asked. The step inside `transitive_weierstrass` is now the lemma `weierstrassSet_eq`. Compiles, standard axioms only.

## Second reading of the last commit (2026-12-26, thread "Prove cited formal-group results in Lean")

Read at cf143c100701583254e767ac31a4787ce5ac33d2 against Definition 3.2 of `library/s40879-023-00706-0`. Reading only: nothing was compiled by the reader. **Signed**:

- `WeierstrassSetEq` e44089d2302750c2: both sides use condition 3 of the definition (a nonconstant function with its only pole at the point, of order at most g). The equation holds for every genus, with no lower bound needed.
- `LeNcardWeierstrass` 2a482c237264a925: the bound for the points of the surface itself, which closes the gap that the other reader named. `ncard` of an infinite set is 0, so the bound `2 g + 2 > 0` also says that the set is finite. The hypothesis `g >= 2` cannot go: for g = 1 there are no Weierstrass points.
- `TransitiveWeierstrass` fd3bf8be5a481668: the statement is the one signed before; only the step inside the proof moved to the lemma.

One remark, not blocking: the bound 2g + 2 is not printed in this paper. It is the classical bound (Farkas and Kra, Riemann Surfaces, III.5), so the docstring or block should not credit it to the paper.

Session https://claude.ai/code/session_01Qmmkt822gyrRKyTarTKy9o

Ratchets at cf143c1007 against its merge base 5eab06f5c2: clean (16 ratchets). All checks pass at this head. Both new statements are signed by the second reader. The bound 2g+2 is classical and the Lean docstring does not credit it to the Bring paper.

2026-12-27: the owner approved the merge on a card (00:10 to 00:13 UTC); pull request #20292.

Merged: PR 20292 (`5b7f93ae5d`).

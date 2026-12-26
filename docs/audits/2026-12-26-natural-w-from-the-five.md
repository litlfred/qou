# Does the paper's own `5 = W ⊕ V` give a natural W?

Date: 2026-12-26. Branch `claude/natural-w-search-1798301259`. Second half of the owner's card
"Both, consistency first" (2026-12-22, on "Which existence question should I pursue next?"). The
first half, consistency, is `QOU.FlavouredWitness.flavouredQOU` (PR #17248, merged).

Baseline: `/mnt/project-files/first-principles-2026-12-24/chain.md` §1 and
`rulings-second-half.md` (the flavoured universe has axioms on W; N34 holds the volume form, colour
two-strand chirality and the reading of Bring's `S₅` as the Weyl group of `5 = W ⊕ V`, owner tap
2026-12-25 17:26Z). No measured value is used.

## The candidate

The paper already reads one rank-five object: `5 = W ⊕ V`, whose five weights are Bring's five
coordinates and whose Weyl group is Bring's `S₅` (N34, `docs/audits/2026-12-25-colour-s3-sign-character.md`);
the EM exponent uses the trace form of the same `5` (ruling 2026-12-13, `a = 3/4`). If that `5` were
an object of a braided category the framework provides, W would be its rank-three piece, with no
colour plane added by hand. The natural quantum home is `Rep U_q(sl₅)`, the oriented skein category
at `t = q⁵` (Brundan 2017, Thm 1.3).

## Result (Lean: `QOU/PreTranscription/T2HyperchargeLineFromLevi.lean`)

Scale the weights of `SL₅` by five, so they are integer vectors with coordinate sum zero and the
form is the dot product (times 25). With V on slots 0, 1 and W on slots 2, 3, 4:

- `Λ³W` has weight `(-3,-3,2,2,2)` and `Λ²V` has weight `(3,3,-2,-2,-2)`, its negative
  (`wW_eq`, `wV_eq`). Their sum is `0`, so `Λ⁵(W ⊕ V) ≅ 𝟙` (`top_weight_zero`). Neither is `0`
  (`wW_ne_zero`, `wV_ne_zero`).
- The line `L = Λ²V` pairs with a weight of V to `15` and with itself to `30` (`pair_wV_slot0`,
  `pair_wV_self`). In `Rep U_q(sl₅)` its double braiding with V and its twist are non-trivial powers
  of q at generic q, so L is not transparent and cannot be identified with `𝟙`.

Standard axioms only; no sorry. The vector `(3,3,-2,-2,-2)` is Bring's twisted fixed class of
2026-12-25 and the hypercharge direction.

## What it means

1. The `5` gives W and V together, naturally, but it gives **one** volume form, `Λ⁵ ≅ 𝟙`, not two.
   `Λ³W` and `Λ²V` are the two ends of the hypercharge line.
2. The core asks for both `Λ²V ≅ 𝟙` (condition 5 of a quantum observable universe) and `Λ³W ≅ 𝟙`
   (the flavoured clause). Inside the `5` both hold only if hypercharge acts trivially, which the
   braiding of `Rep U_q(sl₅)` forbids at generic q.
3. Classically (q = 1) there is no tension: `SL(W) × SL(V) ⊂ SL₅` has both determinants 1. The
   tension is braided: the subgroup is not a Levi, and the Levi `S(GL₂ × GL₃)` carries the
   hypercharge `U(1)` in its braiding.
4. The colour-plane model of PR #17248 is exactly the case where the hypercharge direction is
   left out of the lattice by hand.

So this route gives a natural W only if the two volume axioms are replaced by the single
`Λ⁵(W ⊕ V) ≅ 𝟙`, with V's own `Λ²V` becoming the hypercharge line. That changes condition 5 of
the core, which is the owner's call. Nothing in the paper is changed by this note.

## Literature

- J. Brundan, *Representations of the oriented skein category*, arXiv:1712.08953 (2017), Thm 1.3:
  one universal strand for every `glₙ`.
- Levi branching of `U_q(glₙ)` and the `U(1)` factor of the Levi: M. Jimbo, *A q-analogue of
  U(gl(N+1)), Hecke algebra, and the Yang–Baxter equation*, Lett. Math. Phys. 11 (1986).
- Classical `SU(3) × SU(2) × U(1) ⊂ SU(5)` with `Y ∝ diag(-2,-2,-2,3,3)`: H. Georgi and
  S. L. Glashow, *Unity of all elementary-particle forces*, Phys. Rev. Lett. 32 (1974) 438.

## Other leads, not yet tried

- Modules over an octonion algebra built from the aether (braiding works only at `q² = ±1` for
  the triple, per the 2026-12-22 findings).
- A quantum Hamiltonian reduction or coset of something the aether already has.

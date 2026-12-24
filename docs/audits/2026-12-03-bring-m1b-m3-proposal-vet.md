# Vet of an external proposal for Bring gaps M1b and M3

**Date:** 2026-12-03 · **Issue:** #10929 · **Base:** main `440bffdac`

An external document proposed closures for two Bring genus-4 gaps. This audit checks each claim
exactly. Nothing here changes a content block or a scored number.

- Exact probe: [`bring_m1b_m3_vet_probe.py`](../../computations/probes/bring_m1b_m3_vet/bring_m1b_m3_vet_probe.py)
  (Python `int` and `Fraction`, no floats), witness beside it.
- Lean: [`BringM1bM3ProposalVet.lean`](../../folio/quantum-observable-universe/lean/QOU/BringsSurface/BringM1bM3ProposalVet.lean),
  sorry-free.

## 0. What the bean names mean

The proposal uses the labels M1b and M3 for other statements than the beans do.

| label | bean | bean's statement | status |
|---|---|---|---|
| M1b | `qou-m1bg` | a finite group of holomorphic germs fixing a point is cyclic | completed, PR #8532 |
| M3 | `qou-m3tr` | equivariant cell structure with χ = 2 − 2g | completed; the residual triangulation gap is `qou-yslf` |

Neither proposal discharges either bean, and neither discharges `qou-yslf`. The external review of
2026-12-03 ([`2026-12-03-nine-gap-external-review.md`](2026-12-03-nine-gap-external-review.md)) already
said this for M1b. Parent `qou-qhcr` stays open.

## 1. M1b proposal: least genus of an S5 surface is 4

**Claim checked.** S5 has a generating triple of orders (2,4,5) with product 1, and 4 is the least
genus of a closed surface with a faithful S5 action.

| sub-claim | verdict | evidence |
|---|---|---|
| (2,4,5) generates S5 | true | Lean `BringRegularMap.closure_S_A` (already on main) |
| Riemann–Hurwitz gives g = 4 for (0;2,4,5) | true | 2g − 2 = 120·(1 − 1/2 − 1/4 − 1/5) = 6; Lean `IrreducibleH1ForcesGenusFour` |
| g = 4 is the least genus | true, modulo `hEuc` | Lean `S5StrongSymmetricGenus.s5_least_genus_four` (already on main) |
| the genus-4 S5 surface is unique | true at the level of generating vectors | probe A: 120 generating vectors, **one** orbit under Aut(S5) = S5 |

So the mathematics is right and was already on main, except the uniqueness count, which is new.
By Riemann's existence theorem, one orbit means one genus-4 surface with an S5 action, namely
Bring's curve. Riemann's existence theorem is not in Mathlib, so this stays a probe result.

**The Euclidean hypothesis `hEuc`.** The Lean least-genus theorem keeps one hypothesis: S5 does not
act on a torus with a branched Euclidean signature. Probe F places every vector of each Euclidean
type with product 1 in an explicit proper subgroup:

| signature | vectors | proper subgroup holding them |
|---|---|---|
| (0;3,3,3) | 140 | A5 (all even) — **now in Lean**, `not_generate_of_pow_three` |
| (0;2,3,6) | 20 | a set stabiliser (intransitive) |
| (0;2,4,4) | 270 | 30 intransitive, 240 in a Frobenius group F20 |
| (0;2,2,2,2) | 3745 | 2680 intransitive, 1065 in A5 |

The (3,3,3) case is closed in Lean by parity. The other three are probe results. `hEuc` itself
stays a hypothesis of `s5_least_genus_four`, because tying a generating vector to a surface needs
Riemann's existence theorem.

**Circularity.** The argument is not circular, but it pins the genus only under an added premise.
It shows that *if* the surface carries a faithful S5 action *and* it is the least-genus such
surface, then g = 4 and the surface is Bring's curve. Neither premise is derived:

- the S5 action on the base curve is gap G2;
- "least genus" is a selection rule, not a consequence of anything in the corpus.

The corpus route (`genus_eq_four_of_A5_irreducible`) instead pins g = 4 from H¹ = 2W with W
irreducible, which is gap G3. The proposal swaps G3 for a minimality postulate. That is a
different premise, not a closure.

## 2. M3 proposal: q-deformed cellular trace

The proposal builds a trace on the cellular cochain complex of the Bring dart map, deforms the
boundary by q, and applies the Hopf trace formula.

**Already on main.** The cochain complex over any commutative ring with 30 invertible and the
S5 action on H¹ are in `BringH1Standard.lean`. The Hopf trace formula's linear algebra is in
`QOU/Core/HopfTraceFormula.lean` (bean `qou-h0zz`).

**Probe B, D: the undeformed complex.** V, E, F = 30, 60, 24; Betti numbers 1, 8, 1; H₁(X;ℤ) is
free. The Hopf trace character of H¹ is (8, −4, 0, 2, 2, 0, −2) on the classes
1, (2), (2,2), (3), (3,2), (4), (5), which is **2·(2,1³)**, i.e. two copies of the sign-twisted
standard representation. This agrees with `BringH1Standard`.

**The q-deformation does not exist S5-equivariantly.**

1. *Uniform weight.* Put transport q on every dart. Flatness round a face needs q⁵ = 1. S5
   invariance makes the weight constant, and the reverse dart must carry q⁻¹, so q² = 1. Hence
   q = 1. Lean: `invariant_dart_weight_trivial`, for transports in any group.
2. *Any rank-1 twist.* A rank-1 local system is a character of H₁(X;ℤ). It is S5-invariant only
   if the character factors through the coinvariants H₁(X;ℤ)_{S5}. Probe B computes these as
   **0**: free rank 0, and no torsion (checked by Smith normal form and by ranks mod 2, 3, 5).
   So every S5-invariant rank-1 local system on Bring's surface is trivial, and every
   S5-equivariant rank-1 "q-deformed boundary" is gauge-equivalent to the ordinary one.

A deformation that is not a local system, for example weights q^i on the i-th dart of each face,
breaks ∂² = 0 for q ≠ 1. So the only S5-equivariant q-deformed boundary is the ordinary boundary,
and the Hopf trace returns the ordinary H¹ = 2·(2,1³) at every q.

**Hecke side.** H₃(q) does not act on the cell complex by cellular maps. One can make it act on
cochains by choosing an isomorphism H₃(q) ≅ ℂ[S₃], which is not canonical, and then the Hopf
trace formula holds for every Hecke element by linearity. The resulting trace weights the S₃ blocks
by the multiplicities of H¹ restricted to S₃ (probe D):

| S₃ ⊂ S₅ | (3) | (2,1) | (1³) |
|---|---|---|---|
| Sym{0,1,2} | 0 | 2 | 4 |
| ⟨(0 1 2), (0 1)(3 4)⟩ | 2 | 2 | 2 |

In both classes the (1³) weight is nonzero. Convention D's Markov weight has y_(1³) = 0
(`ocneanuWeight_conventionD_eq_zero_of_three_rows`). So a cohomological trace of this kind is not
the convention-D Markov trace, for either embedding of S₃. This is a scope-(a) negative: it rules
out identifying the two traces block by block, not every possible bridge.

**The restriction claim.** The proposal states (2,1³)|S₃ = (1³) + (2,1). That has dimension 3,
and (2,1³) has dimension 4. Correct restrictions (probe E):

- to Sym{0,1,2}: 2·(1³) + (2,1);
- to the twisted S₃: (3) + (2,1) + (1³).

The 2026-12-03 external review marked this claim as right. It is off by one summand.

## 3. Summary

| item | verdict |
|---|---|
| M1b: (2,4,5) generates S5, least genus 4 | correct; already on main; uniqueness (one orbit) new |
| M1b: pins QOU's genus | only with two underived premises (S5 action = G2, minimality postulate) |
| M3: cochain complex and Hopf trace | correct; already on main |
| M3: q-deformed boundary | no S5-equivariant one exists beyond q = 1; H₁(X;ℤ)_{S5} = 0 |
| M3: Hecke trace bridge | non-canonical; its weights have y_(1³) ≠ 0, unlike convention D |
| M3: (2,1³)\|S₃ = (1³)+(2,1) | wrong by one summand |

Gaps still open: G2, G3, `qou-yslf`, and `hEuc` for (2,3,6), (2,4,4), (2,2,2,2) in Lean.

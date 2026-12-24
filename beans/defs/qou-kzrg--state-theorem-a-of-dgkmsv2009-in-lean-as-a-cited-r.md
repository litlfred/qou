---
# qou-kzrg
$schema: bean/1.0.0
title: State Theorem A of dgkmsv2009 in Lean as a cited result
status: completed
type: task
priority: high
tags:
    - cited-result
created_at: 2026-12-23T17:43:31Z
updated_at: 2026-12-24T07:30:06Z
parent: qou-5vkl
---

**121 block(s) of the paper cite this result or build on a block that does**, counted on main 2026-12-23: the blocks that cite it, or whose Lean uses a module citing it, and every block downstream of those through `uses[]`.

Blocks that cite it: `prop:brunnian-property-of-borromean`.

The count is an upper bound on reach. It does not say that each proof uses the result.

Claim: `deturck-melvin-gluck-komendarczyk-shonkwiler-2008-triple-lin#theorem:A` in `library/deturck-melvin-gluck-komendarczyk-shonkwiler-2008-triple-lin/candidates.json`.

Places that cite it:
- `folio/quantum-observable-universe/knots-particles-confinement/brunnian-property-of-borromean.md:3`

## Done when

- A Lean statement as a named hypothesis (no `sorry`, no `axiom`) carries the line `Cited result: <claim id>` for `deturck-melvin-gluck-komendarczyk-shonkwiler-2008-triple-lin#theorem:A`, marked `(part; missing: ...)` if it covers less than the source.
- **Before any proof starts, an agent other than the one who wrote the Lean statement reads it against the source and signs off here, by name and date.**
- `python3 scripts/library-claim-citation-audit.py` shows the result as stated, partial or proved.
- A Lean pull request has litlfred's yes on a card first.

2026-12-23T22:45Z, claimed by "Clear stalled milestone items, part 1" (https://claude.ai/code/session_01Qmmkt7PMZNBmBucEeLrTrE). Plan: (1) the first half, that the degrees of the characteristic map on the coordinate 2-tori are the pairwise linking numbers, from the linking integrals of #18504; (2) a definition of Pontryagin's nu and of Milnor's mu for three-component links, then the statement of the whole theorem for a second reader before any proof of the second half.

2026-12-23: (1) first half of Theorem A proved: `QOU.TripleLinking.degrees_charMap`, PR 18539, handed to the merge steward, issue #18538. (2) second half STATED, not proved: `QOU.TripleLinking.PontryaginEqTwoMilnor` in QOU/Transcendental/FluidDynamics/TripleLinking/TheoremA.lean, branch claude/triple-linking-statement-2026-12-23 at 295c1cf2ab. It covers all links and all linking numbers. The signs were checked numerically on five Borromean links (nu = 2 mu; scripts in /mnt/project-files/milestone-drain-2026-12-22/round5/triple-linking/). Waits for a second reader before the proof starts.

Second reading, 2026-12-23, by "Prove cited information and knot results in Lean" (lane R5-N7, https://claude.ai/code/session_01Qmmkt6Vx9S8JDg5t5LMy6H): **SIGNED**, for `QOU.TripleLinking.PontryaginEqTwoMilnor` in TripleLinking/TheoremA.lean at 295c1cf2ab, read against sections 0, 1 and 4 of the source (Theorem A, Remark 1, the definition of nu, Theorem B).

- **(1) nu.** `-rotL w v` is `w v w̄` (`rot x v = -x v x̄`, matrix checked). Maps of the 3-torus to the 2-sphere that agree on the 2-skeleton differ by such a `w`, and its degree is defined modulo 2 gcd(p, q, r), the source's indeterminacy; for gcd = 0 it is an integer, and `[ZMOD 0]` says that. By hand: `d(w i w̄)` at `w = 1` gives `g^*ω = π⁻¹ σ_j ∧ σ_k`, `dσ_i = -2 σ_j ∧ σ_k`, so the Hopf integral of `w ↦ w i w̄` is `-deg w`, as the file says. `det4` has the orientation of `1, i, j, k`.
- **(2) mu.** The third condition fixes `m`: two choices of `φ` differ by `α a + β b` on `z`, which vanishes on `Z` modulo `d`. `φ` exists since lk(X, Y) = 0 modulo `d`. The sign of the linking number does not matter (`(a, b) ↦ (-a, -b)` fixes `z`); the order of the product of loops does, and first-then-second with `z + z' + a b'` gives `xyx⁻¹y⁻¹ ↦ +1`.
- **(3) Sign, checked independently** (second_reader_sign_check.py in the project files): X and Y two round circles with disjoint discs, Z a curve that crosses the discs in the order `x y x⁻¹ y⁻¹`, so mu = +1 without any diagram convention. The Hopf integral of the characteristic map, from exact solid angles on grids of 96³ and 128³, is 2.000007 and 2.000004; the other projection of the Grassmannian gives the same. So nu = +2 mu.
- **(4) Links.** C¹ simple closed curves with non-zero velocity are enough for the source's statement.

2026-12-23, plan of the proof of `PontryaginEqTwoMilnor` (statement signed at 295c1cf2ab):
1. Indeterminacy: w = exp(2 pi (a.x) g') commutes with g' and has degree +-2 a.(p,q,r), so nu is defined at best modulo 2d; the converse needs step 2.
2. For fixed X, Y the characteristic map is a map from the complement U to Maps(T^2, S^2). Invariants of loops of such maps: the two degrees, and nu with the composition law z(ll') = z + z' + 2(product of degrees), modulo 2r.
3. The loops in U are products of conjugates of meridians of X and Y (cone over a loop from a generic point; the crossing files of MathlibExt/GaussLinking do the count already). This gives the uniqueness of mu, and with step 2 its existence and nu = 2 mu when only Z changes.
4. Two links with the same linking numbers are joined by a chain of links in which one component changes at a time and all linking numbers stay the same (choose Z'' and then Y'' with the right linking numbers with both links).
5. The invariance of mu under cyclic permutations, for the steps in which X or Y changes. The braid version is `milnor_triple_number`, item 3.
Size: several thousand lines.

2026-12-23, step 1 of the plan is PROVED in Lean (branch claude/pontryagin-invariant-2026-12-23): `sphDeg_mul`, `sphDeg_homotopy`, `sphDeg_expMap`, `exists_lift_homotopy`, `isPontryagin_iff`, `pontryagin_modEq` (the values of nu(g, g_L) are one residue class modulo 2 gcd(p,q,r), if there is one). Method: a homotopy of w G w^-1 lifts to a homotopy of w; no classification theorem is used.
Improved plan for steps 2 and 3 (sketch, not checked in Lean): fix X, Y. For a loop c in the complement U lift F o c : T^2 x [0,1] -> S^2 to w with w_0 = 1; w_1 commutes with f = F_{Z(0)}, so w_1 ~ exp(2 pi (a s + b t) f). This gives a map pi_1(U) -> {(a,b,nu)} with nu(cc') = nu + nu' + 2 (product of degrees), modulo 2d. The parity of nu is then a homomorphism to Z/2, so it is a function eps a + eps' b of the linking numbers, and phi = (nu - eps a - eps' b)/2 has the properties of `IsMilnor`. So the existence of phi follows from nu and from H_1(U) = Z^2 (a loop with linking numbers 0 is a product of commutators), without the values on meridians; the same fact gives the uniqueness of mu. 2(k-k') = nu follows when only Z changes. Still open: the steps in which X or Y changes (cyclic invariance of mu, or a comparison with a standard third component).

PLAN FOR THE SECOND HALF, revised 2026-12-24 (replaces steps 2b-5 of the earlier note). Step 2a is proved: exists_int_sphDeg on branch claude/triple-linking-statement-2026-12-23.
T1. Degree of continuous periodic maps w : T3 -> S3 through C1 approximants: homotopy invariant, additive under products, additive under concatenation in u when the slices at u = 0 agree. IsPontryagin iff a continuous w exists.
T2. Loops at b in U = S3 minus X and Y: C1 representatives constant near the ends; linking numbers add under concatenation.
T3. F_c(s,t,u) = char(X s, Y t, c u) = w f w^-1 with w = 1 at u = 0 and w = exp(theta f) at u = 1; theta has the winding numbers given by the linking numbers of c. Sign by one explicit example (omega = exp(pi s i) a exp(pi s i) a^-1, a = exp(pi u j / 2)); no smoothing.
T4. The commutator [w', exp(theta f)] = exp(theta F_c') exp(-theta f), so its degree is given by sphDeg_expMap and sphDeg_mul: it is 2 (a b' - a' b) up to sign. This is the composition law.
T5. H1: any homomorphism from pi1 of the complement of disjoint C1 knots to an abelian group is a combination of linking numbers (local potentials near the knots, Cech argument on S3, no transversality). Meridians have linking number 1. Hence mu exists (z is even: hom to Z/2 vanishing on x, y) and is unique.
T6. Changing X with Y fixed: compare Z with Z0 = x^q y^p, where mu = 0 mod d. The difference E(p,q) = q i + p j mod 2d with i, j defined mod 2; i and j are even by the cyclic symmetry of the characteristic map and the result for the third component. So nu = 2 (mu - mu').
T7. Chain of links that change one component at a time: rotate L' off L, take embedded C1 curves with prescribed linking numbers (generic perturbation).

2026-12-24: the first half and the indeterminacy of nu are on main (#18539, #18570, merged 00:56Z). The second half is PROVED in full, PR #18633: QOU.TripleLinking.pontryagin_eq_two_milnor, the statement signed by the second reader, now as a theorem with no cited or assumed part (axioms propext, Classical.choice, Quot.sound). Complete this bean when #18633 merges. https://claude.ai/code/session_01Qmmkt7PMZNBmBucEeLrTrE

2026-12-24: #18633 merged at 07:28Z (2ec236a101). Both halves of Theorem A are on main, proved with no cited or assumed part. https://claude.ai/code/session_01Qmmkt7PMZNBmBucEeLrTrE

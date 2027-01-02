# The twisted Dirac operator under the 2-3 move

Date: 2027-01-02. Status: research note, draft. Work item `qou-vwl3`. No page text, no measured value.
Asked by swarm manager #2, after the owner: "teisted dirac is what we use for non-anelian stokes on
tetrahedra too".

**Honest ordering note.** The rule below was written into the probe's docstring before its first run,
but it was not committed on its own before computing, as the other notes were. It is recorded here as
written then, unchanged.

## 1. Rule

- Complexes. The corners are 0, 1, 2 (the shared triangle) and 3, 4 (the tips).
  - Two tetrahedra {0123}, {0124}: 9 edges, 7 faces, 2 cells.
  - Three tetrahedra {0134}, {0234}, {1234}: 10 edges (adding edge 34), 9 faces, 3 cells.
  - The boundary sphere (6 faces) is the same for both.
- Operator. Edges carry U(1) transport, and faces follow `twisted-plaquette-curvature`: the face is
  based at its smallest corner.
- **Missing rule, supplied by me.** The book fixes a base only for faces. I base each cell at its
  smallest corner and transport each face of the cell to that base along the direct edge, which exists
  inside a simplex.
- Reported quantities:
  - W = ½ log det′ D²;
  - tr D⁴;
  - the Ray–Singer combination T = ½ Σ_k (−1)^(k+1) k log det′ Δ_k, where Δ_k is the degree-k block of D².
- Backgrounds:
  - (a) flat on all 10 edges (pure gauge);
  - (b) flat on the 9 old edges, with a turn φ on the new edge 34; then all three faces around 34
    carry the same turn φ;
  - (c) generic phases on the 9 old edges.

## 2. Results

Probe: `computations/probes/twisted_dirac_two_three_move_probe.py`, mpmath dps 40.

1. **W is not invariant, even at a flat connection.** With cells, ΔW = 3.42960 at φ = 0. Without
   cells, ΔW = 2.22562. In background (b), ΔW depends on φ: 3.4296, 3.3398, 3.0739, 2.1021 and 1.2119 at
   φ = 0.001, 1/2, 1, 2 and π. tr D⁴ goes from 422 to 566 at flat, and it also moves with φ. So W and
   tr D⁴ count cells; they are not invariants of the 2-3 move.
2. **T is invariant under the 2-3 move at a flat connection, exactly.** Both complexes give
   T = 0.80471895621705 = ½ log 5. The difference is below 10⁻³⁹. This is what torsion does, and it does
   not depend on the cell rule, because a flat connection transports the same way along every path.
3. **With a turn φ on the new edge, T changes, by a function of φ alone.** In background (b) the
   change is the same for two different gauges (seeds 7 and 11, agreeing to every printed digit):

   | φ | ΔT | ΔT/(2 − 2cos φ) |
   |---|---|---|
   | 0.001 | 1.8000e−7 | 0.18000001 |
   | 1/2 | 0.0448784 | 0.183301 |
   | 1 | 0.177600 | 0.193170 |
   | 2 | 0.650294 | 0.229600 |
   | π | 1.046323 | 0.261581 |

   So ΔT starts as 0.18·(2 − 2cos φ) ≈ 0.18 φ², a Wilson-type term in the turn around the new edge, and
   is not exactly of that form at larger φ.
4. **That function depends on the missing cell rule.** Relabelling the corners as v → 4 − v changes
   which corner each cell and face is based at. With the same turn, it gives ΔT = 5.1e−7 at φ = 0.001
   (leading coefficient about 0.51 rather than 0.18), 0.5210 at φ = 1 and 2.2308 at φ = 2. The flat
   invariance of item 2 survives the relabelling; the φ-dependence does not.
5. Background (c), generic phases on the old edges: W and tr D⁴ change by amounts that depend on all
   the face turns. I did not separate a part that depends only on the turn around 34.

## 3. Answers to the questions

- **(1) Is it invariant?** log det′ D² (W) is not invariant, not even at flat, and neither is tr D⁴.
  The torsion combination T is invariant at flat (½ log 5 on both sides), so the tenth edge carries no
  weight there, as in the state sum of PR #22828.
- **(2) Does it see only the turn around the new edge?** For T, in a background flat on the old edges,
  yes: ΔT is a function of φ alone, gauge invariant, and vanishes at φ = 0. But its form depends on
  the cell base rule, which the book does not fix. So it is not yet a process of the book. For W the
  change is dominated by counting cells.
- **(3) General d, e.** Not done.
- Rule dependence: the invariance at flat does not depend on the rule. The function of the turn does.

## 4. What this means for the picture

The twisted Dirac operator alone gives an invariant of the 2-3 move only through the torsion
combination, and only at a flat connection. A turn around the new edge is seen, but the weight depends
on a transport rule for solid cells that the book does not give. A rule for cells is the missing input.
With it fixed, (2) would become a definite function of φ.

## 5. Lean, parts A to C (owner: "go ahead and start to fromalize them", "prove on genreal QOU models")

File `QOU/BraidsAndKnots/LegsKoszulSimplex.lean`: lean-direct, `-DautoImplicit=false`, exit 0, no `sorry`.

**A. Legs (any ring, any finite set of letters).** Suppose "add" legs m_i and "remove" legs c_i satisfy
the anticommutation relations (`CAR`). Then:
- `legs_sum_sq`: (Σ(m_i + c_i))² = n;
- `add_sq_zero`, `remove_sq_zero`: d² = 0 and ∂² = 0;
- `add_remove_anticomm`: d∂ + ∂d = n;
- `charge_comm`: a charge Q = Σ w_i (m_i c_i), which is a two-leg operator, with weights in any
  commutative ring, satisfies [Q, m_j] = w_j m_j, so charge lines act as grading weights on the letters;
- `CAR.twist`: a potential of units on the letters keeps all the relations.

`exteriorCAR`: the exterior algebra of *any* module over a commutative ring is a model. The legs are
left multiplication by ι(e_i) and contraction by d_i, with d_i(e_j) = δ_ij (Mathlib
`CliffordAlgebra.contractLeft`). Hypotheses used: the relations only. For a general model, the letters
are any finite family, for instance the degrees of a list of fundamental strands added up, and the
weights are arbitrary. The Standard Model is one choice of list and weights. No q enters: the legs
are exact at q = 1.

**B. The simplex, and which operator it is.**
- On Λ(V) with V free on the n corners, d = Σm_i is multiplication by θ = Σe_i. This is the simplicial
  coboundary of the full simplex with the empty cell included, in the sign convention of the wedge.
  ∂ = Σc_i is its adjoint in the orthonormal cell basis. So D = d + ∂ is the untwisted Hodge–Dirac
  operator of the augmented simplex (`curved-hodge-dirac-square`, with the trivial connection), and
  D² = n. This identification is stated in the file's docstring, not formalised as a chain isomorphism.
- **It is not the same operator as `prop:koszul-dirac`.** The book's Koszul operator acts on
  K_N = ⊕ S^p ⊗ Λ^j and gives (d + ∂)² = ⟨N⟩, the number N of strands in the degree at q = 1. The simplex
  operator gives n, the number of corners, in every degree. The two agree on the multilinear part of
  K_N, where each of the n letters occurs exactly once (so N = n): choosing which letters are exterior
  is choosing a face. So they agree only in the count, on that part.
- **Where the twist enters.** With edge transport, the component of d that adds corner i to the face S
  picks up the transport between the bases of S and S ∪ {i}. For a transport that comes from a
  potential on the corners, this is `CAR.twist` and nothing changes. Otherwise the relations fail by the
  face turns: the Wilson term of §7 of the twisted-Dirac note.
- **For a Hecke strand.** koszul-dirac gives ⟨N⟩ = r^(N−1)[N]_q, which depends on the degree N. The
  relations of part A, which give a constant n, do not hold there. So the simplex picture does not
  survive at q ≠ 1; only its count at q = 1 does.

**C. Stokes for the new edge, abelian (phases in any additive commutative group).**
- `bianchi`: every tetrahedron has F_bcd − F_acd + F_abd − F_abc = 0.
- `turns_around_new_edge`: after the 2-3 move, the turns of the faces 134 and 234 differ from that of
  034 by turns of the boundary faces 013, 014, 023, 024 only.
- `turns_equal_of_boundary_flat`: if those boundary faces have turn 0, the three faces around edge 34
  share one turn φ. That is exactly the background (b) of §2, where ΔT was a function of φ alone.
- Not done: the non-abelian case. There the face turns must be transported to a common corner, and for
  faces inside a solid cell the book gives no rule, the same missing rule as §2 item 4. The turns of the
  two original tetrahedra add nothing in the abelian case: by `bianchi` their boundary turns sum to
  zero identically.

## 6. Addendum (checker, 2027-01-02)

- The flat torsion is exact: with exact integers, exp(2T) = 5 on both complexes, so T = ½ log 5 exactly,
  not only to 39 digits. The checker reproduced ΔW = 3.42960, the table of §2 item 3 and the relabelled
  values 0.5210 and 2.2308.
- **The weight of the turn depends on the face rule as well as on the cell rule.** With the book's face
  rule (the last edge run backwards, with factor −H) the leading coefficient is 0.18, as in §2. If the
  last edge of a face is taken directly instead (factor −1), it is −0.06, so even the sign changes, and
  0.27 after relabelling. The book fixes the face rule (`twisted-plaquette-curvature`), so the values of
  §2 stand for that rule, but the weight depends on both the face rule and the cell rule.

## 7. Lean moved for the strangler ratchets (2027-01-02)

The strangler ratchet diff found stage-T3 crossings in `LegsKoszulSimplex.lean`. The legs part (A), with
the relations `CAR`, `legs_sum_sq`, `add_sq_zero`, `remove_sq_zero`, `add_remove_anticomm`,
`charge_comm`, `CAR.twist` and the model `exteriorCAR`, now lives in `MathlibExt/ExteriorLegs.lean`
(namespace `MathlibExt.ExteriorLegs`), with unchanged statements. `LegsKoszulSimplex.lean` keeps part C
(Stokes). Part B was prose only and is unchanged.

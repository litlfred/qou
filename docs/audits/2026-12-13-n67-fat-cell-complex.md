# N67 (uniformly fat cell complex): derived given the periodic lattice; recommend merging into N64

Date 2026-12-13. Issue #14177. Preregistration:
[`2026-12-13-n67-fat-cell-complex-preregistration.md`](2026-12-13-n67-fat-cell-complex-preregistration.md)
(committed before any Lean was compiled).

## Summary

N67 says the lattice cell complex is uniformly fat (Cheeger, Müller and Schrader 1984), so the
combinatorial Hodge Laplacian and torsion converge under refinement (row 33). It is not an
independent choice. Fatness is automatic for any cell complex that is periodic (finitely many cells
up to translation) in the coordinates where lengths are measured, and is preserved by homothetic
refinement. The lattice that N64, N65 and N66 already use is of that kind: periodic symbols on
`Z^d`, uniform step `λ = ln q` in the dilation coordinate, and the row-33 cell is one fixed
tetrahedron in the cube with the fixed cometric `diag(t^-2, t^-2, t^4)`. What N67 adds beyond that
is the refinement (mesh to zero), and that half is not available at fixed `q0`, which N64 already
records. Recommendation: retire N67, merged into N64.

Fatness is not automatic for every lattice, though: the product lattice with geometric axes
`q^Z × q^Z` in Euclidean coordinates is not uniformly fat (proved). So the reduction rests on a
fact about the lattice (periodic in the measuring coordinate), and that fact is the one N64 states.

## Literature (read first)

- Cheeger, Müller, Schrader, *On the curvature of piecewise flat spaces*, Commun. Math. Phys. 92
  (1984) 405-454: fatness `θ(σ) = inf_τ vol(τ)/diam(τ)^dim τ`; Regge curvature converges to scalar
  curvature along uniformly fat sequences with mesh to zero.
- Freudenthal, *Simplizialzerlegungen von beschränkter Flachheit*, Ann. of Math. 43 (1942) 580-583:
  the iterated standard subdivision of the cube has bounded flatness (is uniformly fat). This is the
  classical source of the positive half.
- Kuhn, *Some combinatorial lemmas in topology*, IBM J. Res. Dev. 4 (1960) 518-524: the cube splits
  into `d!` simplices `0, e_π1, e_π1 + e_π2, …`, and their `Z^d` translates triangulate `R^d`.
- Saucan, *Fat triangulations and differential geometry*, arXiv:1108.3529 (survey).
- Dodziuk, *Finite-difference approach to the Hodge theory of harmonic forms*, Amer. J. Math. 98
  (1976) 79-104 (combinatorial Hodge theory converges under fat refinement).

None of these is in `library/`; the citation keys are to be added with the paper wording.

## Results (preregistered predictions in brackets)

Lean, both files `lean -DautoImplicit=false -s 65536` exit 0, no `sorry`, `#print axioms` shows only
`propext`, `Classical.choice`, `Quot.sound`. Strangler ratchets clean (13 of 13).

- **P1 [holds]: held.** `QOU/Units/FatKuhnLattice.lean`, over any commutative ring, no matrices.
  Consecutive Kuhn edge vectors are indicators of disjoint blocks (`consecutive_eq_block`), pairwise
  orthogonal (`consecutive_orthogonal`), with squared length the block length
  (`consecutive_self`). Base edge vectors are their partial sums (`fromBase_eq_sum`), and
  Gram–Schmidt returns the consecutive vectors (`gramSchmidt_residual`). So the face Gram
  determinant is the product of block lengths. Squared distance between Kuhn vertices `i ≤ j` is
  `j - i` (`kuhnVertex_sub`, `dot_block_self`).
- **P2 [holds]: held.** `fatness_bound`, `kuhn_face_fat`: `(∑ m)^k ≤ d^k ∏ m`, i.e.
  `θ² ≥ 1/((k!)² d^k)` on every face of every Kuhn simplex.
- **P3 [holds]: held.** `dot_smul_smul` (scaling multiplies every pairing by `a²`), `dot_perm`
  (coordinate permutations preserve it). Hence the fatness quotient is invariant under the
  refinements `a = 1/N`.
- **P4 [holds]: held.** `QOU/Transcendental/Units/FatGeometricProductLattice.lean`,
  `geometric_product_not_fat`: the fatness quotient of the cell with sides `q^n (q-1)`, `q-1` tends
  to `0` (bounded by `q^(-2n)`). Scope (a): this is for the complex whose cells are those
  rectangles, triangulated without added vertices; refining the long side would change the complex.
  Contrast `uniform_square_fat` (ring identity): a square cell has the constant quotient `1/4`.
- **P5 [holds]: held.** Nothing here uses the causal prefix lattice of PR 14117; that lattice
  carries no metric, so fatness does not apply to it.

## What is cited rather than proved

- That every simplex of the Kuhn triangulation is a translate of a coordinate permutation of the
  standard one (Kuhn 1960).
- The Gram–Schmidt volume formula `(k!)² vol_k² = ∏ |residual_j|²`.
- That a fixed invertible linear map (such as the row-33 cometric) keeps a uniformly fat complex
  uniformly fat, with the constant changed by a factor depending only on the map's condition number.
- No continuum limit is taken; the mesh-to-zero half stays with N64.

## Register edit proposed (sent to the "Close the N-table choices" thread)

Move N67 to Retired: "Derived given the periodic lattice of N64: a cell complex with finitely many
cells up to translation, refined homothetically, is uniformly fat with one constant (Freudenthal
1942; for the Kuhn triangulation of `Z^d`, `θ² ≥ 1/((k!)² d^k)`, Lean `QOU.Units.FatKuhnLattice`).
What remains is the refinement itself, which is N64. A product of geometric axes in Euclidean
coordinates is not uniformly fat (Lean `geometric_product_not_fat`)." Rests on: N64. The paper
wording waits for the owner.

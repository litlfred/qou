# N67 (uniformly fat cell complex): preregistration

Date 2026-12-13, written before any Lean was compiled or any number computed.
Thread "Derive N67 fat cell complex". Issue and PR linked from the audit doc.

## The choice

N67, register row: "the lattice cell complex is uniformly fat in the sense of Cheeger, Müller and
Schrader, so its combinatorial Hodge Laplacian and torsion converge to the smooth ones under
refinement (row 33). No braid relation fixes the shapes of the cells."

## Literature read first

- Cheeger, Müller, Schrader, *On the curvature of piecewise flat spaces*, Commun. Math. Phys. 92
  (1984) 405-454. Fatness of a simplex sigma: theta(sigma) = inf over faces tau of
  vol(tau) / diam(tau)^dim(tau). A sequence of triangulations is uniformly fat if theta is
  bounded below by one constant on every simplex of every member. Regge curvature converges to
  scalar curvature, as measures, along uniformly fat sequences with mesh -> 0.
- Freudenthal, *Simplizialzerlegungen von beschränkter Flachheit*, Ann. of Math. 43 (1942)
  580-583: the standard (Freudenthal-Kuhn) subdivision of the cube, iterated, has bounded
  flatness, i.e. stays uniformly fat.
- Kuhn, *Some combinatorial lemmas in topology*, IBM J. Res. Dev. 4 (1960) 518-524: the cube
  [0,1]^d splits into d! simplices 0, e_{pi1}, e_{pi1}+e_{pi2}, ..., (1,...,1); the translates by
  Z^d triangulate R^d.
- Saucan, *Fat triangulations and differential geometry*, arXiv:1108.3529 (survey).
- Whitney, *Geometric Integration Theory* (1957); Dodziuk, Amer. J. Math. 98 (1976) 79-104
  (combinatorial Hodge theory converges under fat refinement).

Corpus: N64, N65, N66 rows; `QOU.Units.NaiveLatticeContinuum` (the lattice symbols are periodic,
Z^d corners); `tetrahedral-drift-sweedler-mean-and-euler-operator` (row-33 cell: regular
tetrahedron inscribed in the cube, uniaxial cometric diag(t^-2, t^-2, t^4)); continuum audit
2026-12-13 (T3: "held as a reduction"). Aether causal-filtration work (PR 14117): its causal
prefix lattice carries no metric, so it does not bear on fatness (prediction P5).

## Tests and predictions

- **P1 [holds].** Standard Kuhn simplex in R^d, vertices v_i = indicator of {j < i}. For a face
  with vertex indices s_0 < ... < s_k, the consecutive edge vectors are indicators of disjoint
  blocks, so the Gram matrix is diagonal with the block lengths m_j and det = prod m_j.
  Changing to edge vectors from the base vertex is a lower unitriangular change of basis and
  does not move the determinant. Squared distance between vertices i < j is j - i.
- **P2 [holds].** With every m_j >= 1 and sum m_j <= d: (sum m)^k <= d^k * prod m. Since
  vol_k^2 = det/(k!)^2 and diam^2 = sum m, this is theta^2 >= 1/((k!)^2 d^k) on every face.
- **P3 [holds].** Homothety v -> a v multiplies the k-face Gram determinant by a^(2k) and the
  squared diameter by a^2, so theta is unchanged. Coordinate permutations and translations are
  isometries. Hence the Kuhn triangulation of Z^d and all its refinements by a = 1/N are
  uniformly fat with the P2 constant.
- **P4 [holds, the negative half].** Not every lattice is fat: the product q-geometric lattice
  (cells [q^n, q^{n+1}] x [q^m, q^{m+1}] in Euclidean coordinates, q > 1) has cells of aspect
  ratio q^{n-m}; the 2-cell fatness quotient area^2/diam^4 = x/(1+x)^2 (x = q^{2(n-m)}) goes
  below every positive constant. So fatness depends on WHICH coordinates the cells are periodic
  in, and is not automatic for every lattice the model could name.
- **P5 [holds].** No result here uses the causal prefix lattice of PR 14117.

## Predicted verdict

N67 reduces to "the cell complex is periodic (finitely many cells up to translation) in the
coordinate in which the lattice step is uniform", which is the lattice N64, N65 and N66 already
use (periodic symbols on Z^d, uniform step lambda = ln q in the dilation coordinate). Given that,
uniform fatness is a theorem, not a choice. The refinement half (mesh -> 0) is not available in
the model at fixed q0, which is already N64. Recommendation to the register thread: retire N67,
merged into N64. If the model ever embeds the q-lattice as a product of geometric axes in
Euclidean coordinates, P4 shows fatness fails and N67 would be false, not merely chosen.

No empirical input enters any statement. The Lean is ring-first (Gram over a commutative ring,
integer inequality); only P4 is archimedean and uses an ordered archimedean field.

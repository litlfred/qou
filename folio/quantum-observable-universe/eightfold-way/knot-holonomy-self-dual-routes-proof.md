Both routes run through one bottleneck: a self-dual candidate has only real or quaternionic simples,
and such an object cannot pass the gate in odd dimension. So the work is to show each construction
is self-dual, and then to apply the parity bound once.

*The gate in odd dimension.* By (c), every simple occurring in a self-dual candidate has real or
quaternionic type. A real simple carries a symmetric invariant form, so even one copy puts a
singlet in $\mathrm{Sym}^2$; a passing candidate has none. A quaternionic simple contributes a
singlet as soon as it occurs twice, so it occurs at most once, and by (d) it has even dimension.
A passing self-dual candidate is therefore a sum of distinct even-dimensional simples, of even
dimension, and not of dimension $3$ (`selfDual_candidate_not_three`, from
`Sym2GateFSTrichotomy.even_dimOf_of_selfDual`).

*The symmetric square.* Let $V$ be self-dual, as (a) says $\rho_2$ is. Applying $\mathrm{Sym}^2$ to
$V^{*} \cong V$ gives $\mathrm{Sym}^2(V^{*}) \cong \mathrm{Sym}^2 V$, and (b) identifies
$\mathrm{Sym}^2(V^{*})$ with $(\mathrm{Sym}^2 V)^{*}$; composing, $(\mathrm{Sym}^2 V)^{*} \cong
\mathrm{Sym}^2 V$ (`symSquare_selfDual_of_selfDual`, `induced_is_selfDual`). No property of the knot
enters.

*The amphichiral holonomy.* Input (e) says $\bar\rho_K \cong \rho_{\mathrm{mirror}\,K}$ for every
$K$. For an amphichiral knot $\mathrm{mirror}\,K = K$, and substituting gives
$\bar\rho_K \cong \rho_K$: the holonomy is self-dual (`selfDual_of_amphichiral`).

In each case the self-dual representation meets the bottleneck, so if it passes the gate its
dimension is not $3$. The Lean theorem
`KnotHolonomySelfDualRoutes.knot_holonomy_self_dual_routes` states exactly this, with (a), (b),
(e), the reading (c) and (d) as named hypotheses (`SelfDualSource`, `SymSquareDualCompatible`,
`MirrorConjugate`, `hread`, `QuaternionicEvenDim`) and both conclusions as one conjunction. The
reading (c) is kept separate from self-duality because $\rho \cong \rho^{*}$ and a Frobenius--Schur
label are different assertions: a sum $U \oplus U^{*}$ of a complex simple and its dual is
self-dual without satisfying (c).

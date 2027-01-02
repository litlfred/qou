*Let $k$ be a field of characteristic zero in which every element has a cube root, and let
$\rho \colon B_3 \to \mathrm{GL}_3(k)$ be an absolutely irreducible representation of the three-strand braid group whose image
is finite modulo scalars and which is not projectively self-dual. If $\rho(\sigma_1)^n$ is a scalar for some odd $n$, then
$\rho(\sigma_1)^m$ is a scalar if and only if $7 \mid m$. Over $\mathbb{C}$ the statement holds for every irreducible $\rho$.*

This is [the primitive conductor-seven theorem](#prop:primitive-braid-rep-conductor-seven) with primitivity replaced by a
condition on one number, the projective order of $\rho(\sigma_1)$ being odd, at the cost of assuming that every element of
$k$ has a cube root. A primitive representation has conductor $7$, which is odd, so with cube roots the odd condition is
implied by primitivity; that a monomial representation has conductor divisible by $2$ or $3$ (its permutation part is a
transposition or a $3$-cycle) is elementary but not checked in Lean.

The odd condition cannot be dropped: the monomial representation with image $(\mathbb{Z}/7)^2 \rtimes S_3$ in the scope note
of that theorem has conductor $14$ (braid relation, scalar commutant and non-self-duality by eigenvalues are checked in Lean;
finiteness, irreducibility and the conductor by hand, from $\rho(\sigma_1)^2 = \mathrm{diag}(\zeta^2, \zeta^6, \zeta^6)$).
The cube roots cannot be dropped either: over $\mathbb{Q}$, $Y(x, y, z) = (2z, x, y)$ and $X = \mathrm{diag}(-1, 1, 1)$ give
$\rho(\sigma_1) = YX$, $\rho(\sigma_2) = XY$, absolutely irreducible, finite modulo scalars and monomial; an invariant
form would need a rational cube root of $4$, so it is not projectively self-dual, yet $\rho(\sigma_1)^3 = -2$, conductor
$3$ (checked by hand).

No classification of finite groups is used. So the cited inputs behind the odd-conductor premise for flavour (Blichfeldt's
list, the structure of imprimitive groups, the spherical bound) are not needed for the implication from odd conductor to
$7$ over $\mathbb{C}$; the QOU premise file is not yet updated, and the premise itself stays a premise: nothing derives that
the flavour twist has odd projective order.

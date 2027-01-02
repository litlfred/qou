*The discrete color symmetry $\mathrm{PSL}(2,7)$ arises from the octonionic
automorphism group $G_2$ via the Fano plane, whose incidence structure
encodes the octonion multiplication table: it is
[a quotient of a subgroup of order $1344$ of $G_2$, and this quotient does not split](#prop:fano-symmetries-lift-to-octonions).
The :refterm[octonion algebra]{#octonion-algebra} is taken
as an external input: it is not constructed from the categorical :refterm[aether]{#meqou-annexes:aether},
and the attempt to connect the two --- the bridge group
$S_4 \subset S_5 \cap \mathrm{PSL}(2,7)$ carrying local Fano data from the
Bring surface to the Klein quartic --- is refuted below.*

> **Scope.** Four steps are proved in full. First, in the Frobenius--Schur
> singlet count for $\mathrm{Sym}^2$ \cite{frobenius-schur1906}, taken as the
> model, a three-dimensional object that passes the $\mathrm{Sym}^2$ gate
> contains a complex-type irreducible. Second, the Günaydin--Gürsey colour
> triple is of complex type: it carries no nonzero $\mathfrak{su}(3)$-invariant
> bilinear pairing, so $\mathbf{3} \not\cong \bar{\mathbf{3}}$ and
> $\mathrm{Sym}^2(\mathbf{3})$ has no singlet. Third,
> [the lift of the Fano collineations and the action of a point stabiliser](#prop:fano-symmetries-lift-to-octonions).
> Fourth, [the pencil of $S_4$-invariant quartics, its singular members, and
> the absence of an $S_4$-stable pair of points](#prop:octahedral-quartic-pencil). The rest --- the
> comparison with the Fermat curve, the count of isomorphism classes in the
> pencil, the geometry of the pinch and the $\mathrm{PSL}(2,7)$ character
> data --- is established by the arguments of the proof and by
> exact-arithmetic computation.

**The $S_4$ bridge mechanism.**
The Bring surface $\Sigma_4$ (genus 4) has automorphism group $S_5$.
The Klein quartic $\Sigma_3$ (genus 3) has automorphism group
$\mathrm{PSL}(2,7)$ of order $168 = 84(3-1)$, the Hurwitz bound.
The group $S_4$ is the maximal common subgroup:

1. $S_4 \subset S_5$ as the stabilizer of one letter (index 5).
2. $S_4 \cong \mathrm{Stab}(\mathrm{pt})$ in $\mathrm{PSL}(2,7)$
   acting on the 7 Fano points (index 7).

The point stabilizer $S_4$ preserves the *local Fano structure*
at the fixed point: the 3 lines through that point, encoding the 3
octonion multiplication triples involving the corresponding imaginary
unit.  [The following is proved](#prop:fano-symmetries-lift-to-octonions):

- $S_4$ acts transitively on the 3 lines through the fixed point,
- $S_4$ acts transitively on the 4 lines not through the fixed point,
- $S_4$ acts transitively on the 6 remaining Fano points,
- the 3 local lines partition the 6 remaining points into 3 pairs.

**Conjectured genus degeneration.**
The derivation chain from Bring to Fano is:
$$
  \underbrace{\Sigma_4}_{g=4,\; S_5}
  \;\xrightarrow{\text{pinch}}\;
  \underbrace{\Sigma_3^{\mathrm{nod}}}_{g_{\mathrm{arith}}=4,\; S_4}
  \;\xrightarrow{\text{normalize}}\;
  \underbrace{\Sigma_3}_{g=3,\; \mathrm{PSL}(2,7)}
$$
Pinching an $S_4$-invariant 1-cycle on $\Sigma_4$ produces a nodal curve
of arithmetic genus 4 but geometric genus 3.  The $S_4$ symmetry
survives the pinch (it fixes the vanishing cycle).  On the
normalization $\Sigma_3$ of genus 3, the Hurwitz bound gives
$|\mathrm{Aut}| \leq 84(3-1) = 168$, which $\mathrm{PSL}(2,7)$ attains.

**The gap in this argument.**  The Hurwitz bound is an
*upper* bound; it does not force the automorphism group to be
$\mathrm{PSL}(2,7)$, and the generic genus-3 curve has small or trivial
automorphism group.  That $S_4$ embeds in $\mathrm{PSL}(2,7)$ as a point
stabilizer shows the enhancement is *available*, not that it
*occurs*: nothing here rules out the normalization being a genus-3
curve whose automorphism group is exactly $S_4$, or any other group
containing $S_4$.  Maximality of the enhancement does not select it.

**The $S_4$ bridge cannot select the Klein quartic.**
A stronger negative than the Hurwitz error: the $S_4$ datum has no
separating power at all.  The Fermat quartic $x^4 + y^4 + z^4 = 0$ is a
genus-3 curve whose automorphism group $(\mathbb{Z}/4)^2 \rtimes S_3$ of
order $96$ *also* contains $S_4$ --- exhibited as $V_4 \rtimes S_3$
and verified by exact computation in $\mathbb{Z}[i]$ arithmetic
(element-order profile
$\{1{:}1,\, 2{:}9,\, 3{:}8,\, 4{:}6\}$, $V_4$ normal, $S_3$ inducing the
full symmetric action on $V_4 \setminus \{1\}$).  So even a fully correct
argument that the normalization has genus $3$ and inherits $S_4$ stops
short of the Klein quartic, because at least one other genus-3 curve
satisfies both conditions.

**The competitor set is in fact infinite.**  Fermat is not an
isolated coincidence.  The $S_4$-invariant ternary quartics form
[a two-dimensional space](#prop:octahedral-quartic-pencil), so the genus-3 curves admitting $S_4$ contain an
entire *pencil*

$$
C_t : x^4 + y^4 + z^4 + t\,(x^2 y^2 + y^2 z^2 + z^2 x^2) = 0 ,
$$

with parameter $t$ (not $\lambda$, which throughout this chapter denotes a
partition), smooth --- hence of genus $3$ --- for every $t$ outside
$\{2,\, -2,\, -1\}$, with Fermat the single member $t = 0$.  The
fibres of $t \mapsto [C_t]$ in moduli are finite, so
infinitely many pairwise non-isomorphic genus-3 curves carry a faithful
$S_4$ action.  For the last step only
*finiteness* of the automorphism group is used --- the sharp Hurwitz
bound is deliberately avoided here, for the reason given above.  The
$S_4$ bridge therefore fails not only to choose between two
candidates, but to cut a $\mathbb{P}^1$ down at all.

Identifying the normalization therefore cannot be reduced to telling
Klein and Fermat apart.  Many invariants do that --- the
automorphism-group order alone separates them, $168$ against $96$ ---
while saying nothing about the rest of the family, and nothing whatever
about which member the pinch produces.  What is required is an invariant
that the *degeneration itself determines*: read off the pinched
cycle and the nodal curve, rather than computed from a shortlist of
candidate targets.  The decisive version is the period matrix.  None has
been computed.  This is a route-specific negative: the degeneration itself is
not refuted, only the argument offered for it.

**The marked points obstruct the degeneration.**
There is extra data the pinch does supply, and it settles the question ---
against the conjecture.  Pinching a single *non-separating* cycle on a
genus-4 curve yields a one-node curve of arithmetic genus $4$ whose
normalization has genus $3$ *together with two marked points* --- the
two preimages of the node, consistent with $3 + 1 = 4$.  Since the pinched
cycle is $S_4$-invariant, $S_4$ preserves that pair setwise, so the object
the degeneration produces is a pair $(\Sigma_3, \{p, q\})$ with an
$S_4$-stable point pair, not a bare genus-3 curve.

No smooth plane quartic admits such a pair.  Let $\{p, q\}$ be $S_4$-stable;
permuting it gives a homomorphism $S_4 \to S_2$ whose kernel has index $1$ or
$2$, hence is $S_4$ itself or the unique index-2 subgroup $A_4$.  Either way
the line through $p$ is an invariant $1$-dimensional subspace of
$\mathbb{C}^3$.  But the $3$-dimensional representation of $S_4$ is absolutely
irreducible, and so is its restriction to $A_4$. So no such
pair exists: $S_4$ has
[*no orbit of size $\le 2$*](#prop:octahedral-quartic-pencil) on $\mathbb{P}^2$ at
all.

Consequently, under the three premises this chain itself asserts --- one
$S_4$-invariant non-separating cycle (which is what arithmetic genus $4$ and
geometric genus $3$ mean), $S_4$ acting faithfully on the normalization
(which is what "$S_4$ survives" means), and a non-hyperelliptic
normalization (which the Klein quartic is) --- the required configuration
does not exist.  This is a *structural exclusion*: it rests on
a proved invariant rather than on a numerical near-miss, and unlike the two
failures above it bears on the conjecture itself rather than on an argument
for it.

What remains are the escapes, named precisely.  A
*:refterm[hyperelliptic]{#meqou-geometry-and-mass:hyperelliptic-quintic}* genus-3 normalization is not excluded: its canonical map
is $2$-to-$1$ onto a conic, so its automorphisms do not act through
$\mathrm{PGL}_3$ in the manner above, and such curves admitting $S_4$ do
exist.  The Klein quartic is not hyperelliptic, so that escape does not
recover it.  Nor is a pinch with several nodes or of a separating cycle
excluded --- but either is a different claim from the one made here.  What
the argument does not touch at all is the Bring surface: it constrains the
target, not the source.

**Status:** the $S_4$ bridge mechanism is proved --- that
is, $S_4$ does act on the local Fano data as claimed.  The genus degeneration
step is a different matter, and it is no longer unproved but excluded: as shown
above, under its own three premises it is *excluded*.  A pinch of the
kind described cannot deliver a non-hyperelliptic genus-3 normalization, and
the Klein quartic is non-hyperelliptic.  Rescuing the colour route therefore
requires giving up one of the three premises explicitly --- a hyperelliptic
target, a multi-node or separating pinch, or a non-faithful $S_4$ --- and
saying which.

**$\mathrm{PSL}(2,7)$ representation theory.**
It is classical that
the group $\mathrm{PSL}(2,7) \cong \mathrm{GL}(3, \mathbb{F}_2)$ has
6 conjugacy classes and 6 irreducible representations of dimensions

```tex
\begin{equation}\label{eq:psl27-irreps}
  \{1, 3, \bar{3}, 6, 7, 8\},
  \qquad
  \sum d_i^2 = 1 + 9 + 9 + 36 + 49 + 64 = 168 = |\mathrm{PSL}(2,7)|.
\end{equation}
```

The physical interpretation:

| $\dim$ | Representation | Physical role |
|---|---|---|
| $1$ | trivial | singlet |
| $3$ | fundamental | color triplet ($q$) |
| $\bar{3}$ | conjugate | color antitriplet ($\bar{q}$) |
| $6$ | $\mathrm{Sym}^2(\mathbf{3})$ | no singlet $\Rightarrow$ complex type |
| $7$ | irreducible of degree $7$ | dimension of $\mathrm{Im}(\mathbb{O})$ |
| $8$ | adjoint of $\mathrm{SU}(3)_{\mathrm{c}}$ | gluon octet |

The row for $7$ is not the permutation action on the seven imaginary units. The
group is $2$-transitive on them, so that action is $1 \oplus 6$. With the signs of the
octonion product it is [not an action of $\mathrm{PSL}(2,7)$ but of a group of
order $1344$](#prop:fano-symmetries-lift-to-octonions).

The 3 and $\bar{3}$ are complex conjugate (not self-dual), matching
the Günaydin--Gürsey decomposition
$\mathrm{Im}(\mathbb{O}) \cong \mathbb{R} \oplus \mathbb{C}^3$
under $\mathrm{SU}(3)_{\mathrm{c}} \subset G_2$ \cite{gunaydin-gursey1973}.
Non-self-duality is what the $\mathrm{Sym}^2$ gate consumes, so the argument
needs it, not just cites it: a self-dual $3$ would
carry a singlet in $\mathrm{Sym}^2$ and fail the gate. For the octonionic
triple itself the complex type is proved, not cited: no nonzero
$\mathfrak{su}(3)$-invariant bilinear pairing $\mathbf{3} \otimes \mathbf{3}
\to \mathbf{1}$ exists.

**Prior-art positioning.**
Deriving three-colour $\mathrm{SU}(3)_{\mathrm{c}}$ — introduced to resolve
baryon antisymmetry by O. W. Greenberg \cite{greenberg1964} and by M. Y. Han
and Y. Nambu \cite{han-nambu1965} — as the subgroup of $G_2 = \mathrm{Aut}(\mathbb{O})$
stabilizing a chosen imaginary octonion unit originates with Murat Günaydin
and Feza Gürsey \cite{gunaydin-gursey1973}. Subsequent algebraic Standard
Model constructions embed colour alongside electroweak symmetries inside
division-algebra tensor products $\mathbb{R}\otimes\mathbb{C}\otimes\mathbb{H}\otimes\mathbb{O}$
(Geoffrey M. Dixon \cite{dixon1994}; Cohl Furey \cite{furey2016,furey2018})
or inside the automorphism and structure groups of the exceptional Jordan
algebra $J_3(\mathbb{O})$ (Ivan Todorov and Michel Dubois-Violette
\cite{todorov2018,dubois-violette-todorov2018}; Latham Boyle \cite{boyle2020}).
In the present paper, $\mathbb{O}$ is likewise an external algebraic input:
the single-fibre $\mathrm{SU}_q(2)$ aether does not construct $\mathbb{O}$,
and the $S_4$ genus-degeneration route from Bring's curve to the Klein quartic
is excluded above.

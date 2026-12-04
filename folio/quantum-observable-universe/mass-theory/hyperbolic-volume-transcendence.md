The [topological mass formula](#conj:topological-mass-formula) assigns mass
$\mathfrak{m}(K) = \mathrm{Vol}(K)/\hbar_q^2$. Here $q$ denotes the
[aether parameter](#def:aether-parameter). Three non-zero
hyperbolic volumes drive the Descartes universe mass spectrum:

| Knot/Link | Volume | QOU identity |
|-----------|--------|-------------|
| Figure-eight $4_1$ | $\mathrm{Vol}(4_1) = 2\,\mathrm{Cl}_2(\pi/3) \approx 2.02988$ | Higgs boson |
| Three-twist $5_2$ | $\mathrm{Vol}(5_2) \approx 2.82812$ | :refterm[Down quark]{#down-quark} |
| Borromean rings $\mathcal{B}_3$ | $\mathrm{Vol}(\mathcal{B}_3) \approx 7.32772$ | Nucleon |

All torus knots (trefoil, cinquefoil, septafoil) possess zero hyperbolic
volume. They contribute no topological mass from this channel.

The set $\{\mathrm{Vol}(4_1),\; \mathrm{Vol}(5_2),\;
\mathrm{Vol}(\mathcal{B}_3)\}$ is algebraically independent over
$\mathbb{Q}[q, q^{-1}]$. There exists no non-zero polynomial
$P \in \mathbb{Q}[q, q^{-1}][x, y, z]$ satisfying

$$
  P\bigl(\mathrm{Vol}(4_1),\; \mathrm{Vol}(5_2),\;
    \mathrm{Vol}(\mathcal{B}_3)\bigr) = 0.
$$

If the conjecture holds, the physical coefficient ring of the Descartes
universe forms $\mathbb{Q}[q, q^{-1}][\mathrm{Vol}(4_1),\allowbreak \mathrm{Vol}(5_2),\allowbreak
\mathrm{Vol}(\mathcal{B}_3)]$. This defines a polynomial ring in three
transcendentals over the ground ring. The specialisation map
$\iota \colon \mathbb{Z}[q, q^{-1}] \to \mathbb{R}$ sending
$q \mapsto q_0$ extends to an embedding of this ring into $\mathbb{R}$.
The three volumes remain algebraically independent over
$\mathbb{Q}(q_0)$.

*Remark.* The irrationality of a single hyperbolic 3-manifold volume remains an open problem. The Borel--Zagier conjecture concerns only
$\mathbb{Q}$-linear independence of volumes of non-commensurable
manifolds. This presents a strictly weaker, yet unresolved, claim.
Reid (1991) established $4_1$ as the unique arithmetic hyperbolic knot,
commensurable with $\mathrm{PSL}_2(\mathcal{O}_3)$. The three-twist
$5_2$ is non-arithmetic. The Borromean rings $\mathcal{B}_3$, as a
3-component link, fall outside Reid's classification. The
three complements are pairwise non-commensurable. The Borel--Zagier
conjecture would thus guarantee their $\mathbb{Q}$-linear independence.

**Scope: external open problem, partial categorical approach.**
This conjecture remains external to the framework. Its three forms

$$
  \text{irrationality}
  \;\Longleftarrow\;
  \mathbb{Q}\text{-linear independence}
  \;\Longleftarrow\;
  \text{algebraic independence}
$$

represent recognised open problems in transcendental
number theory. The framework specifies only the choice of the three knots $4_1, 5_2, \mathcal{B}_3$. The mathematical hardness is entirely external.

The conjecture serves as an ideal statement. It guarantees the predicted spectrum arises from no
algebraic coincidence. The mass predictions
and the categorical derivation live entirely over $\mathbb{Z}[q, q^{-1}]$. They function independently of whether the volumes are transcendental, algebraic, or
rational.

**Lean statement.** For every complex root $z$ of $z^3 - z^2 + 1$ with
positive imaginary part, the three real numbers $2\,\mathrm{Cl}_2(\pi/3)$,
$3\,D(z)$ and $8G$ are algebraically independent over $\mathbb{Q}$. Here
$\mathrm{Cl}_2$ is the Clausen function, $D$ is the Bloch--Wigner function
and $G$ is Catalan's constant, each defined in Lean as a series. These are
$\mathrm{Vol}(4_1)$, $\mathrm{Vol}(5_2)$ and $\mathrm{Vol}(\mathcal{B}_3)$ by
classical hyperbolic geometry; that identification is not formalised. The
Lean states independence over $\mathbb{Q}$. Over $\mathbb{Q}[q, q^{-1}]$ with
$q$ a formal variable this is the same statement, since the three numbers are
constants. The clause over $\mathbb{Q}(q_0)$ depends on the measured value
$q_0$ and is not part of the Lean statement.

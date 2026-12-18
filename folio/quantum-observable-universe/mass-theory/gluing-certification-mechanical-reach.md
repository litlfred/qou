**How far the exact gluing verification actually reaches**

Shape fields identified from a triangulation give the edge and cusp equations a purely algebraic form: with $P$ the minimal polynomial and each shape $z_j = Q_j(\theta)$ an explicit element of $\mathbb{Q}(\theta)$, the verification lives in $\mathbb{Q}[x]/(P)$ and no numerics enter at any step.

*For each of the twenty-seven ideal triangulations $4_1$, $5_2$, $6_1$, $7_2$, $6_2$, $6_3$, $7_3$, $7_4$, $7_5$, $7_6$, $7_7$, $8_1$, $8_2$, $8_3$, $8_{20}$, $8_{21}$, $9_2$, $9_{35}$, $9_{42}$, $10_1$, $10_{100}$, $12n_{242}$, $m371$, $s776$, $v3227$, $t12000$ and $o9\_00000$, with its integer edge gluing matrix and its shapes $z_j = Q_j(\theta)$ written as polynomials in a root $\theta$ of the minimal polynomial $P$ of its shape field, every $z_j$ lies in $\mathbb{C} \setminus \{0, 1\}$ and every edge equation holds, at every root $\theta$ of $P$.*

The shape-field degrees in the list run from $2$ to $14$ and the tetrahedron counts from $2$ to $14$; $10_{100}$ reaches both maxima.

Two consequences make the whole thing mechanical.

**Every identity holds at an arbitrary root.** Because the computation is in the quotient ring, each equation holds at *every* root of $P$, not merely the geometric one. This removes the root-selection problem entirely — otherwise one would have to prove that a quartic or a degree-14 polynomial has a root in the upper half plane before saying anything at all. Which root is geometric is a separate, numerical question.

**Every proof is a single deterministic step.** Clearing denominators turns $\prod z^{a} (z')^{b} (z'')^{c} = 1$ into the polynomial identity

$$
  \prod_j z_j^{a_j}\,\prod_j (z_j-1)^{c_j}
  \;=\;
  \prod_j (1-z_j)^{b_j}\,\prod_j z_j^{c_j},
$$

whose difference is divisible by $P$ *exactly*. The cofactor comes from exact polynomial division and the proof is one linear-combination step; non-vanishing of each $z_j$ and $1-z_j$ comes from a Bézout certificate. Nothing is guessed, and a wrong candidate fails at generation rather than producing an unprovable claim.

**Cusp equations were expected to be harder and are not**

Cusp equations carry **negative** exponents, which suggests they need each parameter's inverse as an explicit polynomial plus integer-power bookkeeping threaded through every statement. They do not. Every edge parameter is a unit, so

$$
  \prod \mathrm{param}^{e} = 1
  \quad\Longleftrightarrow\quad
  \prod_{e>0} \mathrm{param}^{e} \;=\; \prod_{e<0} \mathrm{param}^{-e},
$$

and both sides now carry **natural** exponents. Clearing denominators reduces the whole thing to the edge case, and no integer-power machinery appears anywhere.

**Remark: what the verification costs**

This section records how the verification behaves as it scales. It is a report on carrying out the computation, not part of the theorem.

The obvious worries about scaling this up are that the certificates grow with the field degree, and that the product over tetrahedra outruns the available finite-product lemmas. Both were expected to bite; both were measured, and neither did.

**Degree.** The certificates do grow — cofactor degree roughly quadruples and emitted size grows fivefold from degree 4 to degree 9. But the manifold with a degree-14 shape field, whose single largest certificate is over thirty thousand characters, verifies in about two minutes. The naive extrapolation overshoots because **cost tracks the number of ring-normalisation calls far more than the size of any one of them.** Wide-but-few is cheap.

**Tetrahedron count.** The finite-product lemmas available off the shelf stop at eight, which reads like a hard limit at nine tetrahedra. It is a limit on the *named lemmas*, not on the argument: the successor form iterates unaided and unfolds the product at any count. A fourteen-tetrahedron triangulation certifies by the same single step as a two-tetrahedron one.

Net reach: shape-field degrees $2$ through $14$, triangulations of $2$ through $14$ tetrahedra, with each manifold's identities assembled into a certificate that the triangulation satisfies its edge equations — not merely a pile of separate equations.

**What this does not establish**

The identities hold at an **arbitrary root**, so flat shapes are permitted throughout and **hyperbolicity is not established anywhere** — that needs $\mathrm{Im} z > 0$, which is a genuinely separate condition and is exactly the gap the trefoil exhibits: its flat shapes satisfy the edge equations exactly.

Nothing here says any of these triangulations is a triangulation *of* a knot complement. That is Thurston hyperbolisation together with Mostow rigidity, and it needs a theory of hyperbolic 3-manifolds that this development does not have.

**None of the underlying mathematics is new.** What is contributed is the exact, mechanically checked form, and the measurement of how far it reaches before anything breaks.

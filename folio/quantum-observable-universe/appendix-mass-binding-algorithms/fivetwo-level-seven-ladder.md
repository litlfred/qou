*Let $R$ be a commutative ring, $L : R \to R$ an abstract
function, and $L_1, w_2, q, r, s \in R$. Assume the four reflection relations*

$$
L(1-x) = L_1 - L(x)
\qquad\text{for } x \in \{w_2,\, q,\, r,\, s\},
$$

*and three instances of the five-term relation, $h_A$, $h_B$, $h_C$. Then the
three level-seven numerators follow, and in particular*

$$
7\bigl(T_1 + T_2 + T_3\bigr) = 21\,L_1 .
$$

**The ladder this discharges**

Route 8 transports the $5_2$ saddle sum rule to the **totally real** cyclotomic
field $\mathbb{Q}(\zeta_7)^{+}$, and Route 9 reduces it to three explicit values

$$
\mathrm{Re}\bigl[2L(w_k) + L(-w_k)\bigr] = m_k\,\frac{\pi^{2}}{42},
\qquad m = (17,\, 5,\, -1),
\qquad w_k = 1 + 2\cos\frac{2\pi k}{7} .
$$

The proposition derives those three numerators from three five-term instances
alone. Summing them gives $\sum_k \mathrm{Re}[2L(w_k)+L(-w_k)] = \pi^{2}/2 =
3L_1$, which is Route 8's target and hence the sum rule.

**Origin of the $7$**

The certificate, with each $h$ read as its left-hand side minus its right-hand side, is

$$
7T_1 - 17L_1 = h_A - 4h_B + 2h_C, \qquad
7T_2 - 5L_1 = 4h_A - 2h_B + h_C, \qquad
7T_3 + L_1 = 2h_A - h_B + 4h_C .
$$

The $7$ in $m_k/7$ is the determinant of the linear system that the three
five-term instances become after reflection; the certificate rows are the rows
of its adjugate, up to sign. In every row the coefficient magnitudes are $1$,
$2$ and $4$, the quadratic residues mod $7$, each used once: the magnitude
triples are cyclic shifts of $(1,4,2)$, and the $h_B$ coefficient is negative
in every row. Reading this as the action of $(\mathbb{Z}/7)^{\times}$ on the
three real conjugates is an observation; the certificate does not prove it.

**Choice of the cleared form over the divided one**

The statement multiplies through by $7$ rather than dividing. The divided form is genuinely unavailable, and for a
sharper reason. In characteristic $7$ the same hypotheses **force** $3L_1 = 0$,
hence $L_1 = 0$ since $3$ is invertible mod $7$, and every target degenerates to
$0 = 0$.

So the cleared form is true everywhere and carries content exactly where $7$ is
invertible, while the divided form would be vacuous precisely where it could not
be stated.

**Scope**

$L$ is **abstract**: nothing here depends on a dilogarithm implementation or on
the Bloch group, matching the treatment in
[The $5_2$ saddle sum rule](#prop:fivetwo-saddle-sum-rule) where the
reflection identity is likewise an explicit hypothesis.

Correspondingly, this derives the numerators *given* the five-term instances and
reflection. It does **not** prove the five-term relation itself, the
inversion/Landen extensions, or Route 8's transport. Those remain inputs.

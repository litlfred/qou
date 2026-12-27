**Proof.** The idea is to describe the curve by two charts and to compare the differentials on them. The comparison shows that $\omega$ is the restriction of $\mathcal{O}(1)$. Sections of its powers are then forms in the coordinates, and the first cohomology is what remains of the functions on the overlap.

*Two charts are enough.* Each of $x_0, x_1, x_2$ is a root of $\prod_{i \le 2} (T - x_i)$, whose lower coefficients lie in the ideal $(x_3, x_4)$. So its cube lies in $(x_3, x_4)$, and there is no point with $x_3 = x_4 = 0$. The charts $x_4 = 1$ and $x_3 = 1$ cover $\mathcal{B}$. The equations are symmetric in the coordinates, so both charts have the same coordinate ring $A$. On the overlap $u = x_3/x_4$ is invertible.

*Differentials.* On the chart $x_4 = 1$ the three equations have the differentials $\sum_a x_a^j\, dx_a = 0$ for $j = 0, 1, 2$, up to combinations of each other. This is a system with a $3 \times 4$ Vandermonde matrix. Its minors are the four products $m_a = \pm V$ of the statement, and Lagrange's identities $\sum_a x_a^j m_a = 0$ say that they solve the system. So there is a derivation of $A$ with $x_a \mapsto m_a$. Eliminating two unknowns from the system gives $m_a\, dx_b = m_b\, dx_a$ for all $a, b$.

It remains to see that the minors have no common zero. A division with remainder produces polynomials $c_a$ with integer coefficients and
$$
\sum_a c_a\, m_a = 50 .
$$
Since $10w = 1$ for some $w$, the number $50$ is invertible, with inverse $2w^2$. Put $\eta = \tfrac{1}{50} \sum_a c_a\, dx_a$. Then $m_b\, \eta = \tfrac{1}{50} \sum_a c_a m_a\, dx_b = dx_b$, so $\eta$ generates the differentials. The derivation above sends $\eta$ to $1$, so $f \eta = 0$ only for $f = 0$. The number $50$ is natural here: the curve becomes singular modulo $2$ and modulo $5$.

*The transition.* On the chart $x_3 = 1$ let $\eta'$ be the generator given by the same formula. In the coordinates of the first chart, its functions are $x_a/u$ for $a \le 2$ and $1/u$. The rule $d(x_a/u) = u^{-2}(u\, dx_a - x_a\, du)$ and the equations of the curve, for example
$$
u\, m_0 - x_0\, m_3 = -V(x_1, x_2, 1),
$$
show that every coordinate function of the second chart has the differential $-u$ times its minor there times $\eta$. Therefore
$$
\eta' = -u\, \eta .
$$
Up to the sign, which one absorbs in $\eta'$, this is the rule $x_3 = u\, x_4$ for the coordinates themselves.

*Canonical ring.* A section of $\omega^{\otimes m}$ is thus a pair $f, g \in A$ with $f = u^m g$ on the overlap, where $g$ is read in the second chart. An element $r \in R$ of degree $m$ gives such a pair, by setting $x_4 = 1$ and $x_3 = 1$. Conversely, multiply $f$ and $g$ by powers of $x_4$ and $x_3$ to clear denominators. This gives $a, b \in R$ with
$$
x_3^p\, a = x_4^q\, b, \qquad f = a/x_4^q, \quad g = b/x_3^p .
$$
The ring $R$ is free over $k[x_3, x_4]$ by [the proposition on the classical limit and the canonical ring](#prop:aether-classical-limit-canonical-ring), and in the polynomial ring $x_3^p f = x_4^q g$ forces $x_4^q$ to divide $f$. So $a = x_4^q\, r$ and $b = x_3^p\, r$ for one $r \in R$, and $r$ is the section one wants. It is unique because $x_4$ does not divide zero. The products match, so this is an isomorphism of rings.

*Serre duality.* Let $B$ be the ring of functions on the overlap. The products $u^e x_0^i x_1^j$, with $e \in \mathbb{Z}$, $i \le 2$ and $j \le 1$, form a basis of $B$. The sections $f\eta^m$ that extend to the first chart are spanned by the products with $e \ge 0$. Those that extend to the second are spanned by the products with $e \le m - i - j$, because $x_0$ and $x_1$ each lose a factor $u$ there. The first cohomology of $\omega^{\otimes m}$ is the quotient of $B$ by both spans, so the products with
$$
m - i - j \;<\; e \;<\; 0
$$
form a basis of it. For $m = 1$ only $u^{-1} x_0^2 x_1$ remains. Define the residue of $f \eta$ as the coefficient of this product in $f$.

Now take the basis $y_{ij}$ of $A$ over $k[u]$ that is dual to $x_0^i x_1^j$ for the coefficient of $x_0^2 x_1$. It exists because this coefficient is a perfect form, and explicitly it is
$$
y_{ij} = D_i E_j, \qquad D_0 = x_0^2 + (u+1)x_0 + u^2 + u + 1, \quad D_1 = x_0 + u + 1, \quad D_2 = 1,
$$
with $E_0 = x_1 + x_0 + u + 1$ and $E_1 = 1$. Under the residue of the product, $u^e x_0^i x_1^j$ is dual to $u^{-1-e}\, y_{ij}$. The second family also spans $B$. As $y_{ij}$ has degree $3 - i - j$, its member $u^{-1-e} y_{ij}$ extends to the first chart exactly when $e < 0$, and as a section of $\omega^{\otimes n}$ to the second chart exactly when $e > (1 - n) - i - j$. These are the complements of the two conditions for $u^e x_0^i x_1^j$ and $\omega^{\otimes(1-n)}$. So the elements that remain in the quotient $H^1(\mathcal{B}, \omega^{\otimes(1-n)})$ and the elements that lie in the intersection $H^0(\mathcal{B}, \omega^{\otimes n})$ are indexed by the same finite set, and they are dual bases. This is the claim.

For $n = 0$ the sections are $H^0(\mathcal{B}, \mathcal{O}) = R_0 = k$. For $n = 1$ they are $R_1$, which has the basis $x_0, x_1, x_3, x_4$. For $n < 0$ there are no sections, so the left side vanishes. $\square$

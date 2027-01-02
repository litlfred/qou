Let $k$ be a commutative ring. For a unit $q \in k$ and an element $t \in k$, let
$$
A_{q,t} \;=\; \mathcal{O}_q(M_2) / (ad - q\, bc = t),
$$
where $a, b, c, d$ are the entries of the $2 \times 2$ quantum matrix. For $t = 1$ this is $\mathcal{O}_q(\mathrm{SL}_2)$, the [quantum volume form](#prop:quantum-volume-form) being $ad - q\,bc$; it is the coordinate algebra of the :refterm[quantum gauge group]{#quantum-gauge-group} of the :refterm[aether]{#meqou-annexes:aether}. Let
$$
R \;=\; k[x_0, x_1, x_2, x_3, x_4] / (e_1, e_2, e_3)
$$
be the quotient by the first three elementary symmetric polynomials, with its grading by degree. When $6$ is invertible, these relations say $\sum x_i = \sum x_i^2 = \sum x_i^3 = 0$, so $R$ is the coordinate ring of the canonical model of Bring's curve $\mathcal{B}_{\mathrm{cl}}$.

**Proposition.**

1. *(Classical limit.)* $A_{1,t} \cong k[a,b,c,d]/(ad - bc - t)$ for every $t$. In particular $\mathcal{O}_q(\mathrm{SL}_2)$ specialises at $q = 1$ to $\mathcal{O}(\mathrm{SL}_2)$.
2. *(The canonical ring lies on the cone.)* Suppose that $5$ is invertible in $k$ and that $k$ contains $\zeta$ with $1 + \zeta + \zeta^2 + \zeta^3 + \zeta^4 = 0$. Then
$$
R \;\cong\; A_{1,0} / (a^2 c + a b^2 + c^2 d - b d^2).
$$
3. *(It is not the classical limit of the group.)* If $k \neq 0$, then for no unit $q$, $q = 1$ included, is there a surjective $k$-algebra map $\mathcal{O}_q(\mathrm{SL}_2) \to R$. Moreover $R$ is not a finitely generated $k$-module.
4. *(Gorenstein duality.)* Let $u = x_3$ and $v = x_4$. Then $R$ is free over $k[u, v]$ with basis $x_0^i x_1^j$, $0 \le i \le 2$, $0 \le j \le 1$. Let $\tau(r)$ be the coefficient of $x_0^2 x_1$ in $r$. Then $r \mapsto \tau(r\, \cdot\,)$ is an isomorphism of graded $R$-modules
$$
R(1) \;\xrightarrow{\ \sim\ }\; \omega_R = \mathrm{Hom}_{k[u,v]}(R,\, k[u,v](-2)).
$$

**Proof.** *The classical limit.* At $q = 1$ the commutation relations of $\mathcal{O}_q(M_2)$ say that the four entries commute, and the quantum determinant becomes $ad - bc$.

*The canonical ring lies on the cone.* The five coordinates are permuted cyclically, so one takes their Fourier transform. Put
$$
x_j \;=\; a\, \zeta^{j} - b\, \zeta^{2j} + c\, \zeta^{3j} + d\, \zeta^{4j}, \qquad j = 0, \dots, 4 .
$$
There is no constant term, because $e_1 = \sum x_j = 0$. This change of variables is invertible since $5$ is. A product of Fourier modes survives the sum over $j$ only when its frequencies add up to $0$ modulo $5$. In degree two the pairs are $1 + 4$ and $2 + 3$, and in degree three the triples are $1+1+3$, $2+2+1$, $3+3+4$ and $4+4+2$. This gives
$$
e_2 = -5\,(ad - bc), \qquad e_3 = 5\,(a^2 c + a b^2 + c^2 d - b d^2).
$$
So the quadric through the canonical curve is the determinant quadric, and the cubic is the stated one.

*Not the group.* Compare tangent directions. At the vertex $x = 0$ of the cone $\operatorname{Spec} R$ the relations $e_2, e_3$ have no linear terms, so there are four independent directions. Explicitly, $x_i \mapsto \varepsilon v_i$ with $\sum v_i = 0$ defines a map from $R$ to the square-zero extension $k \oplus k^4 \varepsilon$. Suppose that $\mathcal{O}_q(\mathrm{SL}_2) \to R$ were surjective, and compose it with this map. The images of $a, b, c, d$ satisfy $ad - q\,bc = 1$ in a commutative ring. Its first-order part is a relation
$$
d_0\, a_1 - q c_0\, b_1 - q b_0\, c_1 + a_0\, d_1 = 0, \qquad a_0 d_0 - q\, b_0 c_0 = 1,
$$
between the four vectors $a_1, b_1, c_1, d_1 \in k^4$. These vectors generate $k^4$, by surjectivity. A surjective endomorphism of $k^4$ is injective, so all four coefficients vanish, and then $1 = 0$ in $k$. In short, a group is smooth of dimension three, and the vertex of the cone needs four directions. Finally, $\tau$ in item 4 maps $R$ onto $k[u,v]$, which is not finitely generated over $k$.

*Gorenstein duality.* The relations say that the product of the five factors $1 + x_i T$ is $1$ modulo $T^4$. So $x_0, x_1, x_2$ are the three roots of
$$
T^3 + h_1 T^2 + h_2 T + h_3, \qquad h_i = h_i(u, v),
$$
with $h_i$ the complete symmetric polynomials. Thus $R$ arises from $k[u,v]$ in two steps: adjoin a root $x_0$ of this cubic, and then a root $x_1$ of the remaining quadratic $T^2 + (x_0 + h_1) T + (x_0^2 + h_1 x_0 + h_2)$. This gives the basis.

For a ring $B = A[x]/(f)$ with $f$ monic of degree $n$, let $\tau_B$ be the coefficient of $x^{n-1}$. In the basis $1, x, \dots, x^{n-1}$ the matrix of the form $\tau_B(r s)$ is zero above the antidiagonal and one on it, so every $A$-linear form on $B$ is $\tau_B(r\, \cdot\,)$ for exactly one $r$. This property passes through towers, because a linear form on the top ring is first a family of forms on the middle one. The composite of the two forms is $\tau$.

For the grading, $\tau$ sends $x_0^2 x_1$, of degree three, to $1$ and the other basis elements to $0$, so it lowers degrees by three. Hence, for $r$ of degree $m$, the form $\tau(r\, \cdot\,)$ sends $R_n$ to $k[u,v]_{n + m - 3} = k[u,v](-2)_{n + (m-1)}$ and has degree $m - 1$. Conversely, if $\tau(r\,\cdot\,)$ has this degree, then the components of $r$ in the other degrees pair to zero with everything, so they vanish. $\square$

**The hypothesis on $5$.** The quadric $\sum x_i^2$ on $\sum x_i = 0$ has Gram determinant $5$, and the determinant quadric has a square one. So over a field of characteristic other than $2$ and $5$, the two quadrics can only agree when $5$ is a square. The element $\zeta$ provides the root $\zeta + \zeta^4 - \zeta^2 - \zeta^3$.

Write $\varepsilon = \int_A$. A weak bialgebra whose counit is non-degenerate has a commutative algebra, and the proof first shows this. A computation with two generators then gives the condition on $z$.

**A non-degenerate counit forces commutativity.** Let $A$ be a weak bialgebra with counit $\varepsilon$ such that $\varepsilon(xw) = 0$ for all $x$ only if $w = 0$. Write $\Delta(1) = \sum_i a_i \otimes b_i$. The two conditions on the counit, for the middle factor $1$, say $\varepsilon(xz) = \sum_i \varepsilon(x a_i)\varepsilon(b_i z)$ and $\varepsilon(xz) = \sum_i \varepsilon(x b_i)\varepsilon(a_i z)$. Since the form is non-degenerate, $x$ can be removed:
$$
  z = \sum_i \varepsilon(b_i z)\, a_i = \sum_i \varepsilon(a_i z)\, b_i .
$$
So the legs of $\Delta(1)$ span $A$ on either side. The conditions on $\Delta(1)$ say that $(\mathrm{id} \otimes \Delta)\Delta(1)$ equals both $\sum_{i,j} a_i \otimes b_i a_j \otimes b_j$ and $\sum_{i,j} a_i \otimes a_j b_i \otimes b_j$: the second leg of $\Delta(1)$ commutes with the first. Apply $\varepsilon(\cdot\, x)$ to the first factor and $\varepsilon(\cdot\, z)$ to the last. The left sum becomes $xz$ and the right sum becomes $zx$. Hence $xz = zx$ for all $x$ and $z$.

**Three or more strands.** Let $s$ and $t$ be the last two generators of $H_n(R, q)$. If $A$ is commutative, the trace vanishes on $(st - ts)y$ for every $y$. For $y = st$, the braid relation and the quadratic relation $\sigma^2 = (q - q^{-1})\sigma + 1$ reduce $stst$ and $ts\,st$ to words on which the Markov property gives the values
$$
  \mathrm{tr}(stst) = z\bigl((q - q^{-1})((q - q^{-1})z + 1) + z\bigr), \qquad
  \mathrm{tr}(tsst) = \bigl((q - q^{-1})z + 1\bigr)^2 .
$$
Their difference is $(z - q)(z + q^{-1})$, so this product is zero.

**Two strands.** Here $H_2(R, q)$ is commutative, and one counts dimensions instead. The algebra $A$ is spanned by $1$ and the image $s$ of the generator. In the weak bialgebra, apply $\mathrm{id} \otimes \varepsilon$ to $\Delta(1) = \Delta(1)\Delta(1)$; with the formula for $z$ above and commutativity it gives $\sum_i a_i b_i = 1$. Write $a_i = \alpha_i\, 1 + \beta_i\, s$ with $\alpha_i, \beta_i \in R$. The formula $z = \sum_i \varepsilon(b_i z)\,a_i$ for $z = 1$ and $z = s$ reads
$$
  1 = p\, 1 + r\, s, \qquad s = p'\, 1 + r'\, s, \qquad
  p = \sum_i \alpha_i \varepsilon(b_i),\ \ r = \sum_i \beta_i \varepsilon(b_i),\ \
  p' = \sum_i \alpha_i \varepsilon(b_i s),\ \ r' = \sum_i \beta_i \varepsilon(b_i s),
$$
and $\varepsilon(1) = \sum_i \varepsilon(a_i b_i) = p + r'$. Multiply the two equations by $1$ and by $s$ and apply $\varepsilon$. This says that the matrix $N$ with rows $(p, r)$ and $(p', r')$ satisfies $N G = G$, where $G$ is the Gram matrix of $1, s$, with determinant $D = \varepsilon(1)\varepsilon(s^2) - \varepsilon(s)^2$. Multiplying by the adjugate of $G$ gives $D\,N = D\,1$, and the trace gives $D\,(\varepsilon(1) - 2) = 0$. Now $\varepsilon(1) = 1$, so $D = 0$. The values $\varepsilon(s) = z$ and $\varepsilon(s^2) = (q - q^{-1})z + 1$ give $D = -(z - q)(z + q^{-1})$.

**The converse.** Let $(z - q)(z + q^{-1}) = 0$. This says $z^2 = (q - q^{-1})z + 1$, so there is an algebra homomorphism $\chi \colon H_n(R, q) \to R$ with $\chi(\sigma_i) = z$ for all $i$, and it is compatible with adding a strand. It is $1$ at $1$, it is cyclic because $R$ is commutative, and $\chi(x\sigma_n) = z\,\chi(x)$. So $\chi$ is a Markov trace with parameter $z$. There is only one such trace, hence $\mathrm{tr} = \chi$ and $\mathrm{tr}(xy) = \mathrm{tr}(x)\,\mathrm{tr}(y)$. Then $x - \mathrm{tr}(x)$ lies in the radical for every $x$, so $x = \varepsilon(x)\,1$ in $A$. The coproduct $\Delta(x) = \varepsilon(x)\, 1 \otimes 1$ is then coassociative and multiplicative and has the counit $\varepsilon$, and $A$ is a bialgebra.

**Item 2.** From $z\,[d] = q^d$ and the two ways of splitting off an end term of the next quantum number, $[d] = q^{-1}[d-1] + q^{d-1}$ and $[d+1] = q^{-1}[d] + q^{d}$, one gets
$$
  [d]\,(z - q) = q^d - q\,[d] = -[d-1], \qquad [d]\,(z + q^{-1}) = q^d + q^{-1}[d] = [d+1].
$$
So $[d]^2 (z - q)(z + q^{-1}) = -[d-1]\,[d+1]$. The element $[d]$ divides the unit $q^d$, so it is a unit, and the two conditions agree. $\square$

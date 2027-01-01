The proof writes down a weighted sum of characters and checks that it is the Markov trace. The last part explains the weights by a normalised quantum trace on $V^{\otimes n}$, with $V$ two-dimensional, which quantum Schur–Weyl duality splits into pieces $V(\lambda) \otimes S^\lambda$.

The Markov trace is determined by its defining properties, so it is enough to write down one weighted sum of characters that has them. The weights $s_\lambda(q, q^{-1})/[2]_q^n$ work because each of the two properties to check, stability under adding a strand and the Markov property, turns into an identity between consecutive $q$-integers. Throughout, $z = q^3/(q^2+1) = q^2/[2]_q$, and $\chi^\lambda$ is computed in [Hoefsmit's seminormal form](#meqou-foundations:prop:hoefsmit-seminormal-form), whose basis is the set of standard tableaux of shape $\lambda$.

**Step 1: the Schur polynomials.** A semistandard tableau with letters $1, 2$ has strictly increasing columns, so it has at most two rows; hence $s_\lambda(x, y) = 0$ when $\lambda$ has three or more. If $\lambda = (a, b)$, the first $b$ columns are forced and contribute $(xy)^b$, and the remaining $a - b$ cells of the first row hold a weakly increasing word in two letters. So

$$
s_{(a,b)}(x, y) = (xy)^b \sum_{i=0}^{a-b} x^{a-b-i} y^i,
\qquad
s_{(a,b)}(q, q^{-1}) = [a - b + 1]_q .
$$

Put $w_\lambda = s_\lambda(q, q^{-1})/[2]_q^n$ for $\lambda \vdash n$, and $\tau_n(x) = \sum_{\lambda \vdash n} w_\lambda\, \chi^\lambda(x)$ for $x \in H_n(q)$. Each $\tau_n$ is a trace function, because characters are.

**Step 2: adding a strand.** Restricted to $H_n(q)$, the representation of shape $\lambda \vdash n+1$ is the direct sum of the representations of the shapes obtained by removing one cell. So $\tau_{n+1}(x) = \tau_n(x)$ for $x \in H_n(q)$ follows once $\sum_{\lambda} w_\lambda = w_\nu$, where $\lambda$ runs over the shapes obtained from $\nu \vdash n$ by adding one cell. A shape $\nu$ with three or more rows gives $0 = 0$. For $\nu = (a, b)$ put $d = a - b$. Adding a cell to row 1 or to row 2 changes $d$ to $d+1$ or $d-1$, a cell in row 3 gives weight $0$, and

$$
[d+2]_q + [d]_q = [2]_q\,[d+1]_q
$$

is the claim. When $d = 0$ no cell can be added to row 2, and the corresponding term is $[0]_q = 0$. Since $\tau_1(1) = w_{(1)} = 1$, also $\tau_n(1) = 1$ for every $n$.

**Step 3: the Markov property.** Let $x \in H_n(q)$ and let $\sigma_n$ be the last generator of $H_{n+1}(q)$. In the seminormal basis, $x$ does not move the cell containing $n+1$, while the off-diagonal entries of $\sigma_n$ exchange $n$ and $n+1$ and do move it. So only the diagonal entries of $\sigma_n$ enter the trace of $x\sigma_n$. The entry at a tableau is

$$
a(\delta) = \frac{q - q^{-1}}{1 - q^{-2\delta}} = \frac{q^{\delta}}{[\delta]_q},
$$

where $\delta$ is the content of the cell of $n+1$ minus the content of the cell of $n$. Collect the terms according to the shape $\nu \vdash n$ occupied by $1, \dots, n$ and the corner $t$ of $\nu$ holding $n$. Then $\tau_{n+1}(x\sigma_n) = z\,\tau_n(x)$ follows from the identity

$$
\sum_{s} w_{\nu \cup s}\; a\bigl(c(s) - c(t)\bigr) = z\, w_\nu
\qquad \text{for each corner } t \text{ of } \nu,
$$

with $s$ running over the cells that can be added to $\nu$. Again only $\nu = (a, b)$ matters. The cells that can be added have contents $a$ and $b - 1$. After multiplication by $[2]_q^{n+1}$, the right side is $q^2[d+1]_q$ in both cases.

- *Corner at the end of row 1* (content $a - 1$, so $d \geq 1$). The distances are $1$ and $-d$, with $a(1) = q$ and $a(-d) = -q^{-d}/[d]_q$. The left side is $q[d+2]_q - q^{-d}$, which equals $q^2[d+1]_q$ because $[d+2]_q = q[d+1]_q + q^{-(d+1)}$.
- *Corner at the end of row 2* (content $b - 2$). The distances are $d + 2$ and $1$. The left side is $q^{d+2} + q[d]_q$, which equals $q^2[d+1]_q$ because $[d+1]_q = q^{d} + q^{-1}[d]_q$. When $d = 0$ the second term is absent, and it is also $0$.

**Step 4: uniqueness.** By Steps 2 and 3 the family $\tau_n$ is a normalised trace, compatible with the inclusions, with Markov parameter $z$. By the uniqueness part of [the Jones–Markov trace theorem](#meqou-foundations:thm:jones-markov-trace), $\tau_n = \mathrm{tr}_M$, that is, for every $x \in H_n(q)$,

$$
\mathrm{tr}_M(x) = \sum_{\lambda \vdash n} \frac{s_\lambda(q, q^{-1})}{[2]_q^{\,n}}\,\chi^\lambda(x).
$$

Setting $n = 3A$ and $x = \mathcal{A}$, the [atomic braid](#def:atomic-braid), gives the decomposition of the statement.

**Step 5: the hook form.** For $\lambda = (a, b)$ the contents are $0, \dots, a-1$ in row 1 and $-1, \dots, b-2$ in row 2, so $\prod_{x \in \lambda} [2 + c(x)]_q = [a+1]_q!\,[b]_q!$. The hook lengths in row 2 are $b, \dots, 1$. In row 1 they are $a+1, \dots, a-b+2$ over the first $b$ columns, then $a-b, \dots, 1$: every number from $1$ to $a+1$ except $a - b + 1$. So $H_q(\lambda) = [a+1]_q!\,[b]_q!/[a-b+1]_q$, and the quotient is $[a-b+1]_q = s_\lambda(q, q^{-1})$. If $\lambda$ has a third row, its first cell has content $-2$, the factor $[0]_q$ appears, and both sides are $0$. This is the case of two variables of the hook-content formula \cite{macdonald1995}.

**Check at $A = 1$.** The weights are $w_{(3)} = [4]_q/[2]_q^3$, $w_{(2,1)} = [2]_q/[2]_q^3$ and $w_{(1,1,1)} = 0$. From $[2]_q^3 = [4]_q + 2[2]_q$ it follows that $\mathrm{tr}_M(1) = ([4]_q + 2[2]_q)/[2]_q^3 = 1$. Also $\mathrm{tr}_M(\sigma_1) = (q[4]_q + [2]_q(q - q^{-1}))/[2]_q^3 = (q^2+1)^2/[2]_q^3 = z$. So all three Wedderburn blocks of $H_3(q)$ are present, but the alternating block $(1,1,1)$ carries zero weight in $\mathrm{tr}_M$. ∎

**A second derivation, by quantum Schur–Weyl duality.** The weights also have a conceptual source, which explains why a Schur polynomial in the two variables $q, q^{-1}$ appears. This derivation relies on [quantum Schur–Weyl duality](#meqou-foundations:prop:quantum-schur-weyl-duality), Jimbo's theorem \cite{jimbo1986}.

Let $V = K e_1 \oplus K e_2$ with $K = \mathbb{Q}(q)$, and let $\check R$ act on $V \otimes V$ by

$$
\check R(e_a \otimes e_a) = q\, e_a \otimes e_a,\qquad
\check R(e_1 \otimes e_2) = e_2 \otimes e_1,\qquad
\check R(e_2 \otimes e_1) = e_1 \otimes e_2 + h\, e_2 \otimes e_1,
$$

with $h = q - q^{-1}$. On the block spanned by $e_1 \otimes e_2$ and $e_2 \otimes e_1$, $\check R$ has trace $h$ and determinant $-1$. So $\check R$ has eigenvalue $q$ on a three-dimensional space and $-q^{-1}$ on a line, and it satisfies $\check R^2 = h\check R + 1$. It also satisfies the braid relation ([the action on the tensor tower](#meqou-foundations:lem:feynman-eigenbasis-decomposition), item 1). Letting $\sigma_i$ act as $\check R$ on factors $i, i+1$ therefore gives a representation $\rho_n$ of $H_n(q)$ on $V^{\otimes n}$. Put $D = \mathrm{diag}(q, q^{-1})$, so that $\mathrm{Tr}\,D = [2]_q$, and define

$$
\theta_n(x) = [2]_q^{-n}\,\mathrm{Tr}\bigl(D^{\otimes n}\rho_n(x)\bigr).
$$

This functional has the three properties that define the [Jones–Markov trace](#meqou-foundations:thm:jones-markov-trace):

- *Normalisation.* $\theta_n(1) = (\mathrm{Tr}\,D)^n/[2]_q^n = 1$. Also $\theta_{n+1}(x) = \theta_n(x)$ for $x \in H_n$, because the last factor contributes $\mathrm{Tr}\,D/[2]_q = 1$.
- *Trace property.* $\check R$ preserves the weight spaces $K e_1\otimes e_1$, $K e_2 \otimes e_2$ and $\mathrm{span}\{e_1\otimes e_2, e_2\otimes e_1\}$, and $D \otimes D$ is scalar on each of them. So $D^{\otimes n}$ commutes with $\rho_n(H_n)$, and cyclicity of $\mathrm{Tr}$ gives $\theta_n(xy) = \theta_n(yx)$.
- *Markov property.* The partial trace $P = (\mathrm{id} \otimes \mathrm{Tr}\,D\,\cdot)(\check R)$ is computed directly from the formulas above: $P e_1 = q \cdot q\, e_1$ and $P e_2 = (q h + q^{-1} q)\, e_2 = q^2 e_2$. So $P = q^2\,\mathrm{id}$, and

$$
\theta_{n+1}(x\sigma_n) = [2]_q^{-(n+1)}\,\mathrm{Tr}\bigl(D^{\otimes n}\rho_n(x)\, q^2\bigr) = \frac{q^2}{[2]_q}\,\theta_n(x) = \frac{q^3}{q^2+1}\,\theta_n(x) = z\,\theta_n(x).
$$

By the uniqueness part of that theorem, $\theta_n = \mathrm{tr}_M$. As a check, the model reproduces $\mathrm{tr}_M(\sigma_i\sigma_j) = z^2$ of [the Markov pair identity](#prop:markov-pair-z2).

By [quantum Schur–Weyl duality](#meqou-foundations:prop:quantum-schur-weyl-duality), as a $U_q(\mathfrak{gl}_2) \otimes H_n(q)$-module,

$$
V^{\otimes n} \;\cong\; \bigoplus_{\lambda \vdash n,\ \ell(\lambda) \le 2} V(\lambda) \otimes S^\lambda .
$$

Here $D^{\otimes n}$ is the action of a group-like element of $U_q(\mathfrak{gl}_2)$, which acts on a vector of weight $(a, b)$ by $q^{a-b}$. Taking the trace of $D^{\otimes n}\rho_n(x)$ summand by summand gives $\mathrm{Tr}_{V(\lambda)}(D)\cdot\chi^\lambda(x)$, and $\mathrm{Tr}_{V(\lambda)}(D)$ is the character of $V(\lambda)$ at $\mathrm{diag}(q, q^{-1})$, which is $s_\lambda(q, q^{-1})$. The labels match the chapter: $\sigma_i$ acts by $q$ on $V(2) = \mathrm{Sym}^2_q V$, so $S^{(n)}$ is the symmetric block on which $\sigma_i \mapsto q$. Hence, for every $x \in H_n(q)$,

$$
\mathrm{tr}_M(x) = \sum_{\lambda \vdash n} \frac{s_\lambda(q, q^{-1})}{[2]_q^{\,n}}\,\chi^\lambda(x),
$$

where partitions with three or more rows contribute nothing, because a Schur polynomial in two variables vanishes on them.

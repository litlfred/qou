**Scope.** This proof establishes the decomposition with the weights

$$
w_\lambda(q) \;=\; \frac{s_\lambda(q, q^{-1})}{[2]_q^{\,3A}}
\;=\; \frac{\prod_{x \in \lambda} [2 + c(x)]_q}{[2]_q^{\,3A}\; H_q(\lambda)},
\qquad H_q(\lambda) = \prod_{x \in \lambda} [h(x)]_q ,
$$

where $s_\lambda(q, q^{-1})$ is the Schur polynomial in the two variables $q, q^{-1}$, $c(x)$ and $h(x)$ are the content and the hook length of the cell $x$, and $[m]_q = (q^m - q^{-m})/(q - q^{-1})$. The $q$-hook product appears in the denominator only after the hook-content formula has been applied, and it comes together with the content product and the normalisation $[2]_q^{-3A}$. The claims about the additive approximation, the size of the binding drift, and the physical reading of individual partitions are not proved here.

The idea is to realise the Markov trace as a normalised quantum trace on $V^{\otimes n}$, with $V$ two-dimensional. Quantum Schur–Weyl duality then splits $V^{\otimes n}$ into pieces $V(\lambda) \otimes S^\lambda$. On each piece the quantum trace factors as the $q$-dimension of $V(\lambda)$ times the Specht character, and the $q$-dimension is a Schur polynomial.

**Step 1: a quantum-trace model of $\mathrm{tr}_M$.** Let $V = K e_1 \oplus K e_2$ with $K = \mathbb{Q}(q)$, and let $\check R$ act on $V \otimes V$ by

$$
\check R(e_a \otimes e_a) = q\, e_a \otimes e_a,\qquad
\check R(e_1 \otimes e_2) = e_2 \otimes e_1,\qquad
\check R(e_2 \otimes e_1) = e_1 \otimes e_2 + h\, e_2 \otimes e_1,
$$

with $h = q - q^{-1}$. On the block spanned by $e_1 \otimes e_2$ and $e_2 \otimes e_1$, $\check R$ has trace $h$ and determinant $-1$. So $\check R$ has eigenvalue $q$ on a three-dimensional space and $-q^{-1}$ on a line, and it satisfies $\check R^2 = h\check R + 1$. It also satisfies the braid relation \cite{jimbo1986}. Letting $\sigma_i$ act as $\check R$ on factors $i, i+1$ therefore gives a representation $\rho_n$ of $H_n(q)$ on $V^{\otimes n}$. Put $D = \mathrm{diag}(q, q^{-1})$, so that $\mathrm{Tr}\,D = [2]_q$, and define

$$
\tau_n(x) = [2]_q^{-n}\,\mathrm{Tr}\bigl(D^{\otimes n}\rho_n(x)\bigr).
$$

This functional has the three properties that define the [Jones–Markov trace](#thm:jones-markov-trace):

- *Normalisation.* $\tau_n(1) = (\mathrm{Tr}\,D)^n/[2]_q^n = 1$. Also $\tau_{n+1}(x) = \tau_n(x)$ for $x \in H_n$, because the last factor contributes $\mathrm{Tr}\,D/[2]_q = 1$.
- *Trace property.* $\check R$ preserves the weight spaces $K e_1\otimes e_1$, $K e_2 \otimes e_2$ and $\mathrm{span}\{e_1\otimes e_2, e_2\otimes e_1\}$, and $D \otimes D$ is scalar on each of them. So $D^{\otimes n}$ commutes with $\rho_n(H_n)$, and cyclicity of $\mathrm{Tr}$ gives $\tau_n(xy) = \tau_n(yx)$.
- *Markov property.* The partial trace $P = (\mathrm{id} \otimes \mathrm{Tr}\,D\,\cdot)(\check R)$ is computed directly from the formulas above: $P e_1 = q \cdot q\, e_1$ and $P e_2 = (q h + q^{-1} q)\, e_2 = q^2 e_2$. So $P = q^2\,\mathrm{id}$, and

$$
\tau_{n+1}(x\sigma_n) = [2]_q^{-(n+1)}\,\mathrm{Tr}\bigl(D^{\otimes n}\rho_n(x)\, q^2\bigr) = \frac{q^2}{[2]_q}\,\tau_n(x) = \frac{q^3}{q^2+1}\,\tau_n(x) = z\,\tau_n(x).
$$

By the uniqueness part of that theorem, $\tau_n = \mathrm{tr}_M$. As a check, the model reproduces $\mathrm{tr}_M(\sigma_i\sigma_j) = z^2$ of [the Markov pair identity](#prop:markov-pair-z2).

**Step 2: Schur–Weyl splitting.** By quantum Schur–Weyl duality \cite{jimbo1986}, as a $U_q(\mathfrak{gl}_2) \otimes H_n(q)$-module,

$$
V^{\otimes n} \;\cong\; \bigoplus_{\lambda \vdash n,\ \ell(\lambda) \le 2} V(\lambda) \otimes S^\lambda .
$$

Here $D^{\otimes n}$ is the action of a group-like element of $U_q(\mathfrak{gl}_2)$, which acts on a vector of weight $(a, b)$ by $q^{a-b}$. Taking the trace of $D^{\otimes n}\rho_n(x)$ summand by summand gives $\mathrm{Tr}_{V(\lambda)}(D)\cdot\chi^\lambda(x)$, and $\mathrm{Tr}_{V(\lambda)}(D)$ is the character of $V(\lambda)$ at $\mathrm{diag}(q, q^{-1})$, which is $s_\lambda(q, q^{-1})$. The labels match the chapter: $\sigma_i$ acts by $q$ on $V(2) = \mathrm{Sym}^2_q V$, so $S^{(n)}$ is the symmetric block on which $\sigma_i \mapsto q$. Hence, for every $x \in H_n(q)$,

$$
\mathrm{tr}_M(x) = \sum_{\lambda \vdash n} \frac{s_\lambda(q, q^{-1})}{[2]_q^{\,n}}\,\chi^\lambda(x),
$$

where partitions with three or more rows contribute nothing, because a Schur polynomial in two variables vanishes on them.

**Step 3: the hook form.** The hook-content formula \cite{macdonald1995}, written with balanced $q$-integers, gives $s_\lambda(q, q^{-1}) = \prod_{x\in\lambda}[2 + c(x)]_q / [h(x)]_q$. This produces the $q$-hook product $H_q(\lambda)$ in the denominator. Setting $n = 3A$ and $x = \mathcal{A}$, the [atomic braid](#def:atomic-braid), gives the decomposition displayed in the scope.

**Check at $A = 1$.** The weights are $w_{(3)} = [4]_q/[2]_q^3$, $w_{(2,1)} = [2]_q/[2]_q^3$ and $w_{(1,1,1)} = 0$. From $[2]_q^3 = [4]_q + 2[2]_q$ we get $\mathrm{tr}_M(1) = ([4]_q + 2[2]_q)/[2]_q^3 = 1$. Also $\mathrm{tr}_M(\sigma_1) = (q[4]_q + [2]_q(q - q^{-1}))/[2]_q^3 = (q^2+1)^2/[2]_q^3 = z$. So all three Wedderburn blocks of $H_3(q)$ are present, but the alternating block $(1,1,1)$ carries zero weight in $\mathrm{tr}_M$. ∎

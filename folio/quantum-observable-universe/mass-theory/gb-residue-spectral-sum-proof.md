The idea is that the mass is the modulus of one rational function, and a rational function is the sum of its principal parts and a remainder without poles at the roots of unity. Everything therefore reduces to knowing where the Markov trace can have poles. Jones's description of the trace gives the denominator $(q^2+1)^{n-1}$ up to a power of $q$, so in $u = q^{1/2}$ the only roots of unity at which the trace can blow up are the four primitive eighth roots, with order at most $n-1$. The decomposition of the [cyclotomic principal parts](#def:cyclotomic-principal-part) then gives the formula, and evaluation at $u_0 > 0$ turns it into an identity of numbers.

**Step 1: the mass is the modulus of the trace evaluated at $q_0$.** By the [single-level categorical mass](#prop:categorical-mass-markov), $\mathfrak{m}_{q_0,\mathcal{K}} = \bigl|\int_A \rho(\beta_\mathcal{K})\bigr|$, and $\int_A$ is the Markov trace descended to the quotient by its radical, so $\int_A \rho(\beta_\mathcal{K}) = \mathrm{tr}_M(T_w)$ computed in $H_n(\mathbb{R}, q_0)$. The trace of $T_w$ is computed by the Markov rules: $\mathrm{tr}_M(1) = 1$, $\mathrm{tr}_M(x\,\sigma_{k}\,y) = z\,\mathrm{tr}_M(xy)$ for $x, y \in H_k(q)$, cyclicity, and the quadratic relation $\sigma_i^2 = h\,\sigma_i + 1$ with $h = q - q^{-1}$ \cite{jones1987}. These rules have coefficients in $\mathbb{Z}[q^{\pm1}, z]$, so they produce the same polynomial in $q^{\pm 1}$ and $z$ whether $q$ is an indeterminate or the number $q_0$. With $z = q^3/(q^2+1)$, whose denominator does not vanish at $q_0 > 0$, the value in $H_n(\mathbb{R}, q_0)$ is the evaluation of the generic trace $\mathrm{tr}_M(T_w) \in \mathbb{Q}(q)$. Hence $\mathfrak{m}_{q_0,\mathcal{K}} = |f_w(u_0)|$.

**Step 2: the trace has poles only at $u = 0$ and at the roots of $u^4 + 1$.** Induct on $n$ using the coset decomposition $T_w = T_x\,\sigma_{n-1}\,T_y$ with $x, y \in S_{n-1}$ for $w \notin S_{n-1}$: the Markov rule gives $\mathrm{tr}_M(T_w) = z\,\mathrm{tr}_M(T_y T_x)$, and $T_y T_x$ expands in the standard basis of $H_{n-1}(q)$ with coefficients in $\mathbb{Z}[h]$ \cite{jones1987}. So $\mathrm{tr}_M(T_w)$ is a polynomial of degree at most $n-1$ in $z$ with coefficients in $\mathbb{Z}[h]$, and by linearity the same holds for the image $T_w = \rho(\beta_\mathcal{K})$ of any braid. Substituting $q = u^2$,

$$
  z \;=\; \frac{u^{6}}{u^{4}+1}, \qquad h \;=\; \frac{u^{4}-1}{u^{2}},
$$

so every monomial $h^i z^k$ with $k \le n-1$ is a rational function whose denominator divides $u^{2i}(u^4+1)^{n-1}$. Therefore $f_w = \widetilde N / \bigl(c\,u^{e}(u^4+1)^{n-1}\bigr)$ with $\widetilde N \in \mathbb{Z}[u]$, $c$ a nonzero integer and $e \ge 0$. Its only possible poles are $u = 0$, which is not a root of unity, and the four roots of $u^4 + 1$, which are the primitive eighth roots of unity; at each of the latter the pole order is at most $n-1$. This is the first half of claim 1.

**Step 3: the regular part is a Laurent polynomial.** The factors $u^{e}$ and $(u^4+1)^{n-1}$ are coprime in $\mathbb{Q}[u]$, so division with remainder and Bézout's identity give the partial-fraction decomposition \cite{lang2002algebra}

$$
  f_w(u) \;=\; L(u) \;+\; \frac{B(u)}{(u^4+1)^{n-1}},
  \qquad L \in \mathbb{Q}[u^{\pm 1}],\quad B \in \mathbb{Q}[u],\quad \deg B < 4(n-1).
$$

The second term is regular at $u = 0$ and vanishes at infinity, and $L$ has no pole at any root of unity. So at each $\zeta$ with $\zeta^4 = -1$ the principal part of $f_w$ is the principal part of $B/(u^4+1)^{n-1}$. The difference $B/(u^4+1)^{n-1} - \sum_{\zeta^4=-1} \mathrm{PP}_\zeta f_w$ then has no poles at all and vanishes at infinity, so it is zero. Hence

$$
  \sum_{\zeta^4 = -1} r_\zeta(T_w; u) \;=\; \frac{B(u)}{(u^4+1)^{n-1}},
  \qquad
  f_w^{\mathrm{reg}} \;=\; f_w - \sum_{\zeta^4=-1} r_\zeta(T_w;u) \;=\; L,
$$

which is the second half of claim 1: the cyclotomic-regular part is the Laurent polynomial $L$, with rational coefficients.

**Step 4: evaluation at $u_0$.** The identity $f_w = f_w^{\mathrm{reg}} + \sum_\zeta r_\zeta(T_w; u)$ holds in $\mathbb{Q}(\zeta_8)(u)$, and $u_0 = q_0^{1/2}$ is a positive real number, which is neither $0$ nor a primitive eighth root of unity. Evaluation at $u_0$ is a ring map on the rational functions regular there, so $f_w(u_0) = f_w^{\mathrm{reg}}(u_0) + \sum_\zeta r_\zeta(T_w; u_0)$, and Step 1 turns this into the displayed formula for $\mathfrak{m}_{q_0,\mathcal{K}}$. The explicit form of $r_\zeta(T_w; u_0)$ is the defining formula of the principal part, with the Laurent coefficients written as residues and the sum truncated at the pole order bound of Step 2 \cite{ahlfors1979}. The sum of the four residue terms is $B(u_0)/(u_0^4+1)^{n-1}$ with $B$ rational, so it is real. This is claim 2.

**Step 5: the case $n = 2$.** For $n = 2$ the bound of Step 2 is $1$, so every cyclotomic pole is simple and the principal part is the residue times the Cauchy kernel, $r_\zeta(T_w; u_0) = \mathrm{Res}_{u=\zeta} f_w/(u_0 - \zeta)$. For example, $\mathrm{tr}_M(\sigma_1) = z = u^6/(u^4+1) = u^2 - u^2/(u^4+1)$, so $f^{\mathrm{reg}} = u^2$ and $r_\zeta = \zeta^{3}/\bigl(4(u-\zeta)\bigr)$ at each root of $u^4 + 1$. This is claim 3. ∎

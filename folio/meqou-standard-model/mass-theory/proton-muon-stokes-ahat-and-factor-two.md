The comparison between the discrete Jackson step $\hbar_q = 1 - q^{-1}$
([aether deformation parameter](#meqou-foundations:def:aether-parameter)), the continuum generator
$X = \ln q$ ([two carriers](#rem:cal2-carrier-stokes-relation)), the $H_3(q)$
generic-degree weights, and finite-graph bond counting rests on four exact
algebraic identities that require no analytic completion.

1. **Step-carrier chord identity and proton--muon subtraction residual.**
   For any unit $q \in R^\times$ in a commutative ring $R$, the backward
   step $\hbar_q = 1 - q^{-1}$ and two-sided Hecke step $h_q = q - q^{-1}$
   satisfy $h_q = (q + 1)\hbar_q$ and the bar-symmetric chord factorization

   $$
     q\,\hbar_q^{2} = q + q^{-1} - 2.
   $$

   For $v \in R$ and a unit $q \in R^\times$ with $\hbar_q$ and $h_q^{2} + 4$ units,
   let $\mathfrak{m}_\mu(q, v) = v / \hbar_q^{2}$ and, for an
   arbitrary offset $k_{\mathrm{sub}} \in R$, let
   $\mathfrak{m}_p(q, v; k_{\mathrm{sub}}) = 2\,\mathfrak{m}_\mu(q, v)\,F_{\mathrm{Bor}}(q) - k_{\mathrm{sub}}$
   with $F_{\mathrm{Bor}}(q) = \mathrm{tr}_M(\beta_{\mathrm{Bor}})\,[3]_q! / q^{3}$.
   Whenever $\mathfrak{m}_p(q, v; k_{\mathrm{sub}}) = r_p$ and a comparison pair
   $(r_p, r_\mu)$ satisfies $2\,r_\mu\,F_{\mathrm{Bor}}(q) - k_{\mathrm{req}} = r_p$, the
   muon discrepancy obeys the exact identity

   $$
     2\bigl(\mathfrak{m}_\mu(q, v) - r_\mu\bigr)F_{\mathrm{Bor}}(q)
     = k_{\mathrm{sub}} - k_{\mathrm{req}},
   $$

   and, when $2$, $r_\mu$ and $F_{\mathrm{Bor}}(q)$ are units of $R$, the
   relative muon discrepancy equals

   $$
     \frac{\mathfrak{m}_\mu(q, v) - r_\mu}{r_\mu}
     = \frac{k_{\mathrm{sub}} - k_{\mathrm{req}}}{2\,r_\mu\,F_{\mathrm{Bor}}(q)}.
   $$

   No value of the offset is assumed. The core proton functional
   $2\bigl(\mathfrak{m}_\mu F_{\mathrm{Bor}} - 6\bigr)$ is the instance
   $k_{\mathrm{sub}} = 12$, a selected value
   ([offset-12 instance](#rem:proton-muon-subtraction-offset-twelve-instance)).

2. **All-orders formal $\widehat{A}$-genus carrier factorization.**
   In the formal power series ring $\mathbb{Q}[[X]]$ with $q(X) = \exp(X)$,
   $q(X)^{-1} = \exp(-X)$, and $\hbar_q(X) = 1 - \exp(-X)$, define the
   reciprocal squared $\widehat{A}$-genus series

   $$
     \widehat{A}(X)^{-2}
     = \sum_{k \ge 0} \frac{2}{(2k + 2)!}\,X^{2k}
     = 1 + \frac{1}{12}X^{2} + \frac{1}{360}X^{4} + \frac{1}{20160}X^{6} + \cdots
   $$

   and its multiplicative inverse
   $\widehat{A}(X)^{2} = (\widehat{A}(X)^{-2})^{-1} \in \mathbb{Q}[[X]]$. Then
   to all orders in $\mathbb{Q}[[X]]$,

   $$
     \bigl(q(X)\,\hbar_q(X)^{2}\bigr)\,\widehat{A}(X)^{2} = X^{2},
   $$

   with low-degree Bernoulli coefficients

   $$
     \widehat{A}(X)^{2}
     = 1 - \frac{1}{12}X^{2} + \frac{1}{240}X^{4} - \frac{1}{6048}X^{6} + \cdots .
   $$

   Moreover, in any commutative ring $R$ equipped with a divided-power
   sequence $\gamma : \mathbb{N} \to R$ ($\gamma_0 = 1$ and
   $\gamma_m \gamma_n = \binom{m+n}{m}\gamma_{m+n}$), the cleared-denominator
   product of $2(\gamma_2 + \gamma_4 + \gamma_6 + \gamma_8)$ with
   $210\gamma_0 - 35\gamma_2 + 21\gamma_4 - 25\gamma_6$ equals
   $420\gamma_2 = 210\gamma_1^{2}$ in degree $2$ and vanishes identically in
   degrees $4$, $6$, and $8$.

3. **Site-versus-bond factor-$2$ handshaking.**
   Let $V$ be a finite linearly ordered vertex set and $w : V \to V \to R$ a
   symmetric loopless bond weight ($w(v, v) = 0$ and $w(u, v) = w(v, u)$ for
   all $u, v \in V$) valued in a commutative ring $R$. Summing incident bond
   weights over all sites counts every unordered bond $\{u < v\}$ with exact
   multiplicity $2$:

   $$
     \sum_{u \in V} \sum_{v \in V} w(u, v)
     = 2 \sum_{u < v} w(u, v).
   $$

   In particular, if every site carries constant incident bond load $d \in R$,
   then $|V|\cdot d = 2 \sum_{u < v} w(u, v)$. On the polyhedral side, two
   regular ideal octahedra decompose into $2 \times 4 = 8$ quarter-octahedral
   tetrahedra while the figure-eight complement decomposes into $2$ regular
   ideal tetrahedra, and the double-Borromean braid $((\sigma_0\sigma_1^{-1})^{3})^{2}$
   carries $2 \times 6 = 12$ crossings.

4. **$H_3(q)$ Iwahori--Hecke Plancherel partition and bar duality.**
   Over any commutative ring $R$ in which $q$, $1 + q$ and $1 + q + q^{2}$ are units,
   the generic-degree Plancherel weights of the asymmetric Iwahori--Hecke
   algebra $H_3(q)$ ($(T_i - q)(T_i + 1) = 0$),

   $$
     P_{(3)}^{\mathrm{Iw}}(q) = \frac{1}{(1 + q)(1 + q + q^{2})},
     \qquad
     P_{(2,1)}^{\mathrm{Iw}}(q) = \frac{q}{1 + q + q^{2}},
     \qquad
     P_{(1^3)}^{\mathrm{Iw}}(q) = \frac{q^{3}}{(1 + q)(1 + q + q^{2})},
   $$

   satisfy the partition of unity and bar-inversion duality

   $$
     P_{(3)}^{\mathrm{Iw}}(q) + 2\,P_{(2,1)}^{\mathrm{Iw}}(q) + P_{(1^3)}^{\mathrm{Iw}}(q) = 1,
     \qquad
     P_{(1^3)}^{\mathrm{Iw}}(q^{-1}) = P_{(3)}^{\mathrm{Iw}}(q),
   $$

   and at $q = 1$ (when $2$ and $3$ are units of $R$) all four
   one-dimensional weights $P_{(1^3)}^{\mathrm{Iw}}(1)$,
   $P_{(1^3)}^{\mathrm{quad}}(1) = 1/\bigl((1+1)(1+1+1)\bigr)$,
   $1/[3]_1!$, and $P_{(3)}^{\mathrm{Iw}}(1)$ equal $1/|S_3| = 1/6$.

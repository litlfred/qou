The four parts are established in order.

1. **Step-carrier chord identity and subtraction residual.**
   For $q \in R^\times$, multiplying $(q + 1)(1 - q^{-1})$ out using
   $q\,q^{-1} = 1$ gives $q - q^{-1} = h_q$, and expanding
   $q(1 - q^{-1})^{2} = q(1 - 2q^{-1} + q^{-2})$ with $q\,q^{-1} = 1$ yields
   $q - 2 + q^{-1}$.

   For the residual, the point is that the proton value and the comparison
   pair reach the same number $r_p$ by the same affine rule
   $x \mapsto 2\,x\,F_{\mathrm{Bor}}(q) - k$, once with the predicted muon value
   $\mathfrak{m}_\mu(q, v)$ and offset $k_{\mathrm{sub}}$, once with $r_\mu$ and
   offset $k_{\mathrm{req}}$. Writing out the hypotheses,

   $$
     2\,\mathfrak{m}_\mu(q, v)\,F_{\mathrm{Bor}}(q) - k_{\mathrm{sub}} = r_p,
     \qquad
     2\,r_\mu\,F_{\mathrm{Bor}}(q) - k_{\mathrm{req}} = r_p,
   $$

   and subtracting the second from the first cancels $r_p$, leaving

   $$
     2\bigl(\mathfrak{m}_\mu(q, v) - r_\mu\bigr)F_{\mathrm{Bor}}(q)
     = k_{\mathrm{sub}} - k_{\mathrm{req}}.
   $$

   This step uses only ring arithmetic, so it holds for any offset and in any
   commutative ring; the unit hypotheses serve only to give $\mathfrak{m}_\mu$
   and $F_{\mathrm{Bor}}(q)$ their denominators. A difference in the predicted muon value is therefore
   read off directly as a difference of offsets, scaled by
   $2F_{\mathrm{Bor}}(q)$. When $2$, $r_\mu$ and $F_{\mathrm{Bor}}(q)$ are units,
   the product $2\,r_\mu\,F_{\mathrm{Bor}}(q)$ is a unit, and dividing both sides
   by it gives the relative form.

2. **Formal $\widehat{A}$-genus series and divided-power jet.**
   In $\mathbb{Q}[[X]]$, $\exp(X)\exp(-X) = 1$, so the chord proof from Item 1
   gives $q(X)\,\hbar_q(X)^{2} = \exp(X) + \exp(-X) - 2$. At degree $n$, the
   coefficient of $\exp(X) + \exp(-X) - 2$ vanishes for $n \in \{0, 1\}$ and for
   all odd $n \ge 3$, while for even $n = 2k + 2$ ($k \ge 0$) it equals
   $2/(2k + 2)!$, which matches the degree-$(2k + 2)$ coefficient of
   $X^{2}\,\widehat{A}(X)^{-2}$. Hence

   $$
     X^{2}\,\widehat{A}(X)^{-2} = q(X)\,\hbar_q(X)^{2}
   $$

   in $\mathbb{Q}[[X]]$. Because the constant term of $\widehat{A}(X)^{-2}$ is
   $2/2! = 1$, which is a unit in $\mathbb{Q}$, the series $\widehat{A}(X)^{-2}$
   is invertible in $\mathbb{Q}[[X]]$. Multiplying on the right by
   $\widehat{A}(X)^{2} = (\widehat{A}(X)^{-2})^{-1}$ gives
   $\bigl(q(X)\,\hbar_q(X)^{2}\bigr)\widehat{A}(X)^{2} = X^{2}$. Solving the
   Cauchy-product equations $\widehat{A}(X)^{-2}\widehat{A}(X)^{2} = 1$ in
   degrees $0$ through $6$ from $(1, 0, 1/12, 0, 1/360, 0, 1/20160)$ determines
   the inverse coefficients $c_0 = 1$, $c_1 = c_3 = c_5 = 0$, $c_2 = -1/12$,
   $c_4 = (1/12)^{2} - 1/360 = 1/240$, and
   $c_6 = -(1/12)(1/240) - (1/360)(-1/12) - 1/20160 = -1/6048$. For any
   divided-power sequence $\gamma$ in a commutative ring $R$, the binomial law
   gives $\gamma_1^{2} = 2\gamma_2$, $\gamma_2^{2} = 6\gamma_4$,
   $\gamma_2\gamma_4 = 15\gamma_6$, $\gamma_2\gamma_6 = 28\gamma_8$, and
   $\gamma_4^{2} = 70\gamma_8$; substituting these products into the homogeneous
   components of degrees $2, 4, 6, 8$ gives $420\gamma_2 = 210\gamma_1^{2}$,
   $-70(6\gamma_4) + 420\gamma_4 = 0$,
   $(42 - 70)(15\gamma_6) + 420\gamma_6 = 0$, and
   $-120(28\gamma_8) + 42(70\gamma_8) + 420\gamma_8 = 0$.

3. **Site-versus-bond handshaking.**
   Partition $V \times V$ by trichotomy of the linear order on $V$ into
   $\{u < v\}$, the diagonal $\{u = v\}$, and $\{u > v\}$. The diagonal sum
   vanishes because $w(v, v) = 0$ for every $v \in V$. Coordinate swap
   $(u, v) \mapsto (v, u)$ bijects $\{u > v\}$ onto $\{u < v\}$, and symmetry
   $w(u, v) = w(v, u)$ identifies the two off-diagonal sums, giving
   $\sum_{u, v} w(u, v) = 2\sum_{u < v} w(u, v)$. When $\sum_{v} w(u, v) = d$
   for every $u \in V$, the left-hand side evaluates to $|V|\cdot d$. The
   octahedral and crossing-count identities $2(4v_{\mathrm{tet}}) = 8v_{\mathrm{tet}}$
   and $2 \times 6 = 12$ hold by ring arithmetic.

4. **$H_3(q)$ Plancherel partition and bar duality.**
   Bringing the three rational expressions over the common denominator
   $(1 + q)(1 + q + q^{2})$ gives the numerator

   $$
     1 + 2q(1 + q) + q^{3}
     = 1 + 2q + 2q^{2} + q^{3}
     = (1 + q)(1 + q + q^{2}),
   $$

   so their sum is $1$. Substituting $q \mapsto q^{-1}$ into
   $P_{(1^3)}^{\mathrm{Iw}}(q)$ and multiplying numerator and denominator by
   $q^{3}$ turns $q^{-3}/\bigl((1 + q^{-1})(1 + q^{-1} + q^{-2})\bigr)$ into
   $1/\bigl((q + 1)(q^{2} + q + 1)\bigr) = P_{(3)}^{\mathrm{Iw}}(q)$. At
   $q = 1$, each denominator evaluates to $2 \cdot 3 = 6$, a unit. $\square$

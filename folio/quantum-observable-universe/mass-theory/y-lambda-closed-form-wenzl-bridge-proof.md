**Idea.** A Markov trace is determined by its parameter, so it is enough to find one combination of the irreducible characters that is a Markov trace. At the parameters indexed by an integer $r \ge 1$, the right weights are principal specialisations of Schur polynomials. Adding a box to a diagram multiplies one node of a Vandermonde product by $Q$, and every property that the trace needs becomes the value of one rational function at one point. The weights are polynomials in $z$, so what holds at infinitely many $z$ holds at every $z$.

**Step 1: at most one Markov trace has parameter $z$.** Write $H_n$ for the algebra on $n$ strands. We show $H_{n+1} = H_n + H_n \sigma_n H_n$ by induction on $n$. It suffices to rewrite $\sigma_n w\, \sigma_n$ with $w \in H_n$, and by induction $w \in H_{n-1}$ or $w = a\,\sigma_{n-1} b$ with $a, b \in H_{n-1}$. In the first case $\sigma_n w\,\sigma_n = w\,\sigma_n^2 = w\,((q - q^{-1})\sigma_n + 1)$. In the second case $\sigma_n w\,\sigma_n = a\,\sigma_n\sigma_{n-1}\sigma_n\, b = a\,\sigma_{n-1}\sigma_n\sigma_{n-1}\, b$. Now a Markov trace satisfies $\mathrm{tr}(a\,\sigma_n b) = \mathrm{tr}(b a\,\sigma_n) = z\,\mathrm{tr}(ba)$, so its values on $H_{n+1}$ are given by its values on $H_n$, and $\mathrm{tr}(1) = 1$ starts the recursion.

**Step 2: Schur polynomials as Vandermonde products.** Fix $r \ge 1$ and assume first that $K$ is a field in which $q$ is not a root of unity. For $\lambda$ with at most $r$ rows put $\beta_i = \lambda_i + r - i$ and $t_i = Q^{\beta_i}$ for $1 \le i \le r$. The quotient of alternants that defines $s_\lambda$, at $x_j = Q^{j-1}$, has the entries $x_j^{\beta_i} = t_i^{\,j-1}$, so it is a quotient of two Vandermonde determinants:

$$
  s_\lambda(1, Q, \dots, Q^{r-1}) \;=\; \prod_{1 \le i < j \le r} \frac{t_i - t_j}{Q^{r-i} - Q^{r-j}} .
$$

This is the hook-content product at $X = Q^r$. The factors $1 - Q^{r + c(x)}$ over the boxes of row $i$ multiply to $\prod_{k=1}^{\beta_i}(1 - Q^k) \big/ \prod_{k=1}^{r-i}(1 - Q^k)$. The hook lengths in row $i$ are the numbers $1, \dots, \beta_i$ with the differences $\beta_i - \beta_j$, $j > i$, left out. So row $i$ contributes $\prod_{j>i}(1 - Q^{\beta_i - \beta_j}) \big/ \prod_{k=1}^{r-i}(1 - Q^k)$. Finally $t_i - t_j = -Q^{\beta_j}(1 - Q^{\beta_i - \beta_j})$, and the powers $Q^{\beta_j}$, compared with those of the empty diagram, collect to $Q^{\sum_j (j-1)\lambda_j} = Q^{n(\lambda)}$. If $\lambda$ has more than $r$ rows, the first box of row $r+1$ has content $-r$, its factor $1 - Q^0$ is $0$, and $s_{\lambda, Q^r}(Q) = 0$.

**Step 3: adding a box.** Let $\lambda + a$ be $\lambda$ with a box added at the end of row $a$. This replaces $t_a$ by $Q t_a$, so

$$
  \frac{s_{\lambda + a}}{s_\lambda} \;=\; R_a \;:=\; \prod_{j \neq a} \frac{Q t_a - t_j}{t_a - t_j} .
$$

If the box cannot be added, then $\lambda_{a-1} = \lambda_a$, so $Q t_a = t_{a-1}$ and $R_a = 0$, as it should be. The $R_a$ are the residues of the rational function

$$
  f(x) \;=\; \prod_{j=1}^{r} \frac{Q x - t_j}{x - t_j}
  \;=\; Q^r + \sum_{a=1}^{r} \frac{(Q - 1)\, t_a R_a}{x - t_a} .
$$

Two values of $f$ carry the whole proof. At $x = 0$ the product is $1$, which gives

$$
  \sum_{a=1}^{r} R_a \;=\; \frac{Q^r - 1}{Q - 1} \;=\; [r]_Q, \qquad [r]_Q := 1 + Q + \cdots + Q^{r-1} . \tag{A}
$$

Now let row $b$ of $\lambda$ end in a removable box. Then $\lambda_{b+1} < \lambda_b$, so $\beta_b - 1$ is not one of the $\beta_j$ and $x = Q^{-1} t_b$ is not a pole. There the factor $j = b$ makes $f$ zero, which gives

$$
  \sum_{a=1}^{r} R_a \cdot \frac{Q t_a}{Q t_a - t_b} \;=\; \frac{Q^r}{Q - 1} . \tag{B}
$$

**Step 4: the weighted character sum is a Markov trace at level $r$.** For $\lambda \vdash n$ put $w_\lambda = s_{\lambda, Q^r}(Q) / [r]_Q^{\,n}$ and $T_n = \sum_{\lambda \vdash n} w_\lambda\,\chi^\lambda$, where $\chi^\lambda$ is the character of the [seminormal representation](#prop:hoefsmit-seminormal-form) $V_\lambda$ with basis $v_T$, $T$ a standard tableau of shape $\lambda$. That proposition is stated for real $q > 1$; the relations of the algebra are identities between rational functions of $q$ whose denominators are powers of $q$ and factors $1 - q^{2k}$, so the same matrices define $V_\lambda$ over every $K$ of the statement. The sum $T_n$ is a trace, because each $\chi^\lambda$ is. Three things remain.

- *Restriction.* On $H_n$ the module $V_\mu$, $\mu \vdash n+1$, is the sum of the $V_\lambda$ with $\lambda$ equal to $\mu$ minus one box. Hence $T_{n+1}$ restricted to $H_n$ has the coefficient $\sum_a w_{\lambda + a}$ at $\chi^\lambda$, and this is $w_\lambda$ by (A). For $\lambda$ with more than $r$ rows both sides are $0$.
- *Normalisation.* $T_1(1) = w_{(1)} = [r]_Q/[r]_Q = 1$, and by restriction $T_n(1) = 1$ for every $n$. Since $\chi^\lambda(1) = d_\lambda$, this says $\sum_{\lambda \vdash n} d_\lambda w_\lambda = 1$.
- *Markov property.* Let $x \in H_n$, and let $T$ have shape $\mu \vdash n+1$. The generator $\sigma_n$ sends $v_T$ to $a_T v_T$ plus a multiple of $v_{s_n T}$, and $x$ does not move the box that holds $n+1$. In $s_n T$ that box is a different one, so the off-diagonal part of $\sigma_n$ contributes nothing to the trace of $x\,\sigma_n$ on $V_\mu$, which is $\sum_T x_{TT}\, a_T$. Take away the box with $n+1$, in row $a$, and let $\lambda$ be the shape that is left, whose box with $n$ is a removable box in some row $b$. The axial distance between the two boxes is $\beta_a - \beta_b + 1$, so
$$
  a_T \;=\; \frac{q - q^{-1}}{1 - Q^{-(\beta_a - \beta_b + 1)}} \;=\; \frac{Q - 1}{q} \cdot \frac{Q t_a}{Q t_a - t_b} .
$$
Summing over $a$ with the weights $w_{\lambda + a} = w_\lambda R_a / [r]_Q$ and using (B) gives $w_\lambda \cdot Q^r / (q\,[r]_Q)$, which does not depend on $b$. So $T_{n+1}(x\,\sigma_n) = z_r\, T_n(x)$ with $z_r = Q^r/(q\,[r]_Q)$, that is, $q z_r = Q^r(1-Q)/(1-Q^r)$.

**Step 5: every parameter and every ring.** For any $z$ define

$$
  w_\lambda(z) \;=\; \prod_{(i,j) \in \lambda} \frac{Q^{i-1}(1 - Q + q z) - q z\, Q^{j-1}}{1 - Q^{h(i,j)}} .
$$

At $z = z_r$ we have $1 - Q + q z_r = 1/[r]_Q$ and $q z_r = Q^r/[r]_Q$, so $w_\lambda(z_r)$ is the weight $w_\lambda$ of Step 4. The restriction rule, the normalisation and the Markov property, read block by block, are identities between polynomials in $z$ whose coefficients lie in the ring $U$ generated over $\mathbb{Z}$ by an indeterminate $q$, its inverse and the inverses of the $1 - q^m$. They hold at the infinitely many distinct values $z_r$ in the fraction field of $U$, so they hold identically. The hypotheses on $K$ say exactly that there is a ring map $U \to K$ carrying $q$ to $q$, and the identities pass along it. So $\sum_\lambda w_\lambda(z)\,\chi^\lambda$ is a Markov trace with parameter $z$ over $K$, and by Step 1 it is $\mathrm{tr}$.

**Step 6: the closed form.** From $X(1 - Q + qz) = qz$ we get $(1 - X)(1 - Q + qz) = 1 - Q$, so $w := 1 - Q + qz$ is a unit. Taking $w$ out of each factor of $w_\lambda(z)$ leaves $Q^{i-1}(1 - X Q^{j-i})/(1 - Q^{h})$, so $w_\lambda(z) = w^n s_{\lambda, X}(Q)$. The normalisation $\sum_\mu d_\mu w_\mu(z) = 1$ becomes $\sum_\mu d_\mu s_{\mu, X}(Q) = w^{-n}$. Dividing by it gives the boxed formula.

**Step 7: the coefficients are determined.** The Jucys–Murphy elements act on each $v_T$ by a power of $Q$ given by the contents of $T$. The list of contents determines $T$ and its shape, and differences of distinct powers of $Q$ are units, so for each $T$ some polynomial in the Jucys–Murphy elements is the projector onto $v_T$ in $V_\lambda$ and is $0$ in every other $V_\mu$. Its character is $1$ on $V_\lambda$ and $0$ on the others, so the value of $\mathrm{tr}$ on it is the coefficient $y_\lambda$. $\square$

**Specialisation at $z = q^3/(q^2+1)$**

At the Markov parameter $z = q^3/(q^2+1)$, so $z_{\mathrm{GL}} = qz = Q^2/(1+Q)$
with $Q = q^2$, the equation
$z_{\mathrm{GL}} = Q^r(1-Q)/(1-Q^r)$ has the **exact** solution $r = 2$.
The specialisation is then $s_\lambda(1, Q)$, a Schur polynomial in *two*
variables, which vanishes identically for $\ell(\lambda) \geq 3$ and, on the
two-row stratum $\lambda = (n-k,k)$, equals
$$
  s_{(n-k,k)}(1, Q) \;=\; Q^k \bigl(1 + Q + \cdots + Q^{\,n-2k}\bigr)
  \;=\; q^{\,n}\,[\,n-2k+1\,]_q .
$$
The $q^n$ cancels against the normaliser, leaving
$y_{(n-k,k)} = [n-2k+1]_q/[2]_q^n$ and $y_\lambda = 0$ for
$\ell(\lambda) \geq 3$. So the row cap is not an extra hypothesis: it is
$r = 2$, the dimension of the $\mathrm{SU}_q(2)$ fibre, read off the parameter itself.

**Remark (exact agreement of the two closed forms).** Per-partition agreement at $H_3$, $H_4$, $H_5$ (representative entries):

See [Table 2](#tbl:y-lambda-closed-form-wenzl-bridge-table2-data).

The two columns are the principal-specialisation formula above and the $q$-integer
closed form; they agree **identically**, not to a numerical tolerance, and
$\sum_\lambda y_\lambda d_\lambda = 1$ holds exactly at each $n$.

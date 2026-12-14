Changing the framing by $w$ full twists multiplies each Wedderburn channel of the Markov trace by a power of $q$. That power is $q^{2w\kappa_\lambda}$, where $\kappa_\lambda$ is the total content of $\lambda$. Each such factor is $1 + w\kappa_\lambda h$ to first order in $h = q - q^{-1}$. Averaging over the channels with the weights the trace gives them turns the first-order term into $w\,h$ times the *average content* $\langle c\rangle_\beta$ of the statement.

**The framed factor.** Work at real $q > 0$, and write the [Markov trace](#thm:jones-markov-trace) on $H_n(q)$ in Wedderburn form, $\mathrm{tr}_M = \sum_{\lambda \vdash n} y_\lambda \chi^\lambda$. Here $\chi^\lambda$ is the irreducible character and $y_\lambda$ is the Young-diagram weight. Changing the framing of the closure by the writhe $w$ inserts $w$ copies of the central full twist $\Delta_n^2$. The ribbon-framed chirality factor of the statement is the ratio of the twisted trace to the untwisted one:

$$
  a^{\mathrm{fr}}_K(\beta) = \frac{\mathrm{tr}_M(\beta\,\Delta_n^{2w})}{\mathrm{tr}_M(\beta)},
$$

which is defined whenever $U := \mathrm{tr}_M(\beta) = \sum_\lambda y_\lambda\chi^\lambda(\beta) \neq 0$. Each $y_\lambda$ and each $\chi^\lambda(\beta)$ is a rational function of $q$ that is regular at $q = 1$, so the hypothesis that $U$ does not vanish at $q = 1$ keeps $U$ away from $0$ on a neighbourhood of $q = 1$.

**Step 1: the twist acts by $q^{2\kappa_\lambda}$ on $V_\lambda$.** The full twist factors as the product of the multiplicative Jucys–Murphy elements, $\Delta_n^2 = L_1 L_2 \cdots L_n$, with $L_1 = 1$ and $L_{k+1} = \sigma_k L_k \sigma_k$. In Young's seminormal basis of $V_\lambda$, $L_k$ acts on the vector of a standard tableau $T$ by $q^{2c_T(k)}$, where $c_T(k)$ is the content (column minus row) of the box containing $k$ \cite[Ch. 3]{mathas1999}. The product over $k$ is the same scalar $q^{2\kappa_\lambda}$ for every $T$, with $\kappa_\lambda = \sum_{x \in \lambda} c(x)$. So $\Delta_n^2$ is central, as it must be, and acts on $V_\lambda$ by that scalar. In small cases this follows directly from the quadratic relation $\sigma^2 = h\sigma + 1$. On $H_2$ the full twist is $\sigma_1^2$, which acts by $q\cdot q = q^2$ on the symmetric channel ($\kappa = 1$) and by $(-q^{-1})^2 = q^{-2}$ on the alternating one ($\kappa = -1$). On $H_3$ the contents $3, 0, -3$ of $(3), (2,1), (1^3)$ give $q^6, 1, q^{-6}$. The general eigenvalue is cited \cite{mathas1999,kassel1995}.

Since a central element acts on each $V_\lambda$ by a scalar, $\chi^\lambda(\beta\,\Delta_n^{2w}) = q^{2w\kappa_\lambda}\chi^\lambda(\beta)$, and therefore

$$
  a^{\mathrm{fr}}_K(\beta) - 1 \;=\; \frac{1}{U}\sum_\lambda y_\lambda\,\chi^\lambda(\beta)\,\bigl(q^{2w\kappa_\lambda} - 1\bigr).
$$

**Step 2: each twist factor to second order, exactly.** Fix an integer $m$ and look at $f_m(q) = q^{2m} - 1 - m\,h$. It vanishes at $q = 1$, and so does its derivative there, $2m - m(1 + 1) = 0$; so $f_m$ is divisible by $(q - 1)^2$. Since $h^2 = (q - 1)^2 (q + 1)^2 / q^2$, the quotient $f_m / h^2$ has no pole at $q = 1$. Concretely, for $m = n \ge 0$,

$$
  q^{2n} - 1 - n\,h = (q^2 - 1)\,q^{-1}\sum_{k < n}\bigl(q^{2k+1} - 1\bigr)
  = (q - 1)^2 (q + 1)\,q^{-1} \sum_{k < n} \sum_{j \le 2k} q^j ,
$$

because each $q^{2k+1} - 1$ is $(q - 1)$ times the geometric sum $\sum_{j \le 2k} q^j$. Writing $G_n(q) = \sum_{k<n}\sum_{j \le 2k} q^j$ and clearing the remaining denominators gives

$$
  (q + 1)^2 (q^{-1} + 1)^2 \bigl(q^{2m} - 1 - m\,h\bigr) = h^2\, r_m(q),
  \qquad r_n(q) = (q^{-1} + 1)^2\, q (q + 1)\, G_n(q),
$$

and the case $m = -n < 0$ is the same identity with $q$ and $q^{-1}$ exchanged (which sends $h$ to $-h$ and fixes $h^2$). Each $r_m$ is a Laurent polynomial, and $G_n(1) = \sum_{k<n}(2k + 1) = n^2$ gives $r_m(1) = 8m^2$. Since $(q + 1)^2(q^{-1} + 1)^2 = (q + q^{-1} + 2)^2$ equals $16$ at $q = 1$, this says $q^{2m} = 1 + m\,h + h^2 \rho_m(q)$ with $\rho_m = r_m/(q + q^{-1} + 2)^2$ regular at $q = 1$ and $\rho_m(1) = m^2/2$.

**Step 3: assembling.** Apply Step 2 with $m = w\kappa_\lambda$ in each of the finitely many channels, multiply by $y_\lambda\chi^\lambda(\beta)$ and sum. With $K = \sum_\lambda y_\lambda\chi^\lambda(\beta)\kappa_\lambda$ and $T = \mathrm{tr}_M(\beta\,\Delta_n^{2w})$ this gives the single identity

$$
  (q + q^{-1} + 2)^2\,\bigl(T - U - w\,h\,K\bigr) = h^2 \sum_\lambda y_\lambda\,\chi^\lambda(\beta)\, r_{w\kappa_\lambda}(q).
$$

Dividing by $(q + q^{-1} + 2)^2\,U$, which is $16\,U(1) \neq 0$ at $q = 1$ and so nonzero near it,

$$
  a^{\mathrm{fr}}_K(\beta) = 1 + w\,h\,\frac{K}{U} + h^2\,\frac{\sum_\lambda y_\lambda\chi^\lambda(\beta)\, r_{w\kappa_\lambda}(q)}{(q + q^{-1} + 2)^2\, U}.
$$

The middle term is $w\,h\,\langle c\rangle_\beta$. The last term is $h^2$ times a ratio of functions regular at $q = 1$ whose denominator does not vanish there, so it is $O(h^2)$. This is the claimed expansion: the first-order coefficient is linear in the writhe and weighted by the average content.

Two consequences can be read off directly. For $w = 0$, for instance an amphichiral closure, the linear term vanishes and $a^{\mathrm{fr}}_K = 1 + O(h^2)$. For a braid whose trace lies entirely in the symmetric channel of $H_2$ ($\kappa = 1$), $\langle c\rangle_\beta = 1$, and the statement's $1 + w h$ holds exactly to first order. ∎

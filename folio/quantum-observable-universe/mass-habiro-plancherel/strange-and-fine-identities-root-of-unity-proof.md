Both identities come from the polynomial method of Bryson, Ono, Pitman and Rhoades \cite{bryson-ono-pitman-rhoades2012}. One builds a polynomial $D$ whose value at $1$ is the right-hand side, and which satisfies a first-order functional equation relating $D(tx)$ to $D(x)$. Running that equation around the $N$-th roots of unity, from $1$ through $\zeta, \zeta^2, \dots$ back to $\zeta^N = 1$, telescopes to the left-hand side. The two identities differ only in the weights.

**Newton sums.** Let $p_m(x) = \prod_{j=1}^{m} (x - t^j)$, and for weights $w_0, \dots, w_{N-1} \in R$ put $D(x) = \sum_{m=0}^{N-1} w_m\, p_m(x)$. Then $D(1) = \sum_m w_m\, b_m$. The nodal polynomials shift nicely: since $tx - t^{j+1} = t(x - t^j)$,
$$
  p_{m+1}(tx) = t^{m+1}(x - 1)\,p_m(x), \qquad t^m p_{m-1}(x) = x\,p_{m-1}(x) - p_m(x).
$$
Substituting into $D(tx)$ and comparing with $(x - 1)^2 D(x)$ gives, with $N = n + 1$,
$$
  D(tx) - (x - 1)^2 D(x) \;=\; w_0 + (x - 1)\Bigl( x \sum_{m=0}^{n-1} (w_{m+1} - w_m)\, p_m(x) + w_0 - x\, w_n\, p_n(x) \Bigr).
$$

**Vanishing at roots of unity.** For $1 \le e < N$ one has $t^{N-e} = \zeta^e$, because $t^{N-e}\zeta^N = (\zeta t)^{N-e}\zeta^e$. So $\zeta^e$ is one of the nodes, and $p_m(\zeta^e) = 0$ for all $m \ge N - e$; in particular $p_n(\zeta^e) = 0$.

**From the functional equation to $D(1)$.** Suppose $D(t x) = (x - 1)^2 D(x) + r(x)$ holds at $x = \zeta^{m+1}$ for every $m < N$. Since $t\,\zeta^{m+1} = \zeta^m$, this reads
$$
  D(\zeta^m) = (\zeta^{m+1} - 1)^2\, D(\zeta^{m+1}) + r(\zeta^{m+1}),
$$
a backward recurrence. Unrolling it from $m = 0$ to $m = N - 1$,
$$
  D(1) = \prod_{j < N} (\zeta^{j+1} - 1)^2\; D(\zeta^N) + \sum_{n < N} \prod_{j < n} (\zeta^{j+1} - 1)^2\; r(\zeta^{n+1}).
$$
The first product contains the factor $\zeta^N - 1 = 0$, and $\prod_{j<n}(\zeta^{j+1} - 1)^2 = a_n^2$. Hence $D(1) = \sum_{n<N} r(\zeta^{n+1})\, a_n^2$.

**Item 1.** Take all weights equal to $1$. The sum over $m$ in the shift identity vanishes, and at $x = \zeta^e$, $1 \le e < N$, also $p_n(x) = 0$, so the right side is $1 + (x - 1) = x$. At $x = \zeta^N = 1$ the factor $x - 1$ vanishes and the right side is $1 = x$ as well. So $r(x) = x$, and $\sum_n b_n = D(1) = \sum_n \zeta^{n+1} a_n^2$.

**Item 2.** Take $w_m = \Psi_m$. Then $w_0 = 1$ and $w_{m+1} - w_m = (-1)^{m+1}\zeta^{\binom{m+2}{2}} = -(-1)^m \prod_{j=1}^{m+1} \zeta^j$. The aim is $r \equiv 1$, which needs
$$
  x \sum_{m=0}^{n-1} (w_{m+1} - w_m)\, p_m(x) = -1 \qquad \text{at } x = \zeta^e,\ 1 \le e < N .
$$
This is Newton interpolation of $1/x$ at the nodes $y_j = t^j$, whose inverses are $\zeta^j$. By induction on $E$,
$$
  x \sum_{m=0}^{E-1} (-1)^m\, p_m(x) \prod_{j=1}^{m+1} \zeta^j \;=\; 1 - (-1)^E\, p_E(x) \prod_{j=1}^{E} \zeta^j :
$$
adding the term $m = E$ turns $-(-1)^E p_E(x)\prod_{j \le E}\zeta^j$ into $-(-1)^E p_E(x) \prod_{j \le E}\zeta^j\,(1 - x\zeta^{E+1})$, and $1 - x\zeta^{E+1} = -\zeta^{E+1}(x - t^{E+1})$ because $t^{E+1}\zeta^{E+1} = 1$, which gives the term for $E + 1$. Take $E = N - e$: then $p_E(\zeta^e) = 0$, so the sum up to $E - 1$ equals $1$ at $x = \zeta^e$, and the terms with $E \le m < n$ vanish there because $p_m(\zeta^e) = 0$. With the sign of $w_{m+1} - w_m$ this is the required $-1$. The shift identity then gives $r(\zeta^e) = 1 + (\zeta^e - 1)(-1 + 1 - 0) = 1$, and at $x = 1$ again $r(1) = w_0 = 1$. Therefore $\sum_n \Psi_n b_n = D(1) = \sum_n a_n^2$. $\square$

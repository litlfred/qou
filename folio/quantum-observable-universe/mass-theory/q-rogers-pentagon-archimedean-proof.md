**Proof.** The identity holds exactly at $q = 1$, where it is the classical Rogers–Abel five-term relation, so it suffices to show that each $q$-deformed term moves away from its classical value only at second order. The reason is a symmetry: $1/[n]_q$ is an even function of $\log q$, so its first-order variation vanishes, and the only work is to bound the second-order term uniformly in $n$.

Write $q = e^{h}$ with $h$ real, so $q - 1 = h + O(h^2)$ and it suffices to prove the error is $O(h^2)$; for $q \in [\tfrac12, 2]$ one has $|h| \le 1$ and $h^2 \le 4(q-1)^2$. Expanding the quotient,

$$
  [n]_q = \sum_{j=0}^{n-1} e^{a_j h}, \qquad a_j = n - 1 - 2j .
$$

The exponents are symmetric about $0$ ($a_{n-1-j} = -a_j$), which is where the evenness in $h$ comes from. Pairing $j$ with $n-1-j$ gives $[n]_q = \sum_j \cosh(a_j h) \ge n$. When $n|h| \le 1$, each $|a_j h| \le 1$, so $|e^{a_j h} - 1 - a_j h| \le (a_j h)^2 \le (nh)^2$; the linear terms $a_j h$ add up to $0$ by the symmetry, hence $|[n]_q - n| \le n^3h^2$ and

$$
  \Bigl|\frac{1}{[n]_q} - \frac{1}{n}\Bigr| = \frac{|[n]_q - n|}{n\,[n]_q} \le \frac{n^3h^2}{n^2} = n h^2 .
$$

When $n|h| > 1$ the same bound holds trivially: both $1/[n]_q$ and $1/n$ lie in $(0, 1/n]$, so their difference is at most $1/n < n h^2$. So $|1/[n]_q - 1/n| \le n h^2$ for every $n \ge 1$, with no restriction on $h$.

Hence, for $|z| \leq r < 1$,

$$
  \bigl|\mathrm{Li}_2^q(z) - \mathrm{Li}_2(z)\bigr| \leq \sum_{n \geq 1} \frac{|z|^n}{n}\,\Bigl|\frac{1}{[n]_q} - \frac{1}{n}\Bigr| \leq h^2 \sum_{n \geq 1} r^n,
$$

and for $|x - 1| \leq r < 1$, likewise $|\log_q(x) - \log(x)| \leq h^2 \sum_n n\,r^n$. Now assemble, under the hypotheses of the statement. Each of the five dilogarithm terms moves by at most $h^2 r/(1-r)$, which accounts for $5r/(1-r)$. For the product, write
$$
  \log_q A\,\log_q B - \log A\,\log B = (\log_q A - \log A)\,\log_q B + \log A\,(\log_q B - \log B).
$$
With $S(r) = \sum_n n\,r^n$ as in the statement, one has $|\log x| \le \sum_n |x-1|^n/n \le S(r)$, and $|\log_q B| \le |\log B| + S(r)h^2 \le 2S(r)$ for $|h| \le 1$, so the product moves by at most $S(r)h^2 \cdot 2S(r) + S(r) \cdot S(r)h^2 = 3S(r)^2h^2$.

At $h = 0$ the two classical counterparts agree by the Rogers–Abel five-term identity \cite{rogers1907, abel1826}, in the form

$$
  \mathrm{Li}_2(u) + \mathrm{Li}_2(v) - \mathrm{Li}_2(uv) -
  \mathrm{Li}_2(\alpha) - \mathrm{Li}_2(\beta) =
  \log\!\!\left(\frac{1-u}{1-uv}\right) \cdot \log\!\!\left(\frac{1-v}{1-uv}\right)
$$

(Lewin \cite{lewin1981}, §1.6). This classical identity is cited, not reproved. Subtracting it from the $q$-deformed combination leaves only the differences bounded above, which gives the displayed estimate.

For $q \in [\tfrac12, 2]$, $h = \log q$ satisfies $|h| \le 1$ and $|h| \le 2|q-1|$, so $h^2 \le 4(q-1)^2$. For the uniform statement, let $K$ be a compact subset of $(0,1)^2$. The seven functions $u, v, uv, \alpha, \beta$ and $1 - A$, $1 - B$ are continuous on $K$ with values in $(0, 1)$, so each attains a maximum below $1$ there. Taking $r$ to be the largest of these maxima, one $r < 1$ serves for every $(u, v) \in K$, and the constant $5r/(1-r) + 3S(r)^2$ does not depend on $(u, v)$. $\square$

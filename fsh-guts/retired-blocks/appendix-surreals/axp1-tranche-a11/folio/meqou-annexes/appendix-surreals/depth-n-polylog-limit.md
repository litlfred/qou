*Volume 1 core:* The general mathematical statement below is promoted to Volume 1 in [the weight-$n$ $q$-polylogarithm limit proposition](#meqou-geometry-and-mass:prop:depth-n-polylog-regulator-limit); this annex entry preserves the original cross-reference target and annex context.

Let $n \ge 2$. For $q > 0$ let $[k]_q = q^{k-1} + q^{k-3} + \dots + q^{1-k}$. A **$q$-polylogarithm of weight $m$** is a series
$$
  \mathrm{Li}_m^q(z) = \sum_{k \ge 1} \frac{z^k}{k^{m-b}\,[k]_q^{\,b}}, \qquad 0 \le b \le m .
$$
For $m = 2$ and $b = 1$ it is the $q$-dilogarithm of the [depth-two limit](#meqou-geometry-and-mass:prop:depth-two-regulator-nonvanishing). In each weight $m \le n$ choose one value of $b$. Let $c = (c_0, \dots, c_n)$ be real numbers with $c_0 = 1$, and write $\Re_n$ for the imaginary part if $n$ is even and for the real part if $n$ is odd. For $0 < |z| \le 1$ let
$$
  f_c^q(z) = \Re_n\Bigl(\mathrm{Li}_n^q(z) + \sum_{r=1}^{n-1} c_r (\log|z|)^r\, \mathrm{Li}_{n-r}^q(z) + c_n (\log|z|)^n\Bigr),
$$
and let $f_c$ be the same expression with the classical polylogarithms. On the unit circle a product with $(\log|z|)^i$, $i > 0$, counts as $0$, so only $\mathrm{Li}_n^q$ and $\mathrm{Li}_n$ remain. For $|z| > 1$ put $f_c^q(z) = (-1)^{n+1} f_c^q(1/z)$ and $f_c(z) = (-1)^{n+1} f_c(1/z)$. So $f_c^q$ is the part $\Re_n$ of $\mathrm{Li}_n^q$ modulo products with $\log|z|$. The *single-valued polylogarithm* $D_n$ is $f_c$ for
$$
  c_r = \frac{(-1)^r}{r!} \quad (r < n), \qquad c_n = \frac{1}{2\,n!}
$$
\cite[§1]{zagier1990}. The same formulas define $D_1(z) = \tfrac12 \log|z| - \log|1 - z|$. The number $c_n$ counts only for odd $n$.

1. **The limit.** For every $c$ and every $z \ne 0$, $\lim_{q \to 1} f_c^q(z) = f_c(z)$. In particular the $q$-polylogarithm of weight $n$, corrected with the coefficients of $D_n$, tends to $D_n(z)$.
2. **Inversion.** $D_n(1/z) = (-1)^{n+1} D_n(z)$ for every $z \ne 0$.
3. **$D_n$ is the only choice modulo products.** The following are equivalent.
   - For every $u \ne 1$ with $|u| = 1$ the function $t \mapsto f_c(e^t u)$ has a Taylor expansion of order $n$ at $t = 0$: there is a real polynomial $p$ with $f_c(e^t u) = p(t) + o(t^n)$ for $t \to 0$ from both sides.
   - There are real numbers $b_i$ such that $f_c = D_n + \sum_{i} b_i\, (\log|z|)^i\, D_{n-i}$, where $i$ runs through the even numbers with $0 < i < n$.
4. **Goncharov's trilogarithm.** For $0 < |z| \le 1$ it is $\operatorname{Re}\bigl(\mathrm{Li}_3(z) - \log|z|\, \mathrm{Li}_2(z) + \tfrac13 (\log|z|)^2\, \mathrm{Li}_1(z)\bigr)$ \cite[(8)]{hain1994}, continued by the same sign rule. It is equal to $D_3 - \tfrac16 (\log|z|)^2 D_1$.

For even $n$ the function $D_n$ is the one of the [sign theorem](#prop:single-valued-polylog-sign), which says where it vanishes. For $n = 2$ the sum in item 3 is empty, so $f_c$ passes the test exactly if it is the Bloch--Wigner function $D_2 = D$. By item 3, for $n \ge 3$ smoothness of order $n$ across the circle does not single out one function; compare \cite[§3]{hain1994}. The choice changes $D_n$ only by products.

At a number $\sigma(z)$, for an embedding $\sigma$ of a number field, item 1 attaches the value $D_n(\sigma(z))$ to $\mathrm{Li}_n^q$, up to products. Which combinations of these values are regulators of classes in $K_{2n-1}$ of the field is Zagier's conjecture, and is not part of this statement.

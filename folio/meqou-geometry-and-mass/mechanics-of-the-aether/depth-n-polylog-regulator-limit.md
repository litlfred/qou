*Let $n \ge 2$. For $q > 0$, write $[k]_q = q^{k-1} + q^{k-3} + \dots + q^{1-k}$ and define the weight-$m$ $q$-polylogarithm $\mathrm{Li}_m^q(z) = \sum_{k \ge 1} z^k / (k^{m-b}[k]_q^b)$ ($0 \le b \le m$). Write $\Re_n$ for $\operatorname{Im}$ if $n$ is even and $\operatorname{Re}$ if $n$ is odd. Given real coefficients $c = (c_0, \dots, c_n)$ with $c_0 = 1$, set on $0 < |z| \le 1$*
$$
  f_c^q(z) \;=\; \Re_n\!\Bigl(\mathrm{Li}_n^q(z) + \sum_{r=1}^{n-1} c_r (\log|z|)^r\,\mathrm{Li}_{n-r}^q(z) + c_n (\log|z|)^n\Bigr),
$$
*let $f_c$ be the $q = 1$ version, and extend both to $|z| > 1$ by $f_c^q(z) = (-1)^{n+1} f_c^q(1/z)$ and $f_c(z) = (-1)^{n+1} f_c(1/z)$. Let $D_n$ be Zagier's single-valued polylogarithm ($c_r = (-1)^r / r!$ for $r < n$, $c_n = 1/(2\,n!)$ \cite[§1]{zagier1990}; $D_1(z) = \tfrac12\log|z| - \log|1 - z|$). Then:*

1. **Limit as $q \to 1$.** *For every choice of $c$, exponents $b_r \le n - r$, and $z \neq 0$, $\lim_{q \to 1} f_c^q(z) = f_c(z)$; in particular the corrected $q$-polylogarithm converges to $D_n(z)$.*
2. **Inversion.** *$D_n(1/z) = (-1)^{n+1} D_n(z)$ for every $z \neq 0$, and for even $n$, $D_n$ coincides with the Bloch--Ramakrishnan function.*
3. **Uniqueness modulo logarithmic products.** *The function $t \mapsto f_c(e^t u)$ admits a two-sided $n$-th order Taylor expansion at $t = 0$ for every $u \neq 1$ with $|u| = 1$ if and only if there exist real scalars $b_i$ ($b_0 = 1$) such that*
   $$
     f_c(z) \;=\; \sum_{\substack{0 \le i < n \\ i \text{ even}}} b_i\,(\log|z|)^i\,D_{n-i}(z).
   $$
4. **Goncharov's trilogarithm.** *For $n = 3$, the function $\operatorname{Re}\bigl(\mathrm{Li}_3(z) - \log|z|\,\mathrm{Li}_2(z) + \tfrac13(\log|z|)^2\mathrm{Li}_1(z)\bigr)$ \cite[(8)]{hain1994} (extended by $z \mapsto 1/z$) equals $D_3(z) - \tfrac16(\log|z|)^2 D_1(z)$.*

**Scope.** For $n = 2$, smoothness across the unit circle singles out the Bloch--Wigner function $D_2 = D$; for $n \ge 3$, smoothness of order $n$ does not single out one function (compare \cite[§3]{hain1994}), and the choice changes $D_n$ only by products. Which combinations of the values $D_n(\sigma(z))$ are regulators of classes in $K_{2n-1}$ of a number field is Zagier's conjecture and is not part of this statement.

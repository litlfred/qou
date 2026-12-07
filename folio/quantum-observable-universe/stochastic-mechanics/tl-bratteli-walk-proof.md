Item 1 is the recursion. Item 2 evaluates it at $n = 1$. For the closed form, induct on $n$: $(q - q^{-1})B_{n+2} = (q+q^{-1})(q^{n+1} - q^{-n-1}) - (q^{n} - q^{-n}) = q^{n+2} - q^{-n-2}$.

For item 3 put $a = q^{n}$, $u = a^{-1}$, $v = q^{-1}$. Then $p_{\downarrow}(n) = (a - u)/\big(t\,(aq - uv)\big)$ and $1/(1+q^{2}) = v/t$, so
$$
\frac{1}{1+q^{2}} - p_{\downarrow}(n) = \frac{v(aq - uv) - (a - u)}{t\,(aq - uv)} = \frac{u\,(1 - v^{2})}{t\,(aq - uv)} \ge 0 .
$$
For the upper bound it suffices that $1 - v^{2} \le u\,t\,(aq - uv) = q^{2} + 1 - u^{2} - u^{2}v^{2}$. The difference of the two sides is $q^{2} - u^{2} + v^{2}(1 - u^{2})$, which is nonnegative because $u \le 1 < q$.

Item 4 needs a lower bound on the down probability that does not depend on $n$, and the recursion gives one directly. For $q > 1$ the closed form shows $B_k > 0$ for $k \ge 1$ (and $B_0 = 0$), because $q - q^{-1} > 0$ and $q^{-k} < 1 < q^{k}$. Then $t B_n - B_{n+1} = B_{n-1} \ge 0$, so $t B_n \ge B_{n+1}$ and $p_{\downarrow}(n) = B_n/(t B_{n+1}) \ge 1/t^{2} = p_{\downarrow}(1)$ for every $n \ge 1$: the first step is the least likely place to turn back. So every down step has conditional probability at least $1/[2]^{2} > 0$, whatever the past of the path. The conditional sum of these probabilities along any path therefore diverges, and Lévy's conditional form of the second Borel–Cantelli lemma (Mathlib `MeasureTheory.ae_mem_limsup_atTop_iff`) gives infinitely many down steps almost surely. Item 3 adds where the down probability settles: it approaches $1/(1+q^{2})$ from below, within $q^{-2n}$. Item 5 is the hook-length count, together with far commutation in the Temperley–Lieb and Hecke algebras.

The Lean theorem `tl_bratteli_walk` bundles items 1, 2, 3, the deterministic bound of item 4 (`p_down_ge`) and item 5; the almost-sure step of item 4 is cited \cite{mathlib2020}; Lean statement pending.

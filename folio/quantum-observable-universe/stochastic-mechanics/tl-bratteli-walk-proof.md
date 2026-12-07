Item 1 is the recursion. Item 2 evaluates it at $n = 1$. For the closed form, induct on $n$: $(q - q^{-1})B_{n+2} = (q+q^{-1})(q^{n+1} - q^{-n-1}) - (q^{n} - q^{-n}) = q^{n+2} - q^{-n-2}$.

For item 3 put $a = q^{n}$, $u = a^{-1}$, $v = q^{-1}$. Then $p_{\downarrow}(n) = (a - u)/\big(t\,(aq - uv)\big)$ and $1/(1+q^{2}) = v/t$, so
$$
\frac{1}{1+q^{2}} - p_{\downarrow}(n) = \frac{v(aq - uv) - (a - u)}{t\,(aq - uv)} = \frac{u\,(1 - v^{2})}{t\,(aq - uv)} \ge 0 .
$$
For the upper bound it suffices that $1 - v^{2} \le u\,t\,(aq - uv) = q^{2} + 1 - u^{2} - u^{2}v^{2}$. The difference of the two sides is $q^{2} - u^{2} + v^{2}(1 - u^{2})$, which is nonnegative because $u \le 1 < q$.

Item 4 follows from item 3: once $q^{-2n}$ is below $1/(2(1+q^{2}))$, every down step has probability at least $1/(2(1+q^{2}))$, independently of the past, and the second Borel–Cantelli lemma applies to the conditional probabilities. Item 5 is the hook-length count, together with far commutation in the Temperley–Lieb and Hecke algebras.

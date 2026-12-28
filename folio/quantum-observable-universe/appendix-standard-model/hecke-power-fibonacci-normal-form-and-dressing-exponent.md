*Let $R$ be a commutative ring and $F_n(h)$ the Fibonacci polynomials, $F_0 = 0$, $F_1 = 1$, $F_{n+2} = hF_{n+1} + F_n$.*

1. *(Normal form.) If $s^2 = hs + 1$ then $s^{n+1} = F_{n+1}(h)s + F_n(h)$ for every $n$.*
2. *(Laurent form.) If $qq^{-1} = 1$, then $(q + q^{-1})F_n(q - q^{-1}) = q^n - (-q^{-1})^n$.*
3. *(Traces.) $q \cdot q^n + q^{-1}(-q^{-1})^n = [2]F_{n+1}$ and $q^{-1}q^{n+1} + q(-q^{-1})^{n+1} = [2]F_n$; the binomial forms satisfy $1 + 3h^2 + h^4 = F_5$, $1 + 6h^2 + 5h^4 + h^6 = F_7$, and $F_{n+4} = (h^2 + 2)F_{n+2} - F_n$.*
4. *(Exponent.) Put $V_n = q^n + q^{-n}$, so $V_1 = [2]$. For every $e$, if $2^eV_5r = V_7V_1^e$ (the mass ratio $r$), $c^2r^2 = 1$ (the cosine $c$) and $x = 1 - c^2$, then $x(V_7V_1^e)^2 = (V_7V_1^e)^2 - (2^e)^2V_5^2$; at the classical point every exponent gives $r = 1$ up to $2^{e+1}$-torsion. With $qq^{-1} = 1$, $(q^2q^6 + q^{-6})(q^5 + q^{-5}) = (q^2q^4 + q^{-4})(q^7 + q^{-7})$.*
5. *(No affine count.) There are no integers $a, b$ with $10a + 4b = 1$.*

The corpus mass ratio $m_Z/m_W = (P_3/P_2)([2]/2)^2$ of [the torus-link identification](#ident:electroweak-higgs-torus-link-triplet) uses the binomial polynomials $2P_m$, which part 3 identifies with the Fibonacci values $F_{2m+1}$: up to $[2]$, the trace of $\sigma^{2m}$ with channel weights $(q, q^{-1})/[2]$, while the Plancherel trace gives $F_{2m-1}$, one rung lower. Part 4 shows the dressing exponent $e$ is not fixed by the on-shell relation or by the classical limit, and that the exponent-$0$ step is a single-trace ratio with channel weights $(q^2, 1)$. Part 5 says no per-carrier count $n(k) = ak + b$ over the four carriers sums to the exponent $1$ used for $N_v$. The choice of exponent stays a named choice.

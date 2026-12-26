*Over a commutative ring, let $F_n(h)$ be the Fibonacci polynomials, $F_0 = 0$, $F_1 = 1$, $F_{n+2} = hF_{n+1} + F_n$.*

1. *If $s^2 = hs + 1$, then $s^{n+1} = F_{n+1}(h)\,s + F_n(h)$ for every $n$.*
2. *If $q\,q^{-1} = 1$, then $(q + q^{-1})\,F_n(q - q^{-1}) = q^n - (-q^{-1})^n$; the channel-weighted trace $q\cdot q^n + q^{-1}(-q^{-1})^n$ equals $[2]\,F_{n+1}(h)$, and the Plancherel trace is one rung lower, $[2]\,F_n(h)$.*
3. *For any exponent $e$: if $2^e V_5\,r = V_7\,V_1^{\,e}$, $c^2 r^2 = 1$ and $s = 1 - c^2$, then $s\,(V_7V_1^{\,e})^2 = (V_7V_1^{\,e})^2 - 4^e V_5^2$. At the custodial point, where $V_n = 2$ and $V_1 = 2$, every exponent gives $2^{e+1}(r - 1) = 0$, so, as a one-line corollary, $r = 1$ (that is, $M_Z = M_W$) when $2$ is cancellable.*
4. *There are no integers $a, b$ with $10a + 4b = 1$: no integer affine per-carrier dressing count $n(k) = ak + b$ over the four carriers $\sigma^2, \sigma^4, \sigma^6, \sigma^8$ adds up to the tree exponent $1$.*

Part 1 is the skein normal form of a power of a Hecke generator, with $h = q - q^{-1}$. Part 3 states the on-shell angle for an unspecified dressing exponent $e$; part 4 rules out the simplest way of deriving $e$ from per-carrier counts.

> **Scope.** None of this fixes the exponent or the step. It records what they must be, given the torus-link ratio.

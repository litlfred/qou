Let $R$ be a commutative ring and $t \in R$, and define the balanced integers $B_0 = 0$, $B_1 = 1$, $B_{n+2} = t\,B_{n+1} - B_n$. At $t = [2] = q + q^{-1}$ these are the balanced $q$-integers: $(q - q^{-1})B_n = q^{n} - q^{-n}$. On the two-row Bratteli diagram of the Temperley–Lieb tower, the walk from the vertex of spin $n/2$ moves up with weight $p_{\uparrow}(n) = B_{n+2}/(t B_{n+1})$ and down with weight $p_{\downarrow}(n) = B_n/(t B_{n+1})$.

1. $B_{n+2} + B_n = t\,B_{n+1}$, so $p_{\uparrow} + p_{\downarrow} = 1$ wherever $t B_{n+1}$ is invertible.
2. At $n = 1$, $B_2 = [2]$ and $B_3 = [2]^2 - 1 = [3]$, so $p_{\uparrow}(1) = [3]/[2]^2$ and $p_{\downarrow}(1) = 1/[2]^2$, the Markov weights of the two idempotents of the Hecke algebra on two strands.
3. Over an ordered field with $q > 1$, for every $n \ge 1$,
$$
0 \;\le\; \frac{1}{1+q^{2}} - p_{\downarrow}(n) \;\le\; q^{-2n}.
$$
So $p_{\downarrow}(n) \to 1/(1+q^{2}) > 0$, with an explicit rate.
4. Consequently, for real $q > 1$, the down probability is at least $1/[2]^2$ at every vertex $n \ge 1$, and for the walk started at the vertex $0$, almost every path makes infinitely many down steps: a path of the walk reverses infinitely often almost surely. The walk drifts upward, but its number of reversals does not stabilise.

The block count of the algebra on three strands is recorded in [the three-strand Temperley--Lieb blocks](#rem:tl-bratteli-walk-three-strands).

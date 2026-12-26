*Over a strictly ordered commutative ring let $D(x) = T - xH(1 - cx)$, let $F$ satisfy $F(x)\,D(x) = 1$ on $I = \{x : 0 \leq x,\ xT \leq 2\}$, and assume $T > 0$, $H, c \geq 0$, $4H \leq T^2$, $2c \leq T$.*

1. *On $I$: $T \leq 2D(x)$, $D(x) \leq T$, and $F$ maps $I$ into $\{x : 1 \leq Tx,\ xT \leq 2\}$.*
2. *$T^2\,|F(x) - F(y)| \leq 4H\,|x - y|$ on $I$. For a fixed point $\alpha^* \in I$, $T^{2n}\,|F^n(x_0) - \alpha^*| \leq (4H)^n\,|x_0 - \alpha^*|$. With $4H < T^2$ the fixed point in $I$ is unique.*
3. *The fixed-point equation $1/\alpha = T - \alpha H(1 - c\alpha)$ is the resolvent equation $T = 1/\alpha + R(\alpha)$ with $R(w) = Hw - cHw^2$. With $s^2 = T^2 - 4H$ and $(T + s)w = 1$, $2w$ is a root of $Hx^2 - Tx + 1$, the semicircle resolvent.*
4. *A connected graph with two external legs and only cubic vertices has $V = 2L$; with only quartic vertices, $V = L$.*

So if [the electroweak fixed point](#ident:electroweak-vev-fixed-point) lies in the window and $4H < T^2$, iterating $F$ from any start in the window converges to it, with error shrinking by $4H/T^2$ per step. The contraction constant is proportional to the loop factor $H$, so each iteration adds one order in $H$: heuristically, iteration is the loop expansion (part 4 gives the loop count of the graphs). Part 3 reads the same equation as a free-probability law with free cumulants $(H, -cH)$.

> **Scope.** Generic in $T$, $H$, $c$. The identification with the corpus values ($H = [2]_q/(8p)$, $c = h^2$) is the identification block's. No measured value.

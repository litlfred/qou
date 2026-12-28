*Let $K$ be a strictly ordered commutative ring and $T > 0$, $H \ge 0$, $c \ge 0$ with $4H \le T^2$ and $2c \le T$. Put $D(x) = T - xH(1 - cx)$ and let $F$ satisfy $F(x)D(x) = 1$ on $I = \{x : 0 \le x,\ xT \le 2\}$.*

1. *(Contraction.) $F$ maps $I$ into $[1/T, 2/T]$, $T^2|F(x) - F(y)| \le 4H|x - y|$ on $I$, and $T^{2n}|F^n(x_0) - \alpha| \le (4H)^n|x_0 - \alpha|$ for a fixed point $\alpha \in I$. If $4H < T^2$, the fixed point in $I$ is unique.*

*Over any commutative ring:*

2. *(R-transform.) $a^{-1} = T - aH(1 - ca)$ if and only if $T = a^{-1} + R(a)$ with $R(w) = Hw - cHw^2$; for $c = 0$ and $s^2 = T^2 - 4H$, $w = (T + s)^{-1}$ gives $H(2w)^2 - T(2w) + 1 = 0$, the semicircle resolvent.*
3. *(Hecke cumulants.) If $m_2 = hm_1 + m_0$, $m_3 = hm_2 + m_1$, $m_0 = 1$, $m_1 = 0$, then $m_2 - m_1^2 = 1$ and $m_3 - 3m_1m_2 + 2m_1^3 = h$.*
4. *(Rescaling.) Over a domain, if $\kappa_2 = \lambda^2s$, $\kappa_3 = \lambda^3r$, $\kappa_3 = -c\kappa_2$ and $\lambda \ne 0$, then $\kappa_2r^2 = c^2s^3$.*
5. *(Loops.) For cubic vertices with two external legs, $3V = 2I + 2$ and $L = I - V + 1$ give $V = 2L$; for quartic vertices $V = L$.*

So the fixed-point equation of [the electroweak vev identification](#ident:electroweak-higgs-torus-link-triplet), read with $T$ the tree, $H$ the single-period term and $c$ the loop contraction, has, provided $4H < T^2$ and $2c \le T$, at most one solution in the window, and any solution is the limit of the iterates (the loop expansion) with the geometric error of part 1. Existence is not proved here, and whether the corpus values of $H$ and $c$ meet the two inequalities is not checked. It is exactly an R-transform equation with free cumulants $\kappa_2 = H$, $\kappa_3 = -cH$; the free law of a Hecke generator has $\kappa_2 = 1$, $\kappa_3 = h$. Part 4 is the constraint any rescaling between the two must satisfy. Which law the vev resolvent is, and why, is not derived here.

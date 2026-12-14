*For a braid word $T_w$ write $u = q^{1/2}$ and
$\mathrm{tr}_M(T_w, q) = p_w(u)/d_w(u)$ in lowest terms, with
$p_w, d_w \in \mathbb{Z}[u]$. The numerator $p_w$, like every polynomial in
$\mathbb{Z}[u]$, admits a unique finite Habiro expansion with integer
coefficients of bounded degree,*

$$
  p_w(u) \;=\; \sum_{m=0}^{M} a_m(u) \cdot (u;\,u)_m,
  \qquad
  a_m \in \mathbb{Z}[u],
  \qquad \deg_u a_m \le m,
  \qquad M(M+1)/2 \le \deg_u p_w,
$$

*where $(u;\,u)_m = \prod_{k=1}^{m}(1-u^{k})$ is the $q$-Pochhammer symbol.
It is an exact, finite rational evaluation, not a truncated series.*

The trace itself is not a polynomial in $u$: at $z = q^3/(q^2+1)$,
$\mathrm{tr}_M(\sigma_1) = z = u^6/(u^4+1)$, which is why the expansion is applied
to the numerator.

For the :refterm[neutron]{#categorical-neutron}–:refterm[proton]{#categorical-proton} difference the expansion is applied to the
numerator of $\mathrm{tr}_M(\beta_n) - \mathrm{tr}_M(\beta_p)$ over a common
denominator. Subtracting the two coefficient lists directly is not valid at
$z = q^3/(q^2+1)$, because the denominators differ: $d_p = 4u^{18}(u^4+1)^2$ and
$d_n = 4u^{18}$.

Under the archimedean evaluation $u \mapsto u_0 = 1 + \varepsilon$ with
$\varepsilon > 0$ small, $(u_0;\,u_0)_m = (-1)^m\, m!\,\varepsilon^m\bigl(1 + O(m^2\varepsilon)\bigr)$,
so each $(u_0;\,u_0)_m$ with $m \ll 1/\varepsilon$ contributes a factor that
shrinks like $\sim \hbar_q^m$, where $\hbar_q = q - q^{-1} = 4\varepsilon + O(\varepsilon^2)$
is the universal aether Planck quantum.

At the :refterm[aether]{#aether} square-root $u_0$ the range is
$m \ll 1/(u_0 - 1) \approx 19$; the exact algebraic values at the aether
$q_0$ are not reproduced here.

The verified proton Habiro coefficients, the uniqueness of the archimedean
evaluation, and the scope of the exact evaluation are collected in
[the Habiro precision-ladder context](#rem:habiro-precision-ladder-equivalence-context).

**Archimedean specialisation.** The Habiro / precision-ladder Taylor coefficients ($\mathbb{N}\to\mathbb{R}$) are the real archimedean evaluations of the generic Habiro-ring expansion; the real coefficient sequences sit on the archimedean side of the algebraic→archimedean wall, acknowledged here.

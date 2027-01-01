*Let $K$ be a commutative ring and $q \in K^\times$ a unit for which every $q^n - 1$, $n \ge 1$, is a unit, $\zeta = \beta\gamma$, $L = X_+X_-$ as in [the ladder result](#prop:weight-block-ladder-q-laplacian), and $[n]_x = 1 + \cdots + x^{n-1}$. For $(w_1, w_2, n) \in \mathbb{Z}\times\mathbb{Z}\times\mathbb{N}$ put $a = |w_1|$, $m = |w_2|$ and let $f$ be the product of $\alpha^a$ (if $w_1 \ge 0$) or $\delta^a$ (if $w_1 < 0$) with $\beta^m$ (if $w_2 \ge 0$) or $\gamma^m$ (if $w_2 < 0$). There is a polynomial $p$ of degree $n$ over $K$, with a unit as leading coefficient, such that $v_{(w_1,w_2,n)} = f\,p(\zeta)$ satisfies $Lv = \lambda v$ with*

$$
\lambda = \begin{cases}
 [a+n]_{q^{-2}}\,[m+n+1]_{q^2} & w_1 \ge 0,\ w_2 \ge 0,\\
 [a+m+n]_{q^{-2}}\,[n+1]_{q^2} & w_1 \ge 0,\ w_2 < 0,\\
 [n]_{q^{-2}}\,[a+m+n+1]_{q^2} & w_1 < 0,\ w_2 \ge 0,\\
 [m+n]_{q^{-2}}\,[a+n+1]_{q^2} & w_1 < 0,\ w_2 < 0,
\end{cases}
$$

*and $\theta_{u,v}$ multiplies it by $u^{w_1}v^{w_2}$. These vectors freely generate $\mathcal{O}_q(\mathrm{SU}(2))$. With $\iota^* = (-w_1, -w_2, n)$ for $\iota = (w_1, w_2, n)$ and $h$ the Haar functional,*
$$
  h(v_\iota\, v_{\kappa}) = 0 \ \text{ for } \kappa \ne \iota^*, \qquad h(v_\iota\, v_{\iota^*}) \in K^\times, \qquad
  x = \sum_{\iota} \frac{h(x\,v_{\iota^*})}{h(v_\iota\,v_{\iota^*})}\,v_\iota \quad \text{for every } x .
$$

If $K$ is a field, the hypothesis says that $q$ is not a root of unity. This is the quantum [Peter–Weyl](#prop:quantum-peter-weyl) decomposition seen from the operator $L$, over a commutative ring and without a star, a completion or an inner product. The polynomials are of little $q$-Jacobi type \cite{klimyk-schmudgen1997}; they are fixed here up to a unit by the eigenvalue equation, and matching them with a named family or with the representation coefficients $D^j_{mn}$ is not part of the statement. The eigenfamily is biorthogonal and not orthogonal for $h$, since $h$ pairs weight $(w_1, w_2)$ with $(-w_1, -w_2)$. On the self-dual weight $(0,0)$ it is orthogonal, and that block carries the triads of [the sign law](#prop:triad-coupling-spectral-sign-law). In a similar way, let $L_s$ be the operator on $K[\zeta]$ with $L\bigl((\alpha\gamma)^sQ(\zeta)\bigr) = (\alpha\gamma)^s(L_sQ)(\zeta)$. For each $s \ge 1$, $L_s$ is symmetric for the pairing $(P, Q) \mapsto h\bigl(P(\zeta)(\beta\delta)^s \cdot (\alpha\gamma)^sQ(\zeta)\bigr)$, and its eigenpolynomials are orthogonal for it, with units as norms.

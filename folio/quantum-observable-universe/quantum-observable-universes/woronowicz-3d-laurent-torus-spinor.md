Over any commutative ring $R$ (simultaneously covering characteristic-zero polynomial rings and finite modular residue rings $\mathbb{Z}/2^N\mathbb{Z}$) with an invertible pair $q_2, q_2^{-1} \in R$ ($q_2 q_2^{-1} = 1$), model the $\mathbb{Z}$-graded maximal-torus character modes $z^m \in R[z, z^{-1}]$ of the odd quantum sphere of Vaksman and Soibelman \cite{vaksman-soibelman1988,vaksman-soibelman1990} and the Schubert-leaf torus decomposition of Levendorskii and Soibelman \cite{levendorskii-soibelman1991} over the equatorial base sphere of Podleś \cite{podles1987} as functions $f \colon \mathbb{Z} \to R$. Setting $u(m) := (q_2^{-1})^m$ for $m \ge 0$ and $u(-k) := q_2^k$ for $k > 0$, the vertical Jackson Reeb difference acts diagonally on weight modes by
$$
(\Delta_{\mathrm{Reeb}} f)(m) := \bigl(1 - u(m)\bigr)\, f(m).
$$
Three exact ring-level checks follow without fractions or matrix coordinates:

1. **Base-sphere and classical vanishing.** On the invariant Podleś base sector $m = 0$, $u(0) = 1$, so $(\Delta_{\mathrm{Reeb}} f)(0) = 0$ for every $q_2$; at the classical specialization $q_2 = q_2^{-1} = 1$, $u(m) = 1$ for all $m \in \mathbb{Z}$, so $\Delta_{\mathrm{Reeb}} f = 0$ identically.
2. **Cleared internal chiral vertical eigenvalues.** On the two internal spin-$1/2$ weight sectors where the cleared vertical Reeb eigenvalues $\delta_+, \delta_- \in R$ satisfy $(q_2 + 1)\delta_+ = 1$ and $(q_2 + 1)\delta_- = -q_2$, the diagonal vertical blocks $1 - 2 q_2 \partial_0$ and $1 + 2 q_2^{-1} \partial_0$ of [the pre-fibre Woronowicz $q$-Kostant theorem](#thm:woronowicz-3d-kostant-quillen-bismut-spinor) evaluate to opposite cleared chiral shifts
   $$
   (q_2 + 1)(1 - 2 q_2 \delta_+) = -(q_2 - 1), \qquad (q_2 + 1)(1 + 2 q_2^{-1} \delta_-) = +(q_2 - 1),
   $$
   both squaring to $(q_2 - 1)^2$ and vanishing at $q_2 = 1$.
3. **Corpus midpoint square.** For any chiral projector $P^2 = P$ and off-diagonal horizontal operator $D_0$ ($P D_0 + D_0 P = D_0$) with chirality $\Gamma = 2P - 1$, the doubled midpoint operator $2\mathcal{D}_{q,\mathrm{LC}} := 2 q_{\mathrm{inv}} D_0 + \hbar_q \Gamma$ of [the categorical Dirac operator](#def:categorical-dirac-operator) satisfies $(2\mathcal{D}_{q,\mathrm{LC}})^2 = 4 q_{\mathrm{inv}}^2 D_0^2 + \hbar_q^2 \cdot 1$.

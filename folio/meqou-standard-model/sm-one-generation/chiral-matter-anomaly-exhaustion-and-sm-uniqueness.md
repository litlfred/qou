*Let $R$ be a strictly ordered :refterm[commutative ring]{#commutative-ring}, let $r_V, y_Q, y_u, y_d, y_L, y_e, y_\nu, k_{\mathrm{gen}} \in R$ satisfy $1 < r_V$ and $1 \le k_{\mathrm{gen}}$, and let $r_{\mathrm{nat}} \in \mathbb{N}$. For the five-field chiral multiplet $(Q, u^c, d^c, L, e^c)$ under $\mathrm{SU}(r_V) \times \mathrm{SU}(2)_L \times \mathrm{U}(1)_Y$ (and its six-field extension adding a gauge singlet $\nu^c$ of hypercharge $y_\nu$), define the anomaly traces*
$$
  A_{\mathrm{col}}^{(3)} = 2 - 1 - 1, \qquad
  A_{\mathrm{col},Y} = 2 y_Q + y_u + y_d, \qquad
  A_{\mathrm{weak},Y}(r_V, y_Q, y_L) = r_V y_Q + y_L,
$$
$$
  A_{\mathrm{grav},Y}^{(5)} = 2 r_V y_Q + r_V y_u + r_V y_d + 2 y_L + y_e, \qquad
  A_{Y^3}^{(5)} = 2 r_V y_Q^3 + r_V y_u^3 + r_V y_d^3 + 2 y_L^3 + y_e^3,
$$
*with six-field extensions $A_{\mathrm{grav},Y}^{(6)} = A_{\mathrm{grav},Y}^{(5)} + y_\nu$ and $A_{Y^3}^{(6)} = A_{Y^3}^{(5)} + y_\nu^3$, mixed six-field traces $A_{Y^2 X}^{(6)} = 2 r_V y_Q^2 x_Q + r_V y_u^2 x_u + r_V y_d^2 x_d + 2 y_L^2 x_L + y_e^2 x_e + y_\nu^2 x_\nu$ and $A_{Y X^2}^{(6)} = 2 r_V y_Q x_Q^2 + r_V y_u x_u^2 + r_V y_d x_d^2 + 2 y_L x_L^2 + y_e x_e^2 + y_\nu x_\nu^2$, canonical odd hypercharge power sums*
$$
  C_n(r_V) = 2 r_V \cdot 1^n + r_V(-(r_V + 1))^n + r_V(r_V - 1)^n + 2(-r_V)^n + (2 r_V)^n,
$$
*and coherent sequential heavy-quark gluon-fusion enhancement $\mu_{\mathrm{ggH}}(k) = (1 + 2 k)^2$. Then the following seven algebraic identities hold over $R$, $\mathbb{N}$, and $\mathbb{Z}$:*

1. *Five-field chiral anomaly factorization and complete three-branch exhaustion.* The cubic colour trace vanishes identically ($A_{\mathrm{col}}^{(3)} = 0$), substituting the linear locks yields the exact factorization
   $$
     A_{Y^3}^{(5)}(r_V, y_Q, y_u, -2 y_Q - y_u, -r_V y_Q, 2 r_V y_Q)
       = -6\, r_V\, y_Q \bigl(y_u + (r_V + 1) y_Q\bigr)\bigl(y_u - (r_V - 1) y_Q\bigr),
   $$
   and all four five-field hypercharge anomalies vanish ($A_{\mathrm{col},Y} = A_{\mathrm{weak},Y} = A_{\mathrm{grav},Y}^{(5)} = A_{Y^3}^{(5)} = 0$) if and only if $(y_Q, y_u, y_d, y_L, y_e)$ lies on one of three branches: the vector-like branch ($y_Q = y_L = y_e = 0$, $y_d = -y_u$), the canonical chiral branch ($y_u = -(r_V + 1) y_Q$, $y_d = (r_V - 1) y_Q$, $y_L = -r_V y_Q$, $y_e = 2 r_V y_Q$), or its $u^c \leftrightarrow d^c$ relabelling ($y_u = (r_V - 1) y_Q$, $y_d = -(r_V + 1) y_Q$, $y_L = -r_V y_Q$, $y_e = 2 r_V y_Q$) \cite{geng-marshak1989,minahan-ramond-warner1990}.

2. *Cleared electric-charge quantization, odd-$r_V$ baryon neutrality, rank specializations, and Witten doublet parity.* On the canonical chiral branch normalized by $2 r_V y_Q = 1$, the cleared electric charges satisfy $2 r_V(-y_u) = r_V + 1$, $2 r_V(-y_d) = -(r_V - 1)$, $2 r_V((-y_u) - (-y_d)) = 2 r_V$, $2 y_L = -1$, and $y_e = 1$. For every $k \in R$ with odd colour rank $r_V = 2 k + 1$, normalization $2(2k+1) y_Q = 1$, $y_u = -(2k+2) y_Q$, and $y_d = 2k y_Q$, the $(k+1)$-up/$k$-down colour-singlet state carries cleared charge $2(2k+1)$ ($Q = +1$) and the $k$-up/$(k+1)$-down state carries cleared charge $0$ ($Q = 0$). Specializing the cubic :refterm[polynomial]{#polynomial} to $r_V = 3, 5, 7$ gives $-18 y_Q (y_u + 4 y_Q)(y_u - 2 y_Q)$, $-30 y_Q (y_u + 6 y_Q)(y_u - 4 y_Q)$, and $-42 y_Q (y_u + 8 y_Q)(y_u - 6 y_Q)$ respectively. Finally, the Witten $\mathrm{SU}(2)_L$ global anomaly doublet count $r_{\mathrm{nat}} + 1$ is even if and only if $r_{\mathrm{nat}}$ is odd \cite{witten1982}.

3. *Six-field cubic factorization and sterile right-handed neutrino neutrality.* For the six-field multiplet with $y_e = 2 r_V y_Q - y_\nu$,
   $$
     A_{Y^3}^{(6)}(r_V, y_Q, y_u, -2 y_Q - y_u, -r_V y_Q, 2 r_V y_Q - y_\nu, y_\nu)
       = -6\, r_V\, y_Q \bigl(y_u + (1 - r_V) y_Q + y_\nu\bigr)\bigl(y_u + (1 + r_V) y_Q - y_\nu\bigr).
   $$
   Whenever $A_{\mathrm{weak},Y}(r_V, y_Q, y_L) = 0$, $y_H = r_V y_Q$, and Dirac Yukawa invariance $y_L + y_H + y_\nu = 0$ hold for some $y_H \in R$, necessarily $y_\nu = 0$.

4. *Unique anomaly-free $\mathrm{U}(1)_{(B-L)_{r_V}}$ extension and necessity of $\nu^c$.* For every Higgs-neutral flavour-universal extra $\mathrm{U}(1)_X$ assignment ($x_u = x_d = -x_Q$, $x_e = x_\nu = -x_L$) satisfying $A_{\mathrm{weak},X}(r_V, x_Q, x_L) = 0$, the charges are uniquely locked to $x_L = -r_V x_Q$ and $x_e = x_\nu = r_V x_Q$, and alongside the assumed $A_{\mathrm{weak},X} = 0$ the remaining five pure and mixed anomalies ($A_{\mathrm{col},X}$, $A_{\mathrm{grav},X}^{(6)}$, $A_{X^3}^{(6)}$, $A_{Y^2 X}^{(6)}$, and $A_{Y X^2}^{(6)}$ evaluated on the canonical chiral hypercharges with $y_\nu = 0$) vanish identically. Conversely, in the five-field theory without $\nu^c$, any Higgs-neutral flavour-universal assignment ($x_u = x_d = -x_Q$, $x_e = -x_L$) satisfying $A_{\mathrm{weak},X} = 0$ and $A_{\mathrm{grav},X}^{(5)} = 0$ forces $x_Q = 0$.

5. *Four-dimensional hypercharge power-sum selection.* For $r_V > 1$, the linear and four-dimensional cubic traces vanish ($C_1(r_V) = 0$, $C_3(r_V) = 0$), whereas the six-dimensional fifth-power trace satisfies $C_5(r_V) = 20\, r_V^3 (r_V - 1)(r_V + 1) > 0$ strictly.

6. *Sequential heavy-quark gluon-fusion enhancement.* The coherent cross-section factor satisfies $\mu_{\mathrm{ggH}}(0) = 1$, $\mu_{\mathrm{ggH}}(1) = 9$, $\mu_{\mathrm{ggH}}(2) = 25$, and $\mu_{\mathrm{ggH}}(k_{\mathrm{gen}}) \ge 9$ for $k_{\mathrm{gen}} \ge 1$.

7. *Constructive integer non-vacuity at $r_V = 3, 5, 7$.* Over $\mathbb{Z}$, the cleared assignments $(1, -4, 2, -3, 6)$ at $r_V = 3$, $(1, -6, 4, -5, 10)$ at $r_V = 5$, and $(1, -8, 6, -7, 14)$ at $r_V = 7$ satisfy $A_{Y^3}^{(5)} = 0$ with $C_5(3) = 4320$, $C_5(5) = 60000$, and $C_5(7) = 329280$.

*Reading.* Together with [the constituent completeness proposition](#prop:sm-constituents-complete) and [the specialization corollary](#cor:sm-completeness-from-generic-qou), this theorem solves the generic-$r_V$ five- and six-field anomaly polynomial equations over a strictly ordered commutative ring $R$ before specializing to $r_V = 3$: hypercharge branches, odd-$r_V$ baryon charge quantization, Witten doublet parity, sterile right-handed neutrino neutrality under Dirac Yukawa invariance, and the Higgs-neutral $\mathrm{U}(1)_{(B-L)_{r_V}}$ extension all follow algebraically from the chosen five- and six-field representation content and anomaly equations. Combinatorial generation readings and empirical collider exclusions of $N_g \ge 4$ lie outside the theorem and are tracked in the comparison remark below.

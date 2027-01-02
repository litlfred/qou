*Let $R$ be a commutative ring and $q \in R^\times$ a unit, and write $z_k = q^k$ for the $q$-holonomic shift coordinate \cite{garoufalidis-le-2005}.*

1. *(Denominator-free ladder, Hopf, and Hahn--Exton recurrences.) Every three-term recurrence $C_k J_{k+2} = A_k J_{k+1} - B_k J_k$ in $R$ satisfies the cleared continued-fraction identity $C_k J_k J_{k+2} = A_k J_k J_{k+1} - B_k J_k^2$ ([the ladder remark](#meqou-foundations:rem:colour-tower-ladder)), while any recurrence of order $r + 1 \ge 3$ lifts to an $(r+1)$-channel linear transfer step on $R^{r+1}$. In particular:*
   - *The unknot character $U_k(q) = \sum_{j=0}^k q^{k-2j}$ satisfies $(q - q^{-1})U_k(q) = q^{k+1} - q^{-(k+1)}$ and $U_{k+2}(q) = (q + q^{-1})U_{k+1}(q) - U_k(q)$ \cite{wenzl1988}.*
   - *The positive Hopf link sum $J^{\mathrm{Hopf}}_k(q) = \sum_{m=0}^{k(k+2)} q^{-2m}$ satisfies $(q - q^{-1})J^{\mathrm{Hopf}}_k(q) = q - q^{-(2k^2+4k+1)}$ and the order-$2$, $z$-degree-$8$ $q$-holonomic recurrence (Newton slopes $\{4, 0\}$)*
$$
  q^{10} z_k^4 (q^6 z_k^4 - 1)\bigl(J^{\mathrm{Hopf}}_{k+2}(q) - J^{\mathrm{Hopf}}_{k+1}(q)\bigr) = (q^{10} z_k^4 - 1)\bigl(J^{\mathrm{Hopf}}_{k+1}(q) - J^{\mathrm{Hopf}}_k(q)\bigr).
$$
   - *For any coefficient family $c_{k,m} \in R$ satisfying $c_{k,m} = (1 - Q^{k+m+1})c_{k+1,m}$ and $(1 - Q^{m+1})c_{k,m+1} = -Q^{m+1}c_{k+1,m}$, the formal Hahn--Exton $q$-Bessel series $F_k(X) = \sum_{m \ge 0} c_{k,m} X^{k+2m} \in R[[X]]$ \cite{koekoek-lesky-swarttouw2010,gasper-rahman-2004} obeys the order-$2$, $Q^k$-degree-$1$ index contiguity relation*
$$
  X\,F_{k+2}(X) + X\,F_k(X) = \bigl((1 - Q^{k+1}) + X^2\bigr)\,F_{k+1}(X).
$$
2. *(Framing-invariant degree-span obstruction to $q$-Askey and two-strand torus recurrences.) Under the extreme $q$-degree laws $\delta_{\min}(k) = -7k^2 - 11k$, $\delta_{\max}(p; k) = 4k^2 + 4k$, and $\delta_{\max}(n; k) = 6k^2 + 6k$, the degree spans $\mathrm{span}_q(J_k(p)) = 11k^2 + 15k$ and $\mathrm{span}_q(J_k(n)) = 13k^2 + 17k$ are invariant under arbitrary colour-dependent framing twists $q^{\tau(k)}$ ([the framed colour tower](#prop:mtower-framed-colour-tower)). Their discrete second differences $\Delta^2\mathrm{span}_q = 22$ (proton, outer Newton slopes $\{8, 14\}$) and $\Delta^2\mathrm{span}_q = 26$ (neutron, outer Newton slopes $\{12, 14\}$) \cite{kalfagianni-tran2015} are unequal to every integer $\le 6$, in particular to the span curvatures of the little $q$-Jacobi and unknot recurrences ($0$, [the Jackson ladder](#rem:mtower-ladder-log-det)), the Hahn--Exton $q$-Bessel recurrence ($\le 2$), the Hopf link ($4$), and the trefoil ($6$) under every framing normalization.*

3. *(Colour-one polynomials from the Ocneanu trace.) Let $q\,q_i = 1$ in $R$, let $\mathrm{tr}_2$ be the rank-$2$ Ocneanu--Turaev trace on $H_3(q)$, built from Jimbo's $R$-matrix on $(R^2)^{\otimes 3}$ with $\mathrm{tr}_2(1) = (1 + q^2)^3$, and for a braid word $w$ with exponent sum $e(w)$ set $J_1(w) = q^{-3-2e(w)}\,\mathrm{tr}_2(w)$, the trace normalised so that each strand carries the quantum dimension $q + q^{-1}$ and corrected for the framing. For the five lift words $w = (\sigma_0\sigma_1^{-1})^3 u$ with $u = \sigma_0^2\sigma_1\sigma_0^2$ ($a$), $\sigma_0^2\sigma_1^{-1}\sigma_0^2$ ($b$), $\sigma_0\sigma_0^{-1}\sigma_1\sigma_0^2$ ($c$), $\sigma_0\sigma_0^{-1}\sigma_1^{-1}\sigma_0^2$ ($d$) and $\sigma_0^{-2}\sigma_1^{-1}\sigma_0^2$ ($f$), of exponent sums $5, 3, 3, 1, -1$, and for $J_1(p) = \frac14\bigl(J_1(a) + J_1(b) + J_1(c) + J_1(d)\bigr)$, $J_1(n) = \frac14\bigl(J_1(b) + 2J_1(d) + J_1(f)\bigr)$,*
$$
  \begin{aligned}
  4\,q^{18} J_1(p; q) &= q^{26} - q^{24} - q^{22} + 3 q^{20} - 2 q^{18} + 9 q^{16} - 3 q^{14} \\
 &\quad {} + 7 q^{12} + 2 q^{10} - 2 q^8 + 6 q^6 - 6 q^4 + 5 q^2 - 2, \\
  4\,q^{18} J_1(n; q) &= q^{30} - q^{28} + 2 q^{26} - 4 q^{24} + 2 q^{22} + q^{20} + q^{18} \\
 &\quad {} + 9 q^{16} - 2 q^{14} + 8 q^{12} - 2 q^{10} + 3 q^6 - 4 q^4 + 3 q^2 - 1,
  \end{aligned}
$$
   *as identities in $R$ after multiplying through by the stated powers of $q$; the same holds for the loop-normalised trace $\mathrm{tr}_2/(1 + q^2)^3$ whenever $1 + q^2$ is a unit.*

The extreme-degree laws assumed in item (2) are proved for $k = 1, 2$, where $J_k(w)$ is the quantum trace of the closure of $w$ with every strand coloured by the $(k+1)$-dimensional representation of $U_q(\mathfrak{sl}_2)$, built from its $R$-matrix \cite{kassel1995} and corrected for the framing; at $k = 1$ this agrees with item (3). For $k \ge 3$ they remain assumed. The higher-colour polynomials and the recurrence-order bounds are computed, not proved, here; they are collected in [the nucleon colour data remark](#rem:mtower-nucleon-colour-symbolic-data).

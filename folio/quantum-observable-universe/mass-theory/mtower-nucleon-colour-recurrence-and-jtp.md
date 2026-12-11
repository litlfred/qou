*Let $R$ be a commutative ring and $q \in R^\times$ a unit, and write $z_k = q^k$ for the $q$-holonomic shift coordinate \cite{garoufalidis-le-2005}.*

1. *(Denominator-free ladder, Hopf, and Hahn--Exton recurrences.) Every three-term recurrence $C_k J_{k+2} = A_k J_{k+1} - B_k J_k$ in $R$ satisfies the cleared continued-fraction identity $C_k J_k J_{k+2} = A_k J_k J_{k+1} - B_k J_k^2$ ([the ladder remark](#rem:colour-tower-ladder)), while any recurrence of order $r + 1 \ge 3$ lifts to an $(r+1)$-channel linear transfer step on $R^{r+1}$. In particular:*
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

3. *(Colour-one nucleon polynomials from the braid closures.) Let $\rho$ be the action of the braid group $B_3$ on the two-dimensional multiplicity space of $V_{1/2}$ in $V^{\otimes 3} = V_{3/2} \oplus V_{1/2}^{\oplus 2}$, where $V$ is the spin-$\tfrac12$ module of $U_q(\mathfrak{sl}_2)$:*
$$
  \rho(\sigma_0) = \begin{pmatrix} q & 1 \\ 0 & -q^{-1} \end{pmatrix},
  \qquad
  \rho(\sigma_1) = \begin{pmatrix} -q^{-1} & 0 \\ 1 & q \end{pmatrix}.
$$
*These matrices are invertible over $R$ and satisfy the braid relation $\rho(\sigma_0\sigma_1\sigma_0) = \rho(\sigma_1\sigma_0\sigma_1)$ and the Hecke relation $(\rho(\sigma_i) - q)(\rho(\sigma_i) + q^{-1}) = 0$. For a $3$-braid word $\beta$ of writhe $\mathrm{wr}(\beta)$ put*
$$
  J_1(\beta) = q^{-2\,\mathrm{wr}(\beta)}\bigl([4]\,q^{\mathrm{wr}(\beta)} + [2]\,\mathrm{tr}\,\rho(\beta)\bigr),
  \qquad [4] = q^3 + q + q^{-1} + q^{-3}, \quad [2] = q + q^{-1},
$$
*the framing-corrected quantum trace over the two channels of $V^{\otimes 3}$ (the $V_{3/2}$ channel, on which each generator acts by $q$, and the $V_{1/2}$ channel). It depends only on the conjugacy class of $\beta$. The five eleven-letter Borromean-core words are $w = (\sigma_0\sigma_1^{-1})^3\,\sigma_0^{\epsilon_1}\sigma_0^{\epsilon_2}\sigma_1^{\epsilon_3}\sigma_0^2$ with $(\epsilon_1, \epsilon_2, \epsilon_3) = (+,+,+), (+,+,-), (+,-,+), (+,-,-), (-,-,-)$ for $w = a, b, c, d, f$. Their closures give the cleared colour-one polynomials in $R$:*
$$
  \begin{aligned}
  q^{18}\bigl(J_1(a) + J_1(b) + J_1(c) + J_1(d)\bigr) &= q^{26} - q^{24} - q^{22} + 3 q^{20} - 2 q^{18} + 9 q^{16} - 3 q^{14} \\
 &\quad {} + 7 q^{12} + 2 q^{10} - 2 q^8 + 6 q^6 - 6 q^4 + 5 q^2 - 2, \\
  q^{18}\bigl(J_1(b) + 2J_1(d) + J_1(f)\bigr) &= q^{30} - q^{28} + 2 q^{26} - 4 q^{24} + 2 q^{22} + q^{20} + q^{18} \\
 &\quad {} + 9 q^{16} - 2 q^{14} + 8 q^{12} - 2 q^{10} + 3 q^6 - 4 q^4 + 3 q^2 - 1,
  \end{aligned}
$$
*and over $\mathbb{Z}$ each $J_1(w)$ takes the value $4$ at $q = 1$. That $J_1(\beta)$ is the colour-one Jones polynomial of the closed braid $\hat\beta$, so that the left-hand sides are $4q^{18}J_1(p; q)$ and $4q^{18}J_1(n; q)$, is the agreement of this trace with the Markov trace across strand numbers \cite{jones1987}, cited and not proved here.*

The extreme-degree data behind the laws of item (2), the colours $k \ge 2$ and the recurrence-order bounds are computed, not proved, here; they are collected in [the nucleon colour data remark](#rem:mtower-nucleon-colour-symbolic-data).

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

The colour-one nucleon polynomials, the extreme-degree data behind the laws of item (2), and the recurrence-order bounds are computed, not proved, here; they are collected in [the nucleon colour data remark](#rem:mtower-nucleon-colour-symbolic-data).

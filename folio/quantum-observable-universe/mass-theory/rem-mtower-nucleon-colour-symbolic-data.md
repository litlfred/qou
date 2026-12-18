This remark collects the computed data that accompany [the nucleon colour recurrence proposition](#prop:mtower-nucleon-colour-recurrence-and-jtp). They come from [an exact symbolic computation of the nucleon colour tower](https://github.com/litlfred/qou/blob/main/computations/probes/nucleon_colour_tower_symbolic_recurrence_probe.py); they are not derived from the braid closures in this paper.

**Colour-one nucleon polynomials and link separation.** For the five eleven-crossing Borromean-core $3$-braid closures $w \in \{a, b, c, d, f\}$ generating $J_k(p; q) = \frac{1}{4}\bigl(J_k(a) + J_k(b) + J_k(c) + J_k(d)\bigr)$ and $J_k(n; q) = \frac{1}{4}\bigl(J_k(b) + 2J_k(d) + J_k(f)\bigr)$, every pure closure specializes at $q = 1$ to $2^2 = 4$ (two-component links, versus $2^3 = 8$ for the three-component Borromean core), none coincides with the positive Hopf link or the torus link $T(2, 4)$, and the cleared colour-$1$ polynomials in $R[q]$ are
$$
  \begin{aligned}
  4\,q^{18} J_1(p; q) &= q^{26} - q^{24} - q^{22} + 3 q^{20} - 2 q^{18} + 9 q^{16} - 3 q^{14} \\
 &\quad {} + 7 q^{12} + 2 q^{10} - 2 q^8 + 6 q^6 - 6 q^4 + 5 q^2 - 2, \\
  4\,q^{18} J_1(n; q) &= q^{30} - q^{28} + 2 q^{26} - 4 q^{24} + 2 q^{22} + q^{20} + q^{18} \\
 &\quad {} + 9 q^{16} - 2 q^{14} + 8 q^{12} - 2 q^{10} + 3 q^6 - 4 q^4 + 3 q^2 - 1.
  \end{aligned}
$$

Given these five cleared polynomials, their values at $q = 1$, the two displayed sums and the separation at $q = 2$ from $q^{12}(q^2+1)(q^4+1)$ (positive Hopf link) and $q^6(q^2+1)(q^8+q^4-q^2+1)$ ($T(2,4)$) are direct polynomial checks.

**Higher colours and recurrence bounds.** Exact dual-prime number-theoretic-transform reconstruction confirms for $1 \le k \le 6$ that $J_k(w; q) \in \mathbb{Z}[q^2, q^{-2}]$ with $J_k(w; 1) = (k+1)^2$, trailing terms $\frac{(-1)^k}{2} q^{-7k^2-11k}$ (proton) and $\frac{(-1)^k}{4} q^{-7k^2-11k}$ (neutron), and leading terms $+\frac{1}{4} q^{4k^2+4k}$ (proton) and $+\frac{1}{4} q^{6k^2+6k}$ (neutron). By the theorem of Garoufalidis and L\^e \cite{garoufalidis-le-2005}, both nucleon sequences are $q$-holonomic; for eleven crossings the general Wilf--Zeilberger order bound exceeds $8 \times 10^{21}$, any annihilator of order $r \ge 2$ and $z$-degree $D \ge 22$ ($p$) or $D \ge 26$ ($n$) with ten held-out verification rows requires at least $K \ge 81$ ($p$) and $K \ge 93$ ($n$) colours, and finite-field nullspace elimination across $K = 450$ colours excludes every scalar order-$2$ annihilator of $z$-degree $D \le 145$. At the real parameter $q_0 > 1$, the colour-tower ratios $r_k = J_k(q_0)/J_{k-1}(q_0)$ satisfy both identities of [the formal Jacobi triple product](#thm:mtower-jacobi-triple-product-rothe) at $u = q_0^{-1}$, $p = q_0^{-2}$ and render the downward slot sums $\sum_{k \ge 1} \bigl(-\mathrm{Li}_2^{q_0}(-1/r_k)\bigr)$ rapidly convergent while excluding single-channel little $q$-Jacobi and $q$-Bessel ladders; any $q$-holonomic annihilator of $J_k(p; q)$ or $J_k(n; q)$ either has order $r \ge 3$ or has order $r = 2$ with $z$-degree $D \ge 146$.

The extreme-degree laws assumed in item (2) of the proposition are the degrees found by this reconstruction for $1 \le k \le 6$; the arithmetic of the order bounds is proved, but the reconstruction and the conclusion about annihilators rest on the computation and on \cite{garoufalidis-le-2005}.

Let $R$ be a commutative ring, let $q \in R^\times$ be an invertible unit with balanced Hecke step $h = q - q^{-1}$, and define the division-free balanced $q$-integers $[m]_q \in R$ ($m \in \mathbb{Z}$) by $[0]_q = 0$, $[n]_q = \sum_{j = 0}^{n - 1} q^{n - 1 - 2j}$ for $n \ge 1$, and $[-n]_q = -[n]_q$, so that $h\,[m]_q = q^m - q^{-m}$ and $[m]_1 = m$ in $R$. Under four-state spin--isospin Schur--Weyl duality on $V_4 = \mathrm{span}\{n_\uparrow, n_\downarrow, p_\uparrow, p_\downarrow\}$ [@wigner1937; @gelfand-tsetlin1950; @okounkov-vershik1996; @vershik-okounkov2005], write $2 c_{\mathrm{JM}}(r, c; q) = -[2(c - r)]_q$ for twice the fermionic Jucys--Murphy cell eigenvalue at row $r \in \{1, 2, 3, 4\}$ and column $c \ge 1$ [@cherednik1991; @cherednik1992; @murphy1992; @ram1997].

1. (Master $d$-state Pauli sandwich and Coester-floor remainder.) *For every $R$-module $M$, state multiplicity $d \in \mathbb{N}$, and antisymmetrizer projections $p, p_+, p_- \in M$ satisfying $[d]_q \cdot p_+ = q^d \cdot p$ and $[d]_q \cdot p_- = q^{-d} \cdot p$, the doubled symmetric exchange element $p_{\mathrm{sym},2} = -(p_+ + p_-)$ satisfies $[d]_q \cdot p_{\mathrm{sym},2} = -(q^d + q^{-d}) \cdot p$ and $(2[d]_q) \cdot p_{\mathrm{sym},2} = -2(q^d + q^{-d}) \cdot p$. In $R$, the cleared numerator $q^d + q^{-d}$ and denominator $2[d]_q$ satisfy*
   $$
     (q^d + q^{-d}) - h\,[d]_q = 2\,q^{-d}
     \qquad\text{and}\qquad
     (q^d + q^{-d})\,[d + 1]_q - (q^{d + 1} + q^{-(d + 1)})\,[d]_q = 2.
   $$
   *Over any strict linearly ordered commutative ring $L$ with $q \in L^\times$ and $1 < q$, every multiplicity $d \ge 1$ (and in particular $d = 4$ and $d = 16$) satisfies $0 < h$, $h\,[d]_q < q^d + q^{-d}$, $2\,[d]_q < d\,(q^d + q^{-d})$, and $(q^{d + 1} + q^{-(d + 1)})\,[d]_q < (q^d + q^{-d})\,[d + 1]_q$.*

2. (Noncommutative all-pairs reflection decomposition and $[k^4]$ sign reversal at $A = 16$.) *In any associative $R$-algebra $A$ equipped with invertible Hecke generators $\sigma_i \in A^\times$ satisfying $\sigma_i^2 = 1 + h \cdot \sigma_i$ [@cherednik1992; @cherednik1995; @ram1997], define the multiplicative Jucys--Murphy units by $J_0 = 1$ and $J_{m + 1} = \sigma_m J_m \sigma_m$, and the braided reflections for $0 \le i < m$ inductively by $T_{(m, m + 1)}^+ = \sigma_m$, $T_{(i, m + 1)}^+ = \sigma_m T_{(i, m)}^+ \sigma_m$, and $T_{(i, m)}^- = (T_{(i, m)}^+)^{-1}$. Then for all $m \in \mathbb{N}$,*
   $$
     J_m - 1 = h \cdot \sum_{i = 0}^{m - 1} T_{(i, m)}^+,
     \qquad
     1 - J_m^{-1} = h \cdot \sum_{i = 0}^{m - 1} T_{(i, m)}^-,
     \qquad
     J_m - J_m^{-1} = h \cdot \sum_{i = 0}^{m - 1} \bigl(T_{(i, m)}^+ + T_{(i, m)}^-\bigr).
   $$
   *Summing $2 c_{\mathrm{JM}}(r, c; q)$ across the four rows $r \in \{1, 2, 3, 4\}$ of column $c \in \mathbb{Z}$ in $R$ yields $2\Delta E_\alpha(c; q) = -[2c - 5]_q\,[4]_q$ (with $\sum_{r = 1}^4 (q^{2(c - r)} - q^{-2(c - r)}) = h\,[2c - 5]_q\,[4]_q$), and summing across $k \in \mathbb{N}$ closed $\alpha$-columns on the rectangular diagram $[k, k, k, k] \vdash 4k$ [@saito1969] yields*
   $$
     2\,S_\alpha(k; q) = \sum_{c = 1}^{k} 2\Delta E_\alpha(c; q) = -[4]_q\,[k]_q\,[k - 4]_q.
   $$
   *In particular, $2\,S_\alpha(4; q) = 0$ identically for all $q \in R^\times$ ($A = 16$); and over any strict linearly ordered commutative ring $L$ with $1 < q$, one has $0 < 2\,S_\alpha(1; q) = 2\,S_\alpha(3; q) < 2\,S_\alpha(2; q)$ ($k \in \{1, 2, 3\}$) and $2\,S_\alpha(k; q) < 0$ for every $k \ge 5$.*

3. (General four-row nuclide trace and $q$-Wigner $\mathrm{SU}(4)$ supermultiplet cusp factorisation.) *For arbitrary four-row occupancies $(n_1, n_2, n_3, n_4) \in \mathbb{N}^4$, the total cell sum $2\,S_{\mathrm{JM}}(n_1, n_2, n_3, n_4; q) = \sum_{r = 1}^4 \sum_{c = 1}^{n_r} (-[2(c - r)]_q)$ evaluates in $R$ to*
   $$
     2\,S_{\mathrm{JM}}(n_1, n_2, n_3, n_4; q)
     = -\Bigl([n_1]_q\,[n_1 - 1]_q + [n_2]_q\,[n_2 - 3]_q + [n_3]_q\,[n_3 - 5]_q + [n_4]_q\,[n_4 - 7]_q\Bigr),
   $$
   *which specializes at $(k, k, k, k)$ to $-[4]_q\,[k]_q\,[k - 4]_q$. Extending this polynomial expression to $(k, \delta) \in \mathbb{Z}^2$ (and restricting directly to natural occupancies whenever $0 \le \delta \le k$), the paired $A = 4k$ isospin shift satisfies in $R$*
   $$
     2\bigl(S_{\mathrm{JM}}(k + \delta, k + \delta, k - \delta, k - \delta; q) - S_{\mathrm{JM}}(k, k, k, k; q)\bigr)
     = -[2]_q\,\bigl(q^{2k - 4} + q^{-(2k - 4)}\bigr)\,[\delta]_q\,[\delta + 2]_q.
   $$
   *At $q = 1 \in R^\times$, this shift reduces to $-4\,\delta(\delta + 2) = -T(T + 4)$ for $T = 2\delta$ [@wigner1937], and on $\mathbb{Z}$ with neutron excess $d = 4\delta$ satisfies $4\bigl(-4\lvert\delta\rvert(\lvert\delta\rvert + 2)\bigr) = -d^2 - 8\lvert d\rvert$. Over any strict linearly ordered commutative ring $L$ with $1 < q$, the shift is strictly negative for all $\delta \ge 1$, while $2 \le q^{2k_1 - 4} + q^{-(2k_1 - 4)} < q^{2k_2 - 4} + q^{-(2k_2 - 4)}$ for all $2 \le k_1 < k_2$.*

4. (Light-cluster simplicial Betti filtration on $(K_2, \partial\Delta^2, \partial\Delta^3)$.) *On the boundary complexes $X_2 = K_2$, $X_3 = \partial\Delta^2$, and $X_4 = \partial\Delta^3$ over $R$, the oriented simplicial boundary maps $\partial_1$ and $\partial_2$ satisfy $\partial_1 \circ \partial_2 = 0$ on $\partial\Delta^3$, with cycle kernels $\ker \partial_1(K_2) = \{0\}$, $\ker \partial_1(\partial\Delta^2) = R \cdot (1, -1, 1)$, $\ker \partial_1(K_4) \cong R^3$, and $\ker \partial_2(\partial\Delta^3) = R \cdot (1, -1, 1, -1)$. The edge-cycle-cavity rank tuple $(E, b_1(K_A), b_2(\partial\Delta^{A - 1}))$ takes values $(1, 0, 0)$ at $A = 2$, $(3, 1, 0)$ at $A = 3$, and $(6, 3, 1)$ at $A = 4$, and the graded functional $B_A = E\,\varepsilon_{\mathrm{edge}} + b_1\,\varepsilon_{\mathrm{loop}} + b_2\,\varepsilon_{\mathrm{cav}}$ inverts uniquely in $R$ via $(\varepsilon_{\mathrm{edge}}, \varepsilon_{\mathrm{loop}}, \varepsilon_{\mathrm{cav}}) = (B_2,\; B_3 - 3 B_2,\; B_4 - 3 B_3 + 3 B_2)$.*

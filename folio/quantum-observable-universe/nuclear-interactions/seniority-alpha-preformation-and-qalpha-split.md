Let $R$ be a commutative ring, let $B, B_{\mathrm{ref}} : \mathbb{Z} \times \mathbb{Z} \to R$ be nuclear binding tables indexed by proton and neutron counts $(Z, N)$, and write $\Delta B(Z, N) = B(Z, N) - B(Z - 2, N - 2)$ for the four-nucleon $\alpha$-line step and $Q_\alpha^{\mathrm{self}}(B; Z, N) = B(Z - 2, N - 2) + B(2, 2) - B(Z, N)$ for the self-consistent $\alpha$-decay release. In a single-$j$ nuclear subshell [@mayer1949; @mayer1955] of half-integer spin $j = m/2$ with magnetic degeneracy $m + 1 = 2\Omega$ ($\Omega$ time-reversed Kramers pair orbitals) and $v$ occupied Kramers pairs ($2v$ paired valence nucleons in seniority zero), define the cleared Mayer--Jensen pairing weight $W_{\mathrm{MJ}}(m, v) = (2v)(m + 3 - 2v)$ and the Racah coherent weight $W(v, \Omega) = v(\Omega - v + 1)$.

1. (Self-consistent versus externally anchored $Q_\alpha$ decomposition.) *For any external helium-4 value $B_\alpha^{\mathrm{ext}} \in R$, writing $Q_\alpha(B, B_\alpha^{\mathrm{ext}}; Z, N) = B(Z - 2, N - 2) + B_\alpha^{\mathrm{ext}} - B(Z, N)$, every $(Z, N)$ satisfies*
   $$
     Q_\alpha(B, B_\alpha^{\mathrm{ext}}; Z, N) - Q_\alpha^{\mathrm{self}}(B; Z, N)
     = B_\alpha^{\mathrm{ext}} - B(2, 2),
   $$
   *and the self-consistent residual against $B_{\mathrm{ref}}$ decomposes as*
   $$
     Q_\alpha^{\mathrm{self}}(B; Z, N) - Q_\alpha^{\mathrm{self}}(B_{\mathrm{ref}}; Z, N)
     = \bigl(B(2, 2) - B_{\mathrm{ref}}(2, 2)\bigr) - \bigl(\Delta B(Z, N) - \Delta B_{\mathrm{ref}}(Z, N)\bigr).
   $$
   *When $R$ carries a strict linear order, $\Delta B(Z, N) = 4 b_2$ and $B(2, 2) < 4 b_2$ imply $Q_\alpha^{\mathrm{self}}(B; Z, N) < 0$.*

2. (Mayer--Jensen $(2j, v)$ pairing identity and Kramers-square ceiling.) *Whenever $m + 1 = 2\Omega$ in $R$,*
   $$
     W_{\mathrm{MJ}}(m, v) = 4\,W(v, \Omega), \qquad
     W_{\mathrm{MJ}}(m, \Omega + 1 - v) = W_{\mathrm{MJ}}(m, v), \qquad
     2\,W_{\mathrm{MJ}}(m, 1) - W_{\mathrm{MJ}}(m, 2) = 8,
   $$
   *and for all $v, \Omega \in R$,*
   $$
     \Omega^2 - W(v, \Omega) = (\Omega - v)\Omega + v(v - 1).
   $$

3. (Single-pair reduction and ordered-field admissibility.) *Over any field $K$ with $2 \neq 0$ and $m + 1 \neq 0$, the degeneracy-squared preformation factor*
   $$
     S_{\mathrm{MJ}}(m, v) = \frac{W_{\mathrm{MJ}}(m, v)}{2(m + 1)^2}
   $$
   *satisfies $S_{\mathrm{MJ}}(m, 1) = \frac{1}{m + 1}$, and when $m + 1 = 2\Omega$ with $\Omega \neq 0$ it equals $\frac{W(v, \Omega)}{2\Omega^2}$. Over any strict linearly ordered field $F$, $1 \le v \le \Omega$ implies $0 < S_{\mathrm{MJ}}(m, v) \le \tfrac{1}{2} \le 1$; moreover, for Gamow half-lives [@gamow1928] satisfying $0 \le T_{\mathrm{WKB}}$ and $T_{\mathrm{ref}} < T_{\mathrm{WKB}}$, every admissible $0 < S_\alpha \le 1$ satisfies $T_{\mathrm{ref}} < T_{\mathrm{WKB}} \le T_{\mathrm{WKB}} / S_\alpha$.*

4. (Trans-lead rational intruder table.) *Over $\mathbb{Q}$, evaluating $m \in \{1, 9, 11\}$ across the $(Z > 82, N \ge 126)$ subshells $3p_{1/2}$ ($m = 1, \Omega = 1$), $1h_{9/2}$ and $2g_{9/2}$ ($m = 9, \Omega = 5$), and $1i_{11/2}$ ($m = 11, \Omega = 6$), together with the discrete mid-shell normalization $S_{\mathrm{mid}}(\Omega, v) = W(v, \Omega) / \bigl(\lfloor(\Omega + 1)/2\rfloor \lceil(\Omega + 1)/2\rceil\bigr)$, gives*
   $$
     S_{\mathrm{MJ}}(9, 1)\,S_{\mathrm{MJ}}(1, 1) = \frac{1}{20}, \qquad
     S_{\mathrm{mid}}(5, 1)\,S_{\mathrm{mid}}(5, 1) = \frac{25}{81}, \qquad
     S_{\mathrm{mid}}(5, 1)\,S_{\mathrm{mid}}(5, 2) = \frac{40}{81},
   $$
   *and in $(1h_{9/2}, 1i_{11/2})$ gives $S_{\mathrm{mid}}(5, 1)\,S_{\mathrm{mid}}(6, 1) = \tfrac{5}{18}$ and $S_{\mathrm{mid}}(5, 1)\,S_{\mathrm{mid}}(6, 2) = \tfrac{25}{54}$.*

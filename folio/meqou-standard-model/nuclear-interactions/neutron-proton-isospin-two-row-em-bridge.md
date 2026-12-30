Let $R$ be a commutative ring, let $q \in R^\times$ be an invertible deformation unit with step $h := q - q^{-1} \in R$ in a :refterm[quantum observable universe]{#meqou-foundations:quantum-observable-universe} ([Quantum Observable Universe](#meqou-foundations:def:quantum-observable-universe)), and let $H_3^{\mathrm{NF}}(R, h) \cong R^6$ denote the three-strand :refterm[Hecke normal form]{#meqou-foundations:hecke-normal-form} algebra ([Hecke normal form in $H_n(q)$](#meqou-foundations:def:hecke-normal-form)) on the Coxeter basis $\{1, \sigma_0, \sigma_1, \sigma_0\sigma_1, \sigma_1\sigma_0, \sigma_0\sigma_1\sigma_0\}$ equipped with the :refterm[typed crossing operator]{#typed-crossing-operator} ([Typed crossing operator](#def:typed-crossing-operator)):

1. *Classical $q = 1$ isospin restoration and single-wrap $(2,1)$ annihilation.* Whenever $2 \cdot \mathrm{inv}_2 = 1$ in $R$, let $a := -h\,\mathrm{inv}_2$ denote the mixed-flavour shift in $\tfrac{1}{2}(\sigma_i + \sigma_i^{-1}) = \sigma_i + a\cdot 1$. At $h = 0$ ($a = 0$), every typed-crossing nucleon difference vanishes identically in $H_3^{\mathrm{NF}}(R, 0)$ across the single-wrap element $\Delta_S(h) = \tfrac{1}{2}h^2\cdot 1 - \tfrac{1}{2}h(\sigma_0 + \sigma_1)$, the nine-crossing words $\beta_9^{(n)}(h, a) - \beta_9^{(p)}(h, a)$, and both eleven-crossing interleaved and grouped words $\beta_{11}^{(n)}(h, a) - \beta_{11}^{(p)}(h, a)$, while each difference factors universally as $h$ times an explicit polynomial vector in $R[h]$. Furthermore, the rank-$2$ standard $H_3(q)$ character
$$
\chi_{(2,1)}(h; v) := 2 v_0 + h(v_1 + v_2) - v_3 - v_4 - h v_5
$$
vanishes identically on the single-wrap difference $\Delta_S(h)$ for every $h \in R$: $\chi_{(2,1)}(h; \Delta_S(h)) = 0$.
2. *Cleared two-row Markov and Geer--Patureau-Mirand--Turaev $(1^3)$ modified-trace decomposition.* On $H_3^{\mathrm{NF}}(R, h)$, the linear form $\chi_{(2,1)}(h; -)$ is a cyclic trace ($\chi_{(2,1)}(h; u \star v) = \chi_{(2,1)}(h; v \star u)$ for all $u, v \in R^6$). Let $\chi_{(3)}(q; v) := v_0 + q(v_1 + v_2) + q^2(v_3 + v_4) + q^3 v_5$, let $\tilde{\chi}_{(1^3)}(q; v) := q^3 \chi_{(3)}(-q^{-1}; v) = q^3 v_0 - q^2(v_1 + v_2) + q(v_3 + v_4) - v_5$, and let $\mathrm{tr}_M(z, h; v) := v_0 + z(v_1 + v_2 + h v_5) + z^2(v_3 + v_4)$. Whenever $(q^2 + 1) z = q^3$ (where the $q$-antisymmetrizer $(1^3)$ has vanishing quantum dimension on $N = 2$ strands) \cite{wenzl1988,aiston-morton-1997}, the cleared Markov trace projects purely onto $(3) \oplus (2,1)$:
$$
(q^2 + 1)^2\,\mathrm{tr}_M(z, h; v) = (q^4 + 1)\,\chi_{(3)}(q; v) + q^2\,\chi_{(2,1)}(h; v).
$$
Adjoining the Geer--Patureau-Mirand--Turaev modified-dimension term of sign $\varepsilon \in R$ on the negligible $(1^3)$ ideal \cite{geer-patureau-mirand-turaev-2009} yields the three-block cleared Wedderburn identity
$$
\begin{aligned}
&(q^2 + 1)^2(q^4 + q^2 + 1)\,\mathrm{tr}_M(z, h; v) + \varepsilon\,(q^2 + 1)\,q^3\,\chi_{(3)}(-q^{-1}; v) \\
&\qquad = (q^4 + 1)(q^4 + q^2 + 1)\,\chi_{(3)}(q; v) + q^2(q^4 + q^2 + 1)\,\chi_{(2,1)}(h; v) + \varepsilon\,(q^2 + 1)\,\tilde{\chi}_{(1^3)}(q; v).
\end{aligned}
$$
3. *Factored eleven-crossing character differences, Schur--Weyl $V^3$ identity, and linear $3/4$ bound.* Whenever $2 \cdot \mathrm{inv}_2 = 1$ in $R$, the eleven-crossing interleaved $(2,1)$, $(3)$, and $(1^3)$ character differences factor over $R$ as
$$
\begin{aligned}
4\bigl(\chi_{(2,1)}(h; \beta_{11}^{(n)}) - \chi_{(2,1)}(h; \beta_{11}^{(p)})\bigr) &= h(h^2 + 2)(2 h^6 + 7 h^4 + 3 h^2 - 1), \\
4 q\bigl(\chi_{(3)}(q; \beta_{11}^{(n)}) - \chi_{(3)}(q; \beta_{11}^{(p)})\bigr) = 4 q^5\bigl(\chi_{(3)}(-q^{-1}; \beta_{11}^{(n)}) - \chi_{(3)}(-q^{-1}; \beta_{11}^{(p)})\bigr) &= -(q^2 - 1)(q^2 + 1)^2.
\end{aligned}
$$
On the palindromic Borromean square $V^3 = (\sigma_0\sigma_1^{-1})^3 \in H_3^{\mathrm{NF}}(R, h)$, the Schur--Weyl weight-sector trace $\chi_{(3)}(q; V^3) + \chi_{(2,1)}(h; V^3)$ on the three-dimensional $(uud)$ and $(udd)$ weight spaces of $(R^2)^{\otimes 3}$ satisfies
$$
q^6\bigl(\chi_{(3)}(q; V^3) + \chi_{(2,1)}(h; V^3)\bigr) = -P(q), \qquad P(q) := q^{12} - 3 q^{10} + 3 q^8 - 5 q^6 + 3 q^4 - 3 q^2 + 1.
$$
Over any ordered commutative ring $S$ and any $q \in S$ with $q \ge 1$, the cleared tower-scaled linear $T^3$-split numerator satisfies $4\bigl(-(q + 1)P(q)\bigr) \le 3\,q^3(2q - 1)(q^2 + 1)^3$, whereas for any commutative ring $K$ and any multiplicative homomorphism $L \colon R^\times \to K$ ($L(x y) = L(x) + L(y)$) every invertible two-row spectator factor $w_{\mathrm{tr}} \in R^\times$ cancels identically from $L(q w_{\mathrm{tr}}) - L(q^{-1} w_{\mathrm{tr}}) = 2 L(q)$.
4. *Intra-nucleon constituent charge splits, pion-Compton $\hbar c$ cancellation, and close-packed $D_3$ ratio.* Whenever $3 \cdot \mathrm{inv}_3 = 1$ in $R$, setting $q_u := 2\,\mathrm{inv}_3$ and $q_d := -\mathrm{inv}_3$ (the quark charges entering the electromagnetic self-energy \cite{cottingham1963,borsanyi-et-al-2015}) yields total charges $Q_{\mathrm{tot}}(u,u,d) = 1$ and $Q_{\mathrm{tot}}(u,d,d) = 0$, pairwise products $Q_{\mathrm{pair}}(q_1, q_2, q_3) := q_1 q_2 + q_1 q_3 + q_2 q_3$, and squared-charge sums $Q_{\mathrm{self}}(q_1, q_2, q_3) := q_1^2 + q_2^2 + q_3^2$ satisfying
$$
Q_{\mathrm{tot}}(n)^2 - Q_{\mathrm{tot}}(p)^2 = -1, \qquad 3\bigl(Q_{\mathrm{pair}}(n) - Q_{\mathrm{pair}}(p)\bigr) = -1, \qquad 3\bigl(Q_{\mathrm{self}}(n) - Q_{\mathrm{self}}(p)\bigr) = -1.
$$
For any $f, \alpha, \Delta Q \in R$ and units $c_{\mathrm{len}}, \hbar c, m_\pi \in R^\times$, setting $r := c_{\mathrm{len}}\,\hbar c\,m_\pi^{-1} \in R^\times$ cancels $\hbar c$ identically via $f\,\alpha\,\Delta Q\,\hbar c\,r^{-1} = f\,\alpha\,\Delta Q\,m_\pi\,c_{\mathrm{len}}^{-1}$; and whenever $\sqrt{2}^2 = 2$ and $32\,\pi_{\mathrm{val}}\sqrt{2}\,c_{\mathrm{FCC}}^3 = 81$ in $R$, squaring yields the cleared sixth-power ratio $2048\,\pi_{\mathrm{val}}^2 c_{\mathrm{FCC}}^6 = 6561$.

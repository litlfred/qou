Let $R$ be a strictly ordered :refterm[commutative ring]{#commutative-ring}. For any elements $r_V, N_g \in R$ (or in $\mathbb{Z}$), define the cleared one-loop and two-loop Caswell--Jones beta coefficients $\mathrm{threeB0}(r_V, N_g) := 11 r_V - 4 N_g$ and $\mathrm{threeRvB1}(r_V, N_g) := 34 r_V^3 - 26 r_V^2 N_g + 6 N_g$ for $\mathrm{SU}(r_V)$ gauge dynamics with $n_f = 2 N_g$ fundamental Dirac :refterm[fermions]{#fermion} \cite{gross-wilczek1973,politzer1973,caswell1974,jones1974,yang-mills1954}. Extending [the non-Abelian Koszul and generic-strand pullback](#thm:nonabelian-koszul-and-generic-strand-pullback), all three algebraic families hold unconditionally:

1. *Caswell--Jones Casimir decomposition, asymptotic-freedom equivalence, strict monotonicity, and integer ceilings for $r_V \in \{2, 3, 5, 7\}$.*
   - For all $r_V, N_g \in R$, $34 r_V^3 - \bigl(20 r_V^2 + 6(r_V^2 - 1)\bigr) N_g = \mathrm{threeRvB1}(r_V, N_g)$.
   - For all $r_V, N_g \in R$,

     $$
     0 < \mathrm{threeB0}(r_V, N_g) \iff 4 N_g < 11 r_V
     \qquad\text{and}\qquad
     \mathrm{threeB0}(r_V, N_g) \le 0 \iff 11 r_V \le 4 N_g.
     $$

   - For all $r_1, r_2, N_{g,1}, N_{g,2} \in R$ with $r_1 < r_2$ and $N_{g,1} < N_{g,2}$, $\mathrm{threeB0}(r_1, N_{g,1}) < \mathrm{threeB0}(r_2, N_{g,1})$ and $\mathrm{threeB0}(r_1, N_{g,2}) < \mathrm{threeB0}(r_1, N_{g,1})$.
   - Over $\mathbb{Z}$, $\mathrm{threeB0}(2, 5) > 0 > \mathrm{threeB0}(2, 6)$, $\mathrm{threeB0}(3, 8) > 0 > \mathrm{threeB0}(3, 9)$, $\mathrm{threeB0}(5, 13) > 0 > \mathrm{threeB0}(5, 14)$, and $\mathrm{threeB0}(7, 19) > 0 > \mathrm{threeB0}(7, 20)$.

2. *Two-loop Banks--Zaks sign-flip threshold, IR fixed-point positivity, integer phase boundaries, and :refterm[Standard Model]{#standard-model} / $\mathrm{SU}(7)_{\mathrm{dark}}$ coefficients.*
   - For all $r_V, N_g \in R$,

     $$
     \mathrm{threeRvB1}(r_V, N_g) < 0 \iff 34 r_V^3 < (26 r_V^2 - 6) N_g.
     $$

   - For all $b_0, b_1, \pi_R, \alpha_* \in R$ with $0 < b_0$, $b_1 < 0$, $0 < \pi_R$, and $(-b_1)\alpha_* = 4 \pi_R b_0$, one has $0 < \alpha_*$.
   - Over $\mathbb{Z}$, $\mathrm{threeRvB1}(2, 2) > 0 > \mathrm{threeRvB1}(2, 3)$, $\mathrm{threeRvB1}(3, 4) > 0 > \mathrm{threeRvB1}(3, 5)$, $\mathrm{threeRvB1}(5, 6) > 0 > \mathrm{threeRvB1}(5, 7)$, and $\mathrm{threeRvB1}(7, 9) > 0 > \mathrm{threeRvB1}(7, 10)$.
   - Over $\mathbb{Z}$, $\mathrm{threeB0}(3, 3) = 21$, $\mathrm{threeRvB1}(3, 3) = 9 \cdot 26$, $\mathrm{threeB0}(7, 0) = 77$, and $\mathrm{threeRvB1}(7, 0) = 7 \cdot 1666$.

3. *One-loop log-hierarchy cross-ratio, $\mathrm{SU}(7)_{\mathrm{dark}}$ versus QCD lock, and confining-window $b_0$ obstruction.*
   - For all $b_{0,1}, b_{0,2}, \alpha_{\mathrm{UV}}, \pi_R, L_1, L_2 \in R$ with $0 < b_{0,1} < b_{0,2}$, $0 < \alpha_{\mathrm{UV}}$, $0 < \pi_R$, $b_{0,1}\alpha_{\mathrm{UV}} L_1 = 2 \pi_R$, and $b_{0,2}\alpha_{\mathrm{UV}} L_2 = 2 \pi_R$,

     $$
     b_{0,1} L_1 = b_{0,2} L_2 \qquad\text{and}\qquad L_2 < L_1.
     $$

   - For all $L_{\mathrm{dark}}, L_{\mathrm{QCD}}, \alpha_{\mathrm{dark}}^{-1}, \alpha_{\mathrm{QCD}}^{-1}, \pi_R \in R$ with $77 L_{\mathrm{dark}} = 21 L_{\mathrm{QCD}}$, $77 L_{\mathrm{QCD}} = 6 \pi_R \alpha_{\mathrm{dark}}^{-1}$, $21 L_{\mathrm{QCD}} = 6 \pi_R \alpha_{\mathrm{QCD}}^{-1}$, and $0 < \pi_R$,

     $$
     11 L_{\mathrm{dark}} = 3 L_{\mathrm{QCD}} \qquad\text{and}\qquad 3 \alpha_{\mathrm{dark}}^{-1} = 11 \alpha_{\mathrm{QCD}}^{-1}.
     $$

   - For every integer $N_g \le 9$, $41 \le \mathrm{threeB0}(7, N_g)$ and $\mathrm{threeB0}(3, 3) < \mathrm{threeB0}(7, N_g)$.

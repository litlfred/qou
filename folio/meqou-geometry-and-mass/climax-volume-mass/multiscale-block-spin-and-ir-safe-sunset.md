Let $R$ be a strictly ordered :refterm[commutative ring]{#commutative-ring} and let $A$ be an associative :refterm[ring]{#ring}. Write $\mathrm{listSum}(gs)$ for the recursive sum of a finite list $gs$ of elements of $R$ ($\mathrm{listSum}([]) := 0$, $\mathrm{listSum}(x :: xs) := x + \mathrm{listSum}(xs)$). Then the following four families of elementary ordered-ring inequalities and noncommutative block-inversion identities hold \cite{glimm1981,wilson1971,schur1911,amelunxen-lotz-mccoy-tropp2014}:

1. *Quadratic square-difference, cleared cubic AM--GM, and monomial product inequalities.*
   - For all $w, v_p, v_r \in R$ with $0 \le w$,

     $$
     2 v_p v_r + (v_p - v_r)^2 = v_p^2 + v_r^2 \qquad\text{and}\qquad 2\bigl(w(v_p v_r)\bigr) \le w(v_p^2 + v_r^2);
     $$

     if moreover $0 < w$ and $v_p \ne v_r$, then $2\bigl(w(v_p v_r)\bigr) < w(v_p^2 + v_r^2)$.
   - For all $a, b, c \in R$ with $0 \le a$, $0 \le b$, and $0 \le c$,

     $$
     2(a^3 + b^3 + c^3 - 3abc) = (a + b + c)\bigl((a - b)^2 + (b - c)^2 + (c - a)^2\bigr)
     $$

     and $3(abc) \le a^3 + b^3 + c^3$.
   - For all $a, b, c, M \in R$ with $0 < M < a$, $b \le M$, and $0 \le c \le M$,

     $$
     a b c \le a M^2 < a^3 \qquad\text{and}\qquad a b c < a^3.
     $$

2. *Monomial power dominance and reciprocal-product threshold lift.*
   - For all $d_{\mathrm{inv}}, B_1, G_{\mathrm{link}} \in R$ with $0 < d_{\mathrm{inv}}$ and $0 \le B_1 < d_{\mathrm{inv}} G_{\mathrm{link}}$,

     $$
     d_{\mathrm{inv}}^4 B_1^2 < d_{\mathrm{inv}}^6 G_{\mathrm{link}}^2.
     $$

   - For all $c_1, C_{\mathrm{naive}}, C_{\mathrm{sun}}, t_{\mathrm{naive}}, t_{\mathrm{sun}}, L \in R$ with $0 < C_{\mathrm{sun}}$, $0 < t_{\mathrm{naive}}$, $1 < L$, $C_{\mathrm{naive}} t_{\mathrm{naive}} = c_1$, $C_{\mathrm{sun}} t_{\mathrm{sun}} = c_1$, and $L C_{\mathrm{sun}} \le C_{\mathrm{naive}}$,

     $$
     t_{\mathrm{naive}} < t_{\mathrm{sun}} \qquad\text{and}\qquad L\, t_{\mathrm{naive}} \le t_{\mathrm{sun}}.
     $$

3. *Nonnegative list sums, additive-split monotonicity, and weighted trace-difference identity.*
   - For every finite list $gs$ in $R$ whose entries satisfy $0 \le g$, one has $0 \le \mathrm{listSum}(gs)$.
   - For all $t, g_j, G_{\mathrm{rem}}, G_{\mathrm{tot}}, \sigma_0, \sigma_j, \Delta_0, \Delta_j \in R$ with $0 \le t$, $0 \le G_{\mathrm{rem}}$, $g_j + G_{\mathrm{rem}} = G_{\mathrm{tot}}$, $0 < \sigma_0$, $\sigma_j \le \sigma_0$, and $0 < \Delta_0 < \Delta_j$,

     $$
     5 t g_j \le 5 t G_{\mathrm{tot}} \qquad\text{and}\qquad \sigma_j \Delta_0 < \sigma_0 \Delta_j.
     $$

   - For all $N_{\mathrm{IR}}, N_{\mathrm{UV}}, V, E_{\max}, E_{\mathrm{UV}} \in R$ with $N_{\mathrm{IR}} + N_{\mathrm{UV}} = V$, $0 < N_{\mathrm{UV}}$, and $E_{\mathrm{UV}} < E_{\max}$,

     $$
     4 N_{\mathrm{IR}} E_{\max} + 4 N_{\mathrm{UV}} E_{\mathrm{UV}} < 4 V E_{\max}
     $$

     and $4 V E_{\max} - (4 N_{\mathrm{IR}} E_{\max} + 4 N_{\mathrm{UV}} E_{\mathrm{UV}}) = 4 N_{\mathrm{UV}}(E_{\max} - E_{\mathrm{UV}})$.

4. *Noncommutative $2 \times 2$ Schur-complement block inversion, quadratic perturbation, and linear-remainder contraction inequalities.*
   - Let $D_{II}, D_{IU}, D_{UI}, D_{UU}, U_{\mathrm{inv}}, S_{\mathrm{inv}} \in A$ satisfy $D_{UU} U_{\mathrm{inv}} = 1 = U_{\mathrm{inv}} D_{UU}$ and $(D_{II} - D_{IU} U_{\mathrm{inv}} D_{UI}) S_{\mathrm{inv}} = 1 = S_{\mathrm{inv}}(D_{II} - D_{IU} U_{\mathrm{inv}} D_{UI})$. Setting $\mathrm{inv}_{II} := S_{\mathrm{inv}}$, $\mathrm{inv}_{IU} := -(S_{\mathrm{inv}} D_{IU} U_{\mathrm{inv}})$, $\mathrm{inv}_{UI} := -(U_{\mathrm{inv}} D_{UI} S_{\mathrm{inv}})$, and $\mathrm{inv}_{UU} := U_{\mathrm{inv}} + U_{\mathrm{inv}} D_{UI} S_{\mathrm{inv}} D_{IU} U_{\mathrm{inv}}$, all eight right- and left-inverse block identities hold in $A$:

     $$
     D_{II}\mathrm{inv}_{II} + D_{IU}\mathrm{inv}_{UI} = 1, \quad
     D_{II}\mathrm{inv}_{IU} + D_{IU}\mathrm{inv}_{UU} = 0, \quad
     D_{UI}\mathrm{inv}_{II} + D_{UU}\mathrm{inv}_{UI} = 0, \quad
     D_{UI}\mathrm{inv}_{IU} + D_{UU}\mathrm{inv}_{UU} = 1,
     $$

     and

     $$
     \mathrm{inv}_{II} D_{II} + \mathrm{inv}_{IU} D_{UI} = 1, \quad
     \mathrm{inv}_{II} D_{IU} + \mathrm{inv}_{IU} D_{UU} = 0, \quad
     \mathrm{inv}_{UI} D_{II} + \mathrm{inv}_{UU} D_{UI} = 0, \quad
     \mathrm{inv}_{UI} D_{IU} + \mathrm{inv}_{UU} D_{UU} = 1.
     $$

   - For all $u_{\mathrm{gap}}, y_{II}, y_{IU} \in R$ with $0 < y_{IU} < 1$ and $y_{IU}^2 < u_{\mathrm{gap}}(1 - y_{II})$, one has $0 < u_{\mathrm{gap}}(1 - y_{II}) - y_{IU}^2$ and $y_{IU}^2 < y_{IU}$.
   - For all $X_0, X_\nu, P, B, \alpha, c_1, C_{\mathrm{eff}}, R_2, V_{\mathrm{var}}, t_{\mathrm{target}}, t_{\mathrm{old}}, t_{\mathrm{plat}} \in R$ satisfying $0 < \alpha$, $0 < t_{\mathrm{target}}$, $0 \le V_{\mathrm{var}}$, $X_\nu = X_0 - c_1 t_{\mathrm{target}} + R_2$, $R_2 \le C_{\mathrm{eff}} t_{\mathrm{target}}^2$, $P = X_\nu - V_{\mathrm{var}}$, $C_{\mathrm{eff}} t_{\mathrm{target}} < c_1$, and $0 < t_{\mathrm{old}} < t_{\mathrm{plat}} < t_{\mathrm{target}}$, one has

     $$
     X_\nu < X_0, \qquad P < X_0, \qquad B + \alpha P < B + \alpha X_0,
     $$

     together with $0 < t_{\mathrm{plat}}$, $0 < t_{\mathrm{plat}} - t_{\mathrm{old}}$, and $0 < t_{\mathrm{target}} - t_{\mathrm{plat}}$, extending the contraction mechanism of [the small-$t$ window theorem](#thm:adstar-generic-homology-rhombus-and-small-t-window).

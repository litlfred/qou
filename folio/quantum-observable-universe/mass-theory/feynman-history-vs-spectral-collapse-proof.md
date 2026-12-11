**Part 1 ($H_2(R, q)$ folded-history collapse).**
Induction on $L \in \mathbb{N}$ establishes simultaneously that $f_L q + g_L = q^L$ and $f_L(-q^{-1}) + g_L = (-q^{-1})^L$. For $L = 0$, $(f_0, g_0) = (0, 1)$ gives $1 = q^0 = (-q^{-1})^0$. Assuming both equalities at $L$, the recursion $(f_{L+1}, g_{L+1}) = ((q - q^{-1}) f_L + g_L, f_L)$ and $q q^{-1} = 1$ give

$$
  f_{L+1} q + g_{L+1}
  = (f_L q + g_L) q + (1 - q q^{-1}) f_L
  = q^{L+1},
$$

and likewise $f_{L+1}(-q^{-1}) + g_{L+1} = (f_L(-q^{-1}) + g_L)(-q^{-1}) + (1 - q q^{-1}) f_L = (-q^{-1})^{L+1}$. Taking the linear combination $(q^2 + 1 + q^{-2})(f_L q + g_L) + (f_L(-q^{-1}) + g_L)$ and reducing modulo $q q^{-1} = 1$ yields $f_L q^2 (q + q^{-1}) + g_L (q + q^{-1})^2 = (q^2 + 1 + q^{-2}) q^L + (-q^{-1})^L$.

**Part 2 ($H_3(R, q)$ all-word folded-history collapse to two-row sector traces).**
On the $6$-basis module $R^6$ spanned by $\{T_e, T_{s_1}, T_{s_2}, T_{s_1 s_2}, T_{s_2 s_1}, T_{w_0}\}$, left multiplication by $\sigma_1$ acts on the three disjoint transposition pairs $(T_e, T_{s_1})$, $(T_{s_2}, T_{s_1 s_2})$, $(T_{s_2 s_1}, T_{w_0})$ by advancing ascents with $0$ folds and sending descents $T_w \mapsto T_{s_1 w} + h_A T_w$; left multiplication by $\sigma_2$ acts identically on $(T_e, T_{s_2})$, $(T_{s_1}, T_{s_2 s_1})$, $(T_{s_1 s_2}, T_{w_0})$, and $\sigma_i^{-1} = \sigma_i - h_A$ acts by subtraction. Direct multiplication using $q q^{-1} = 1$ verifies that $\rho_{(2,1)}(\sigma_i)\,\rho_{(2,1)}(\sigma_i^{-1}) = I_2$ and $\rho_{(2,1)}(\sigma_1)\rho_{(2,1)}(\sigma_2)\rho_{(2,1)}(\sigma_1) = \rho_{(2,1)}(\sigma_2)\rho_{(2,1)}(\sigma_1)\rho_{(2,1)}(\sigma_2) = \begin{psmallmatrix} 0 & -1 \\ -1 & 0 \end{psmallmatrix}$. Extending $\rho_{(3)}$ and $\rho_{(2,1)}$ $R$-linearly across the $6$ Coxeter basis elements, each single-letter folded-walk step commutes with both linear maps modulo $q q^{-1} - 1 = 0$, so induction on the word $W \in \{\sigma_1^{\pm 1}, \sigma_2^{\pm 1}\}^*$ identifies the images of the permutation-basis folded-history sum $\rho_{\mathrm{perm}}(W)$ with the direct word products $\rho_{(3)}(W)$ and $\rho_{(2,1)}(W)$. On every $x = (c_e, c_1, c_2, c_{12}, c_{21}, c_{121}) \in R^6$, expanding $(q^2 + q^{-2})\,\rho_{(3)}(x) + \mathrm{tr}_{S_{(2,1)}}(\rho_{(2,1)}(x)) + 0 \cdot \rho_{(1,1,1)}(x)$ matches

$$
  \mathrm{tr}_{M,\mathrm{cl}}(x)
  = (q + q^{-1})^2 c_e + q^2 (q + q^{-1})(c_1 + c_2) + q^4 (c_{12} + c_{21}) + \bigl(h_A q^4 + q^2 (q + q^{-1})\bigr) c_{121}
$$

identically once $q q^{-1} = 1$ is substituted. Evaluating the right-hand side on $W = \sigma_1 \sigma_2$, $(\sigma_1 \sigma_2)^3$, and $4_1 = (\sigma_1 \sigma_2^{-1})^2$ gives $(q^2 + q^{-2}) q^2 - 1 = q^4$, $(q^2 + q^{-2}) q^6 + 2 = q^8 + q^4 + 2$, and $(q^2 + q^{-2}) \cdot 1 + (q^4 - 2q^2 + 1 - 2q^{-2} + q^{-4}) = q^4 - q^2 + 1 - q^{-2} + q^{-4}$.

**Part 3 (Gelfand--Tsetlin diagonalisation vs non-commutative $B_3$ obstruction).**
Computing $J_2 = \rho_{(2,1)}(\sigma_1)^2$ and $J_3 = \rho_{(2,1)}(\sigma_2) J_2 \rho_{(2,1)}(\sigma_2)$ modulo $q q^{-1} = 1$ yields the upper-triangular matrices

$$
  J_2 = \begin{pmatrix} q^2 & q - q^{-1} \\ 0 & q^{-2} \end{pmatrix},
  \qquad
  J_3 = \begin{pmatrix} q^{-2} & -(q - q^{-1}) \\ 0 & q^2 \end{pmatrix},
$$

whose product in either order equals $I_2 = \rho_{(2,1)}\bigl((\sigma_1 \sigma_2)^3\bigr)$. Applying $J_2$ and $J_3$ to $v_{T_1} = (1, 0)$ and $v_{T_2} = (-1, q + q^{-1})$ uses $(q - q^{-1})(q + q^{-1}) = q^2 - q^{-2}$ to produce exact scalar multiples $(q^2, q^{-2})$ and $(q^{-2}, q^2)$, while $[2]_q\,\rho_{(2,1)}(\sigma_2)$ acts by $[2]_q\,\rho_{(2,1)}(\sigma_2)\,v_{T_1} = -q^{-2} v_{T_1} + v_{T_2}$ and $[2]_q\,\rho_{(2,1)}(\sigma_2)\,v_{T_2} = (q^2 + 1 + q^{-2})\,v_{T_1} + q^2 v_{T_2}$.

For the non-commutative obstruction, direct subtraction gives

$$
  C
  = \rho_{(2,1)}(\sigma_1)\rho_{(2,1)}(\sigma_2) - \rho_{(2,1)}(\sigma_2)\rho_{(2,1)}(\sigma_1)
  = \begin{pmatrix} 0 & q \\ -q^{-1} & -1 \end{pmatrix}
    - \begin{pmatrix} -1 & -q^{-1} \\ q & 0 \end{pmatrix}
  = \begin{pmatrix} 1 & q + q^{-1} \\ -(q + q^{-1}) & -1 \end{pmatrix},
$$

with $\det C = -1 + (q + q^{-1})^2 = q^2 + 1 + q^{-2}$ modulo $q q^{-1} = 1$. If $\rho_{(2,1)}(\sigma_1)\,u = a u$ and $\rho_{(2,1)}(\sigma_2)\,u = b u$, then $C u = (a b - b a)\,u = (0, 0)$, so $u_1 + (q + q^{-1}) u_2 = 0$ and $-(q + q^{-1}) u_1 - u_2 = 0$; eliminating $u_2$ and $u_1$ in turn yields $(q^2 + 1 + q^{-2})\,u = (0, 0)$. If two such common eigenvectors $u^{(1)}, u^{(2)}$ spanned $R \times R$, writing $(1, 0) = c_1 u^{(1)} + c_2 u^{(2)}$ and applying $C$ would give $(1, -(q + q^{-1})) = C(1, 0) = (0, 0)$, forcing $1 = 0$ in $R$, impossible when $R$ is nontrivial. Finally, $\rho_{(2,1)}(\sigma_1 \sigma_2^{-1}) = \begin{psmallmatrix} 1 - q^2 & q^{-1} \\ -q^{-1} & -q^{-2} \end{psmallmatrix}$, whose square applied to $v_{T_1} = (1, 0)$ has second coordinate $(-q^{-1})(1 - q^2 - q^{-2}) = q - q^{-1} + q^{-3}$. $\square$

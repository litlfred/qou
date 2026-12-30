*Item 1.* On the six-element Coxeter--Hecke basis $[1, \sigma_0, \sigma_1, \sigma_1\sigma_0, \sigma_0\sigma_1, \sigma_0\sigma_1\sigma_0]$ of $H_3^{\mathrm{NF}}(R, h)$, the quadratic relation $\sigma_i^2 = h\sigma_i + 1$ and the braid relation $\sigma_0\sigma_1\sigma_0 = \sigma_1\sigma_0\sigma_1$ expand $V = \sigma_0(\sigma_1 - h\cdot 1) = -h\sigma_0 + \sigma_0\sigma_1$, its square
$$
V^2 = h^2\cdot 1 + h^3\sigma_0 - h\sigma_1 + \sigma_1\sigma_0 - h^2\sigma_0\sigma_1,
$$
and its cube
$$
V^3 = (1 - h^4)\cdot 1 - (h^5 + h^3)\sigma_0 + h^3\sigma_1 - h^2\sigma_1\sigma_0 + (h^4 + h^2)\sigma_0\sigma_1,
$$
subtracting $1$ from which yields the six-word normal-form identity for $V^3 - 1$. Next, $J_2 = \sigma_0^2 = 1 + h\sigma_0$ has coordinates $(1, h, 0, 0, 0, 0)$ and $J_3 = \sigma_1(1 + h\sigma_0)\sigma_1 = \sigma_1^2 + h\sigma_1\sigma_0\sigma_1 = 1 + h\sigma_1 + h\sigma_0\sigma_1\sigma_0$ has coordinates $(1, 0, h, 0, 0, h)$. Direct multiplication in $H_3^{\mathrm{NF}}(R, h)$ expands both $J_2 J_3$ and $J_3 J_2$ to $(1, h, h, h^2, h^2, h + h^3)$, establishing $J_2 J_3 = J_3 J_2$. Summing gives $C_{\mathrm{JM}} = J_2 + J_3$ with coordinates $(2, h, h, 0, 0, h)$, from which $E_{(2,1)}(h) = C_{\mathrm{JM}}^2 - (h^4 + 5h^2 + 4)C_{\mathrm{JM}} + (h^2 + 4)\cdot 1$ evaluates to
$$
E_{(2,1)}(h) = -(2h^4 + 6h^2)\cdot 1 - (h^5 + 3h^3)(\sigma_0 + \sigma_1) + (h^4 + 3h^2)(\sigma_1\sigma_0 + \sigma_0\sigma_1).
$$
Multiplying $E_{(2,1)}(h)$ on the left and on the right by an arbitrary element $x \in H_3^{\mathrm{NF}}(R, h)$ produces identical six-tuples over $R$, proving centrality, and squaring $E_{(2,1)}(h)$ pulls out the scalar $-h^2(h^2 + 3)^2$. In the same basis, $V^2 + (1 + h^2)V + 1$ has coordinates $(h^2 + 1, -h, -h, 1, 1, 0)$ and $V^3 - h^2(h^2 + 2)V - (1 + h^2)\cdot 1$ has coordinates $(-(h^4 + h^2), h^3, h^3, -h^2, -h^2, 0)$ (equal to $-h^2$ times the quadratic vector), and left-multiplying either vector by $E_{(2,1)}(h)$ cancels every coordinate identically in $R$.

*Item 2.* For any $\lambda \in R$ satisfying $\lambda^2 = h\lambda + 1$ ($\lambda = q$ for $\chi_{(3)}$ and $\lambda = -q^{-1}$ for $\chi_{(1^3)}$ because $q\cdot q^{-1} = 1$), evaluating the one-dimensional character $\sigma_i \mapsto \lambda$ on the coordinates of $V^3$ yields
$$
(1 - h^4) + h^3\lambda - (h^5 + h^3)\lambda + (h^4 + h^2 - h^2)\lambda^2 = 1 - h^4 - h^5\lambda + h^4(h\lambda + 1) = 1.
$$
Evaluating the linear functional $\chi_{(2,1)}(x) = 2x_0 + h(x_1 + x_2) - x_3 - x_4$ on $V = (0, -h, 0, 0, 1, 0)$ gives $h(-h) - 1 = -(1 + h^2)$, and evaluating on $V^3$ gives $2(1 - h^4) + h(-h^5 - h^3 + h^3) - (-h^2) - (h^4 + h^2) = 2 - 3h^4 - h^6$. Adding $P_{\mathrm{scalar}} = q\cdot 1 - \sigma_0$ and $P_{\mathrm{axial}} = \sigma_0 + q^{-1}\cdot 1$ cancels $\sigma_0$ to leave $(q + q^{-1})\cdot 1 = [2]_q\cdot 1$, subtracting gives $(q - q^{-1})\cdot 1 - 2\sigma_0 = h\cdot 1 - 2\sigma_0$, and multiplying gives
$$
P_{\mathrm{scalar}} P_{\mathrm{axial}} = (q\cdot 1 - \sigma_0)(\sigma_0 + q^{-1}\cdot 1) = (q - q^{-1})\sigma_0 + q q^{-1}\cdot 1 - \sigma_0^2 = h\sigma_0 + 1 - (h\sigma_0 + 1) = 0.
$$
Finally, multiplying $(P_{\mathrm{scalar}} - P_{\mathrm{axial}}) = h\cdot 1 - 2\sigma_0$ into $V^3$ in $H_3^{\mathrm{NF}}(R, h)$ and applying $\chi_{(2,1)}$ yields $h^7 + 5h^5 + 6h^3 = h^3(h^2 + 2)(h^2 + 3)$.

*Item 3.* Expanding $Q_{\mathrm{quad}}(e_1 + y, e_2 + y, e_3 + y) = (e_1 + y) + (e_2 + y) - 2(e_3 + y) = (e_1 + e_2) - 2e_3$ cancels $2y$ identically. At $(e_u, e_d) = (2, -1)$, the three proton placements evaluate to $Q_{\mathrm{quad}}(2, 2, -1) = 6$ and $Q_{\mathrm{quad}}(2, -1, 2) = Q_{\mathrm{quad}}(-1, 2, 2) = -3$, whose sum is $6 - 3 - 3 = 0$, while the cleared pairwise charge sum $e_1 e_2 + e_1 e_3 + e_2 e_3$ evaluates to $(-1)(-1) + 2(-1)(2) = -3$ on $(e_d, e_d, e_u)$ and $2\cdot 2 + 2(2)(-1) = 0$ on $(e_u, e_u, e_d)$, giving difference $-3$. On $v_{\mathrm{scalar}} = (0, 1, -1)$ (squared norm $2$) and $v_{\mathrm{axial}} = (2, -1, -1)$ (squared norm $6$), the weighted bilinear pairing with $2\Delta Q_{\mathrm{iso}} = (-4h, 2h, 2h)$ evaluates off-diagonally to $0\cdot(-4h)\cdot 2 + 1\cdot(2h)\cdot(-1) + (-1)\cdot(2h)\cdot(-1) = 0$ and diagonally to $4h = (2h)\lVert v_{\mathrm{scalar}}\rVert^2$ and $-12h = (-2h)\lVert v_{\mathrm{axial}}\rVert^2$ (normalized eigenvalues $+h$ and $-h$ on $\Delta Q_{\mathrm{iso}}$). By $R$-linearity of $\chi_{(2,1)}$ and Item 2,
$$
h\,\chi_{(2,1)}(P_{\mathrm{scalar}} V^3) + (-h)\,\chi_{(2,1)}(P_{\mathrm{axial}} V^3) = h\,\chi_{(2,1)}\bigl((P_{\mathrm{scalar}} - P_{\mathrm{axial}})V^3\bigr) = h\cdot h^3(h^2 + 2)(h^2 + 3) = h^4(h^2 + 2)(h^2 + 3).
$$

*Item 4.* Because $q_{1/2}\cdot q_{1/2}^{-1} = 1$ and $q_{1/2}^2 = q$, one has $q_{1/2}^{15}(q_{1/2}^{-1})^3 = (q_{1/2}^2)^6(q_{1/2}\,q_{1/2}^{-1})^3 = q^6$. Adding $[2]_q^3\,\Delta\mathfrak{m}_{\mathrm{strong}} = N_{\mathrm{Bor}}(h)\,\mathfrak{m}_p$ and $[2]_q^3\,\Delta\mathfrak{m}_{\mathrm{quad}} = (q_{1/2}^{-1} - 1)N_{\mathrm{Bor}}(h)\,\mathfrak{m}_p$ along $\Delta\mathfrak{m}_{np} = \Delta\mathfrak{m}_{\mathrm{strong}} + \Delta\mathfrak{m}_{\mathrm{quad}}$ cancels $\pm N_{\mathrm{Bor}}(h)\,\mathfrak{m}_p$ to give $[2]_q^3\,\Delta\mathfrak{m}_{np} = q_{1/2}^{-1}\,N_{\mathrm{Bor}}(h)\,\mathfrak{m}_p$. Squaring both sides and multiplying by $q = q_{1/2}^2$ uses $q(q_{1/2}^{-1})^2 = (q_{1/2}\,q_{1/2}^{-1})^2 = 1$ to yield $q\,[2]_q^6\,\Delta\mathfrak{m}_{np}^2 = \bigl(N_{\mathrm{Bor}}(h)\,\mathfrak{m}_p\bigr)^2$.

*Item 1.* Direct binomial evaluation gives $\binom{5}{0} = 1$, $\binom{5}{2} = 10$, $\binom{5}{4} = 5$, and $1 + 10 + 5 = 16$, while $-1 + (-1) + 2 = 0$ in $R$. Under $M_R m_{\nu_1} = m_{D,1}^2$ and $M_R m_{\nu_3} = m_{D,3}^2$ in the commutative ring $R$,
$$
M_R^2(m_{\nu_3}^2 - m_{\nu_1}^2) = (M_R m_{\nu_3})^2 - (M_R m_{\nu_1})^2 = (m_{D,3}^2)^2 - (m_{D,1}^2)^2 = m_{D,3}^4 - m_{D,1}^4.
$$

*Item 2.* Entrywise addition of $P_{1,6}$, $P_{2,6}$, and $P_{3,6}$ yields $(4 + 2 + 0, 1 + 2 + 3, 1 + 2 + 3) = (6, 6, 6)$ on the diagonal and $(-2 + 2 + 0, 1 + 2 - 3) = (0, 0)$ off the diagonal, i.e., $6 I_3$. Direct multiplication gives $(P_{3,6}^2)_{22} = 3^2 + (-3)^2 = 18 = 6\cdot 3$, $(P_{3,6}^2)_{23} = 3(-3) + (-3)(3) = -18 = 6(-3)$, and $(P_{2,6} P_{3,6})_{ij} = 2(3 - 3) = 0$. Similarly, expanding $(a - b)P_{1,6} + (a + 2b)P_{2,6} + (2c - a - b)P_{3,6}$ yields $4(a - b) + 2(a + 2b) = 6a$ at $(1, 1)$, $-2(a - b) + 2(a + 2b) = 6b$ at $(1, 2)$ and $(1, 3)$, $(a - b) + 2(a + 2b) + 3(2c - a - b) = 6c$ at $(2, 2)$ and $(3, 3)$, and $(a - b) + 2(a + 2b) - 3(2c - a - b) = 6(a + b - c)$ at $(2, 3)$ and $(3, 2)$.

*Item 3.* For $z = t_1 + i t_2$ with $|z|^2 = t_1^2 + t_2^2$, the third-column moduli satisfy $|u_{e3}|^2 = (-2 t_1)^2 + (-2 t_2)^2 = 4(t_1^2 + t_2^2) = 4|z|^2$, $|u_{\mu 3}|^2 = (1 - |z|^2)^2$, and $|u_{\tau 3}|^2 = (1 + |z|^2)^2$. Adding the three terms gives
$$
4|z|^2 + (1 - 2|z|^2 + |z|^4) + (1 + 2|z|^2 + |z|^4) = 2(1 + |z|^2)^2 = 2\,D_e(z)^2,
$$
and subtracting gives $|u_{\tau 3}|^2 - |u_{\mu 3}|^2 = (1 + |z|^2)^2 - (1 - |z|^2)^2 = 4|z|^2 = |u_{e3}|^2$.

*Item 4.* At $z = i t_2$ ($t_1 = 0$), $u_{e2}(0, t_2) = (1 - t_2^2) - 2 i t_2$, so $|u_{e2}(0, t_2)|^2 = (1 - t_2^2)^2 + 4 t_2^2 = (1 + t_2^2)^2 = D_e(0, t_2)^2$. For general $z = t_1 + i t_2$, multiplying $u_{e2} = (1 - |z|^2) - 2 z$ by $\overline{u_{\mu 2}} = (1 - |z|^2) + 2 z$ yields $(1 - |z|^2)^2 - 4 z^2$, and multiplying by $u_{\mu 3}\overline{u_{e3}} = -2(1 - |z|^2)\bar{z}$ gives
$$
-2(1 - |z|^2)\Bigl((1 - |z|^2)^2 \bar{z} - 4|z|^2 z\Bigr),
$$
whose imaginary part in $R[i]$ equals $-2(1 - |z|^2)\bigl(-(1 - |z|^2)^2 t_2 - 4|z|^2 t_2\bigr) = 2 t_2(1 - |z|^2)\bigl((1 - |z|^2)^2 + 4|z|^2\bigr) = 2 t_2(1 - |z|^2)\,D_e(z)^2$.

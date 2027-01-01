From [the divided-power generating-function theorem](#thm:dp-generating-functions-and-cumulants), $(m + 1)\gamma_{m+1}(a) = a\gamma_m(a)$ and $m!\gamma_m(a) = a^m$.

*Item 1.* Multiplying $f_{n+2} = f_{n+1} + (n + 1) f_n$ by $(n + 2)\gamma_{n+2}(a) = a\gamma_{n+1}(a)$ and rewriting $(n + 1)\gamma_{n+1}(a) = a\gamma_n(a)$ gives $(n + 2)b_{n+2}(a) = a b_{n+1}(a) + a^2 b_n(a)$, while $m!(m + 1)b_{m+1}(a) = f_{m+1}(m + 1)!\gamma_{m+1}(a) = f_{m+1} a^{m+1}$. The ODE $F_I' = (a + a^2 X) F_I$ is item 3 of [the divided-power generating-function theorem](#thm:dp-generating-functions-and-cumulants), and $K_{\mathrm{Gauss}}'(a) = \gamma_1(a) + 2\gamma_2(a)X = a + a^2 X$.

*Item 2.* The defining recurrence for $Z_{K+1}$ is the moment--cumulant recursion of item 2 of [the divided-power generating-function theorem](#thm:dp-generating-functions-and-cumulants), giving $F_Z' = F_\mu' F_Z$; evaluating $K = 0, \dots, 7$ under $\mu_1 = \mu_2 = 0$ yields the displayed formulas for $Z_1, \dots, Z_8$.

*Item 3.* Direct finite arithmetic over $\mathbb{Q}$ verifies that every denominator of $24^k z_k$ and $M_n$ ($k, n \le 9$) divides $1925 = 5^2 \cdot 7 \cdot 11$, so all coefficients lift to any ring where $5, 7, 11$ are units, and item 2 of [the divided-power generating-function theorem](#thm:dp-generating-functions-and-cumulants) yields $F_M' = F_\kappa' F_M$.

*Item 4.* Expanding $(q; q)_2 = (1 - q)^2(2 - (1 - q))$ and $(q; q)_3 = (1 - q)^3(6 - 9(1 - q) + 5(1 - q)^2 - (1 - q)^3)$ in powers of $t = 1 - q$ yields both cleared polynomial identities directly over $A$. $\square$

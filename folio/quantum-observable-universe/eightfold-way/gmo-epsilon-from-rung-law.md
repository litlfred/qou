*Let $R$ be a commutative ring and let $f_0, f_1, f_2 \in R$ stand for the masses of meson states with $n = 0, 1, 2$ strange quark lines. With the cleared assignment $\pi \mapsto 3f_0$, $K^\pm \mapsto 3f_1$ and $\eta_8 \mapsto f_0 + 2f_2$:*

1. *The meson combination $2(M_{K^+} + M_{K^-}) - 3M_{\eta_8} - M_\pi$ equals $-6\,(f_2 - 2f_1 + f_0)$ (`meson_gmo_second_difference`).*
2. *The spurion law $f_n = \varepsilon\,t^{2-n}t_s^{\,n}$ has second difference $\varepsilon\,(t - t_s)^2$ (`spurion_second_difference`).*
3. *The ladder $[n]_q$ of [the crossing-energy proposition](#prop:crossing-energy-second-order-discriminators) is unchanged by swapping $q$ and $q^{-1}$ (`qCheb_swap`). If $q q^{-1} = 1$, then $(q - q^{-1})[n]_q = q^n - q^{-n}$ (`qCheb_closed`).*

*Now let $R$ be a strictly ordered commutative ring with $1 < q$ and $q q^{-1} = 1$, and take the rung law $f_n = \kappa\,[a n + r]_q$ with step $a$ and base $r$.*

4. *Its second difference is $[2a + r]_q - 2[a + r]_q + [r]_q = (q^a + q^{-a} - 2)\,[a + r]_q$, times $\kappa$ (`rung_second_diff`). For $a \geq 1$, $0 < q^a + q^{-a} - 2$ (`curvature_pos`).*
5. *For $a \geq 1$ and $\kappa \neq 0$, the product of the second difference and the first difference $f_1 - f_0$ is positive. So the two differences have the same sign, for every step and every base (`epsilon_sign_of_rung_law`).*
6. *The factor $q^a + q^{-a} - 2$ is $d - 2$ at $a = 1$ and $h^2$ at $a = 2$, and $d - 2 \neq h^2$ (`ratio_depends_on_step`). At $r = 0$ the first difference is $\kappa[a]_q$, so this factor is the ratio of the second difference to the first, and it depends on the step.*

Items 1 and 2 say that the spurion coefficient enters the meson relation only through a second difference of the strange-content mass law. So any law for $f$ that is fixed in advance fixes that second difference. Items 4 to 6 show what the ladder law fixes: the sign of the second difference relative to the kaon-minus-pion difference $f_1 - f_0$, but not its size.

> **Scope.** The rung law $f_n = \kappa[a n + r]_q$ is a selected model. It is the ladder term of [the crossing-energy proposition](#prop:crossing-energy-second-order-discriminators), which uses both the unit step and the two-step law and adopts neither, so the size of the second difference stays a free input until a step is derived. The spurion law in item 2 is a second model, and the statement does not identify its $\varepsilon$ with any coefficient of the rung law. The assignment of $f_0, f_1, f_2$ to $\pi$, $K$, $\eta_8$ with weights $1$ and $2$ for $\eta_8$ is an input. The sign statement assumes $1 < q$ and $\kappa \neq 0$. No measured mass enters.

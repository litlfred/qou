*Column step* (`column_step`). Take a word on level $m + 1$ whose column $m$ has $c + 1$ letters, all equal to $g = \sigma_m$ or all equal to $g = \sigma_m - z$. Reading left to right, the part after the first $g$ is pushed past the later letters of the column with the quadratic relation; each extra $g$ contributes a factor $\pm z$, and closing the last strand with the Markov property gives
$$
G_{m+1}(\omega) \;-\; \gamma_b\,(\pm z)^{c}\,G_m(\omega \setminus \text{column } m) \;\in\; D_{k - m - 2},
$$
with $\gamma_b = a$ for a positive column and $\gamma_b = a - z\delta$ for a negative one. Every correction term has two fewer letters for the same strand count, so it lies in $D_{k-m-2}$, one step below the top degree $k - m - 1$ of the leading term.

*Product formula* (`homogeneous_top`). Induction on $m$. An empty column closes with $\delta$, giving the factor $\beta$. A column with $c + 1$ letters gives $\rho_0(\gamma_b)\rho_1(\pm z)^c$. For a positive column this is $\alpha \cdot 1^c = \alpha$. For a negative one $\rho_0(a - z\delta) = \alpha - \rho_1(z)\rho_{-1}(\delta) = \alpha - \beta$ and $\rho_1(-z)^c = (-1)^c$, which is $(-1)^{c'-1}(\alpha - \beta)$ for $c' = c + 1$ letters. The lower terms vanish under $\rho_{k-m}$ because $\rho$ kills $D_{k - m - 1}$.

*Sharpness* (`homogeneous_sharp`). If $G_m(\omega) \in D_{k-m-1}$ then $\rho_{k-m}$ of it is zero, contradicting part 1.

The three claims follow over $R$ by denominator-free polynomial telescoping across half-integer Kramers projections, mod-$2$ parity preservation along two-proton two-neutron steps, and chord-versus-cusp comparison on $w > 2$.

*Item 1.* We show by induction on $m \in \mathbb{N}$ that the partial sum of $q_2(n, k) = 3(2k + 1)^2 - (2n + 1)(2n + 3)$ satisfies the closed polynomial identity
$$
\sum_{k = 0}^{m - 1} q_2(n, k) = 4m\bigl(m^2 - (n + 1)^2\bigr)
$$
in every commutative ring $R$ ([Jones--Wenzl ribbon spin--orbit shape](#prop:framing-spin-orbit-belt-scale)). At $m = 0$, both sides vanish. Assuming the formula at $m$, adding $q_2(n, m) = 3(2m + 1)^2 - (2n + 1)(2n + 3) = 12m^2 + 12m + 3 - (4n^2 + 8n + 3) = 12m^2 + 12m - 4n^2 - 8n$ gives
$$
4m\bigl(m^2 - (n + 1)^2\bigr) + 12m^2 + 12m - 4n^2 - 8n
= 4(m^3 + 3m^2 + 3m + 1) - 4(m + 1)(n + 1)^2
= 4(m + 1)\bigl((m + 1)^2 - (n + 1)^2\bigr),
$$
completing the induction. Evaluating at the closed $j$-subshell occupancy $m = n + 1$ yields $4(n + 1)\bigl((n + 1)^2 - (n + 1)^2\bigr) = 0$. For an open partial filling $0 < m < n + 1$ in the strict linearly ordered ring $R$, the hypotheses $0 < m$, $m < n + 1$, and $0 < m + n + 1$ give $4m > 0$, $(n + 1) - m > 0$, and $(n + 1) + m > 0$; multiplying these three positive ring elements gives $4m\bigl((n + 1)^2 - m^2\bigr) > 0$, whence $\sum_{k = 0}^{m - 1} q_2(n, k) = -4m\bigl((n + 1)^2 - m^2\bigr) < 0$ (and consecutive doublets separate strictly by $q_2(n, k + 1) - q_2(n, k) = 24(k + 1) > 0$).

*Item 2.* For every $Z, N \in \mathbb{N}$, $(Z + 2)\bmod 2 = Z\bmod 2$ and $(N + 2)\bmod 2 = N\bmod 2$ in $\mathbb{N}$, so both boolean parity indicators $(Z + 2)\bmod 2 = 0$ and $(N + 2)\bmod 2 = 0$ coincide identically with $Z\bmod 2 = 0$ and $N\bmod 2 = 0$. Consequently $\Pi_{\mathrm{pair}}(\delta_{\mathrm{ee}}, \delta_{\mathrm{oo}}; (Z + 2)\bmod 2 = 0, (N + 2)\bmod 2 = 0)$ and $\Pi_{\mathrm{pair}}(\delta_{\mathrm{ee}}, \delta_{\mathrm{oo}}; Z\bmod 2 = 0, N\bmod 2 = 0)$ evaluate the same branch across all four parity classes ([demand stability](#prop:demand-stability)), making their difference $0$ in $R$. Evaluating the odd-odd and even-even branches directly gives $\Pi_{\mathrm{pair}}(\Delta_{\mathrm{pair}}, -\Delta_{\mathrm{pair}} + \delta_{np}; \mathrm{false}, \mathrm{false}) - \Pi_{\mathrm{pair}}(\Delta_{\mathrm{pair}}, -\Delta_{\mathrm{pair}} + \delta_{np}; \mathrm{true}, \mathrm{true}) = (-\Delta_{\mathrm{pair}} + \delta_{np}) - \Delta_{\mathrm{pair}} = -(2\Delta_{\mathrm{pair}} - \delta_{np})$. From $0 < \delta_{np} < 2\Delta_{\mathrm{pair}}$, subtracting $\delta_{np}$ from $2\Delta_{\mathrm{pair}}$ gives $0 < 2\Delta_{\mathrm{pair}} - \delta_{np}$, while positivity of $\delta_{np}$ gives $2\Delta_{\mathrm{pair}} - \delta_{np} < 2\Delta_{\mathrm{pair}}$.

*Item 3.* Expanding $S_{\mathrm{quad}}(d) = c_0 - a\,d^2$ at $d \in \{-2, 0, 2\}$ gives $S_{\mathrm{quad}}(0) = c_0$ and $S_{\mathrm{quad}}(2) = S_{\mathrm{quad}}(-2) = c_0 - 4a$, so the discrete $\alpha$-cliff jump evaluates to $\Delta_{\mathrm{quad}} := (c_0 - (c_0 - 4a)) - ((c_0 - 4a) - c_0) = 4a - (-4a) = 8a$. Multiplying by $w$ and substituting the chord-slope relation $w\,a = s_{\mathrm{cusp}}$ yields $w\,\Delta_{\mathrm{quad}} = 8(w\,a) = 8\,s_{\mathrm{cusp}} = 2(4\,s_{\mathrm{cusp}})$, whence
$$
w\,(4\,s_{\mathrm{cusp}} - \Delta_{\mathrm{quad}}) = 4w\,s_{\mathrm{cusp}} - 8\,s_{\mathrm{cusp}} = (w - 2)(4\,s_{\mathrm{cusp}}).
$$
Since $2 < w$ implies $0 < w - 2$ and $0 < w$, and $0 < s_{\mathrm{cusp}}$ implies $0 < 4\,s_{\mathrm{cusp}}$, the right-hand side $(w - 2)(4\,s_{\mathrm{cusp}})$ is strictly positive in $R$; canceling the positive left factor $w > 0$ forces $0 < 4\,s_{\mathrm{cusp}} - \Delta_{\mathrm{quad}}$, that is, $\Delta_{\mathrm{quad}} < 4\,s_{\mathrm{cusp}}$. Finally, $s_{\mathrm{in},N} < s_{\mathrm{out},Z}$ gives $s_{\mathrm{out},Z} - s_{\mathrm{in},N} > 0$ and therefore $2(s_{\mathrm{out},Z} - s_{\mathrm{in},N}) > 0$.

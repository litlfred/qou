For item 1, substituting $N_f = 3, 4, 5$ into $b_0^{\mathrm{cl}}(N_f) = 33 - 2 N_f$ and $b_1^{\mathrm{cl}}(N_f) = 153 - 19 N_f$ gives $(33 - 6, 153 - 57) = (27, 96)$, $(33 - 8, 153 - 76) = (25, 77)$, and $(33 - 10, 153 - 95) = (23, 58)$. In any commutative ring $R$, $(33 - 2 N_f) - (33 - 2(N_f + 1)) = 2$ and $(153 - 19 N_f) - (153 - 19(N_f + 1)) = 19$, and for every integer $0 \le N_f \le 8$ one has $33 - 2 N_f \ge 17 > 0$ and $153 - 19 N_f \ge 1 > 0$.

For item 2, expanding both sides in $R$ yields

$$
  27(L_c - L_{\mathrm{IR}}) + 25(L_b - L_c) + 23(L_Z - L_b)
  = -27 L_{\mathrm{IR}} + 2 L_c + 2 L_b + 23 L_Z
  = 23(L_Z - L_{\mathrm{IR}}) + 2(L_c - L_{\mathrm{IR}}) + 2(L_b - L_{\mathrm{IR}}),
$$

and subtracting $72\pi^2 \alpha_s^{(N_f - 1)}$ from both sides of the cleared matching relation $72\pi^2 \alpha_s^{(N_f)} = 72\pi^2 \alpha_s^{(N_f - 1)} - 11(\alpha_s^{(N_f - 1)})^3$ gives $72\pi^2(\alpha_s^{(N_f)} - \alpha_s^{(N_f - 1)}) = -11(\alpha_s^{(N_f - 1)})^3$. The cleared matching relation is the decoupling relation of \cite{chetyrkin-kniehl-steinhauser1997} solved for $\alpha_s^{(N_f)}$ and truncated at order $\alpha_s^3$: from $\alpha_s^{(N_f - 1)} = \alpha_s^{(N_f)} + \tfrac{11}{72\pi^2}(\alpha_s^{(N_f)})^3 + O(\alpha_s^4)$ one gets $\alpha_s^{(N_f)} = \alpha_s^{(N_f - 1)} - \tfrac{11}{72\pi^2}(\alpha_s^{(N_f - 1)})^3 + O(\alpha_s^4)$.

For item 3, over a strictly ordered commutative ring $R$ with $\Delta L > 0$ and $\delta u > 0$, positivity of the product $\delta u \cdot \Delta L > 0$ gives $\delta u \cdot u_1 < \delta u \cdot (u_1 + \Delta L) = \delta u \cdot u_2$. When $u_1 > 0$, it follows that $2 u_1 + \Delta L > 0$, so $u_2^2 - u_1^2 = \Delta L(2 u_1 + \Delta L) > 0$ and therefore $\delta u \cdot u_1^2 < \delta u \cdot u_2^2$. Over $\mathbb{R}$ with $r > 0$ and $u > 0$, the quantity $1 + u/r > 0$ is strictly positive, so differentiating $\Phi_{N_f}(u) = u - r \ln(1 + u/r)$ by the chain rule gives

$$
  \Phi_{N_f}'(u)
  = 1 - r \cdot \frac{1}{1 + u/r} \cdot \frac{1}{r}
  = 1 - \frac{r}{r + u}
  = \frac{u}{u + r}.
$$

Substituting $u = 1/\alpha_s$ gives $d\Phi_{N_f}(1/\alpha_s) = \frac{1/\alpha_s}{1/\alpha_s + r}\left(-\frac{d\alpha_s}{\alpha_s^2}\right) = -\frac{d\alpha_s}{\alpha_s^2(1 + r\alpha_s)} = \beta_0(N_f)\,d(\ln\mu^2) = 2\beta_0(N_f)\,d(\ln\mu)$. Rearranging $u - r\ln(1 + u/r) = C$ as $-(1 + u/r)e^{-(1 + u/r)} = -e^{-1 - C/r}$ with $-(1 + u/r) < -1$ selects the $-1$ real branch $W_{-1}$, giving $u = -r\bigl(1 + W_{-1}(-e^{-1 - C/r})\bigr)$.

For item 4, using $q q^{-1} = 1$ in $R$, one has $q^{-1}(q - q^{-1}) = q q^{-1} - q^{-2} = 1 - q^{-2}$, and adding $[3]_q = q^2 + 1 + q^{-2}$ cancels $q^{-2}$ identically to give $[3]_q + (1 - q^{-2}) = q^2 + 2$, whence $[3]_q m_p + (1 - q^{-2}) m_p = (q^2 + 2) m_p$. With $\mu_{\mathrm{cell}}[3]_q = m_p$ and $\Lambda^{(3)}[3]_q = \mu_{\mathrm{cell}}\bigl([3]_q + (1 - q^{-2})\bigr)$, multiplying the second by $[3]_q$ and substituting the first gives $\Lambda^{(3)}[3]_q^2 = \bigl([3]_q + (1 - q^{-2})\bigr) m_p = (q^2 + 2)\, m_p$, which is the quotient form wherever $[3]_q$ is invertible (for $q > 0$, $[3]_q \ge 3$).

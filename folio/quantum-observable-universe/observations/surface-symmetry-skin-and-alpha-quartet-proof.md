For **(1)**, expanding in the commutative ring (associative addition, commutative multiplication) $R$ gives $D^2 - (D - 2)^2 = 4 D - 4$ and $D(D + 2) - (D - 2)D = 4 D$. Consequently $L_{\mathrm{lump}}(D) - L_{\mathrm{lump}}(D - 2) = 8 D$ while $L_{\mathrm{2ch}}(D) - L_{\mathrm{2ch}}(D - 2) = 8 D - 4$, whose difference equals $4$ identically; at $D = \pm 1$, $1^2 - (-1)^2 = 0$. In $\mathbb{Z}$, subtraction gives $(N - 2) - (Z - 2) = N - Z$. When $0 < S_{\mathrm{prev}} < S_{\mathrm{curr}}$ and $0 < C_{\mathrm{sym}}$, the identity $(A + S_{\mathrm{curr}}) - ((A - 4) + S_{\mathrm{prev}}) = 4 + (S_{\mathrm{curr}} - S_{\mathrm{prev}}) > 4$ yields the strict inequality upon right-multiplication by $C_{\mathrm{sym}}$.

For **(2)**, $\mathcal{F}_{\mathrm{FS}}(z) = z^4 - z^3 = z^3(z - 1)$ evaluates to $0$ at $z = 0$ and $z = 1$. When $z \ge 2$, strict positivity of $z$ and $z - 1$ gives $0 < z^3(z - 1)$. Expanding $(A - D)(R_0 - (A + D)\delta_{\mathrm{skin}}) + (A + D)(R_0 + (A - D)\delta_{\mathrm{skin}})$ cancels $\mp(A^2 - D^2)\delta_{\mathrm{skin}}$ to leave $2 A R_0$, while $0 < D < A$ and $0 < \delta_{\mathrm{skin}}$ imply $0 < (A + D)D\,\delta_{\mathrm{skin}}$.

For **(3)**, direct substitution yields $P_1(0) = P_1(1) = 1$, $P_2(0) = P_2(1) = 0$, $F_1(0) = F_1(1) = 0$, $F_2(0) = F_2(1) = 0$, and $F_{12}(0) = F_{12}(1) = 0$. Binomial expansion of $F_1(f + h) - F_1(f)$, $F_2(f + h) - F_2(f)$, and $F_{12}(f + h) - F_{12}(f)$ isolates the linear terms $h\,P_1(f)$, $h\,P_2(f)$, and $h\,P_1(f)P_2(f)$ up to explicit $h^2$-multiples. Subtracting $E_{\mathrm{def}}(S_i, C_i, b_{\mathrm{eq}}, b)$ from $S_i + C_i b_{\mathrm{eq}}^2$ gives $C_i(b - b_{\mathrm{eq}})^2$; evaluating at $b_f = b_{\mathrm{mid}} + \delta$ and $b_i = b_{\mathrm{mid}} - \delta$ yields
$$
  \bigl[E_{\mathrm{def}}(S_f, C_f, b_f, b_f) - E_{\mathrm{def}}(S_f, C_f, b_f, b_{\mathrm{mid}})\bigr]
  - \bigl[E_{\mathrm{def}}(S_i, C_i, b_i, b_i) - E_{\mathrm{def}}(S_i, C_i, b_i, b_{\mathrm{mid}})\bigr]
  = (C_f - C_i)\,\delta^2.
$$

For **(4)**, $u(0) = u(1) = 0$, $u(1 - f) = u(f)$, $1 - u(f) = (1 - 2 f)^2$, and $u(f') - u(f) = 4(f - f')(f + f' - 1)$ hold identically. When $0 \le f \le 1$, nonnegativity of $4 f$, $1 - f$, and $(1 - 2 f)^2$ gives $0 \le u(f) \le 1$; for $f' < f$, $0 < 4(f - f')$ matches the sign of $u(f') - u(f)$ to $f + f' - 1$.

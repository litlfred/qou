For Item 1, direct polynomial expansion in $R$ gives $\mathcal{P}_{\mathrm{Ots}}(l, 0, 0) = (2l)\cdot 0 - (2l + 2)\cdot 0 = 0$, $\mathcal{P}_{\mathrm{Ots}}(0, n_s, 0) = 0\cdot n_s - 2\cdot 0 = 0$, $\mathcal{P}_{\mathrm{Ots}}(l, 2l + 2, 2l) = (2l)(2l + 2) - (2l + 2)(2l) = 0$, and $\mathcal{P}_{\mathrm{Ots}}(l, 2l + 2, 0) = 2l(2l + 2)$. Substituting $n_> = (2l + 2) - h_>$ and $n_< = 2l - h_<$ yields $(2l)(2l + 2) - (2l)h_> - (2l + 2)(2l) + (2l + 2)h_< = -\bigl((2l)h_> - (2l + 2)h_<\bigr) = -\mathcal{P}_{\mathrm{Ots}}(l, h_>, h_<)$, and evaluating gives $+8$ at $l = 1$ on $(4,0)$, $+24$ at $l = 2$ on $(6,0)$, $+36$ and $+48$ at $l = 3$ on $(6,0)$ and $(8,0)$, and $0$ on $(4,2)$, $(6,4)$, $(8,6)$ at $l = 1, 2, 3$.

For Item 2, $\Omega_>(l)\,V_>(l, w) + \Omega_<(l)\,V_<(l, w) = (2l + 2)\bigl(-(2l)w\bigr) + (2l)\bigl((2l + 2)w\bigr) = 0$. Given any $(V_>, V_<) \in R^2$ with $(2l + 2)V_> + (2l)V_< = 0$, multiplying by $n_<$ gives $(2l)n_< V_< = -(2l + 2)n_< V_>$, so
$$
  (2l)(n_> V_> + n_< V_<)
  \;=\;
  (2l)n_> V_> - (2l + 2)n_< V_>
  \;=\;
  V_>\,\mathcal{P}_{\mathrm{Ots}}(l, n_>, n_<).
$$
Expanding the four-channel $2 \times 2$ proton--neutron bilinear form gives
$$
\begin{aligned}
  n_{>,p} n_{<,n} (2l_p)(2l_n + 2)w &+ n_{<,p} n_{>,n} (2l_p + 2)(2l_n)w
  - n_{>,p} n_{>,n} (2l_p)(2l_n)w - n_{<,p} n_{<,n} (2l_p + 2)(2l_n + 2)w \\
  &= -w\bigl((2l_p)n_{>,p} - (2l_p + 2)n_{<,p}\bigr)\bigl((2l_n)n_{>,n} - (2l_n + 2)n_{<,n}\bigr) \\
  &= -w\,\mathcal{P}_{\mathrm{Ots}}(l_p, n_{>,p}, n_{<,p})\,\mathcal{P}_{\mathrm{Ots}}(l_n, n_{>,n}, n_{<,n}),
\end{aligned}
$$
which vanishes whenever $(n_{>,p}, n_{<,p}) = (2l_p + 2, 2l_p)$ or $(n_{>,n}, n_{<,n}) = (2l_n + 2, 2l_n)$ by Item 1. In any strict ordered commutative ring $R$, $(U_p^2 + U_n^2) - 2 U_p U_n = (U_p - U_n)^2 = (U_n - U_p)^2 \ge 0$ because every square in a strict ordered ring is non-negative.

For Item 3, $I_{\mathrm{abs}}(I_{\mathrm{abs}} + 2) = I_{\mathrm{abs}}^2 + 2 I_{\mathrm{abs}} = \mathcal{C}_4(I_{\mathrm{abs}})$ and $(Z + N)^2 - (N - Z)^2 = 4 Z N$ hold identically in $R$. Adding and subtracting $N_8^{(T=0)}(A, I_{\mathrm{abs}}) = A^2 + 2A - \mathcal{C}_4$ and $N_8^{(T=1)}(A, I_{\mathrm{abs}}) = 3A^2 - 6A + \mathcal{C}_4$ gives $N_8^{(T=0)} + N_8^{(T=1)} = 4A^2 - 4A = 4A(A - 1)$ and $N_8^{(T=1)} - 3 N_8^{(T=0)} = (3A^2 - 6A + \mathcal{C}_4) - (3A^2 + 6A - 3\mathcal{C}_4) = 4(\mathcal{C}_4 - 3A)$. Setting $A = Z + N$ and $I_{\mathrm{abs}} = N - Z$ gives $(Z + N)(Z + N + 2) - \bigl((N - Z)^2 + 2(N - Z)\bigr) = 4Z(N + 1)$. If $R$ is a strict ordered commutative ring and $I_{\mathrm{abs}} > 0$, then $I_{\mathrm{abs}}^2 > 0$ and $2 I_{\mathrm{abs}} > 0$, so $\mathcal{C}_4(I_{\mathrm{abs}}) > 0$ and therefore $N_8^{(T=0)}(A, I_{\mathrm{abs}}) = A(A + 2) - \mathcal{C}_4(I_{\mathrm{abs}}) < A(A + 2) = N_8^{(T=0)}(A, 0)$.

For Item 4, finite integer accumulation along the ten subshells of capacities $(2, 4, 2, 6, 2, 4, 8, 4, 6, 2)$ yields $\Sigma_{\mathrm{Ots}}(M) = 0$ at $M \in \{0, 2, 8, 20, 40\}$, $+24$ at $M \in \{14, 16\}$, $+36$ at $M = 26$, $+48$ at $M = 28$, and $48 + 4 = 52$ at $M = 30$.

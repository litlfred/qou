The four claims hold over $R$ by natural-number mass conservation, integer absolute-value step reduction, polynomial seniority expansion, and positive cube-root binomial monotonicity.

*Item 1.* Because $1 \le N$ in $\mathbb{N}$, truncated subtraction obeys $(Z + 1) + (N - 1) = Z + N$. Substituting $(Z + 1) + (N - 1) = Z + N$ into $B(Z + 1, N - 1) = B_{\mathrm{core}}\bigl((Z + 1) + (N - 1)\bigr) + B_{\mathrm{iso}}\bigl((Z + 1) + (N - 1), Z + 1, N - 1\bigr)$ identifies the daughter and parent macroscopic core evaluations $B_{\mathrm{core}}(Z + N)$ in $R$, so subtracting $B(Z, N)$ cancels $B_{\mathrm{core}}(Z + N) = V_{\mathrm{vol}}(Z + N) - V_{\mathrm{surf}}(Z + N) + V_{\mathrm{str}}(Z + N)$ identically and leaves $B_{\mathrm{iso}}(Z + N, Z + 1, N - 1) - B_{\mathrm{iso}}(Z + N, Z, N)$.

*Item 2.* In $\mathbb{Z}$, $(N_z - 2) - (Z_z - 2) = N_z - Z_z$ and $2 - 2 = 0$, so $|(N_z - 2) - (Z_z - 2)| = |N_z - Z_z|$, $C_{\mathrm{SU}(4)}(Z_z - 2, N_z - 2) = C_{\mathrm{SU}(4)}(Z_z, N_z)$, and $C_{\mathrm{SU}(4)}(2, 2) = 0$ ([demand stability](#prop:demand-stability)); ring arithmetic then yields $\bigl(-a_{\mathrm{sym}}\,C_{\mathrm{SU}(4)}(Z_z - 2, N_z - 2)\bigr) + \bigl(-a_{\mathrm{sym}}\cdot 0\bigr) - \bigl(-a_{\mathrm{sym}}\,C_{\mathrm{SU}(4)}(Z_z, N_z)\bigr) = 0$. For the isobaric $\beta^-$ step $(Z_z, N_z) \to (Z_z + 1, N_z - 1)$ with $I := N_z - Z_z \ge 2$, the daughter neutron excess $(N_z - 1) - (Z_z + 1) = I - 2$ is non-negative, whence $|I| = I$ and $|I - 2| = I - 2$ as natural numbers cast into $R$. Expanding both Casimir differences in $R$ gives
$$
C_{\mathrm{par}}(Z_z, N_z) - C_{\mathrm{par}}(Z_z + 1, N_z - 1) = I^2 - (I - 2)^2 = 4I - 4 = 4(|I| - 1)
$$
and
$$
C_{\mathrm{SU}(4)}(Z_z, N_z) - C_{\mathrm{SU}(4)}(Z_z + 1, N_z - 1) = I(I + 4) - (I - 2)(I + 2) = I^2 + 4I - (I^2 - 4) = 4I + 4 = 4(|I| - 1) + 8.
$$

*Item 3.* Evaluating $E_{\mathrm{sen},4}(w_{\mathrm{tet}}; 6, N_p, \nu) = -w_{\mathrm{tet}}(N_p - \nu)(14 - N_p - \nu)$ across the centered triad $(N_p, \nu) \in \{(7, 1), (5, 1), (6, 0)\}$ ([Nilsson quadrupole trace-zero law](#thm:nilsson-deformed-shell-and-oddodd-pairing), [Jones--Wenzl ribbon spin--orbit shape](#prop:framing-spin-orbit-belt-scale)) gives $E_{\mathrm{sen},4}(w_{\mathrm{tet}}; 6, 7, 1) = -36\,w_{\mathrm{tet}}$, $E_{\mathrm{sen},4}(w_{\mathrm{tet}}; 6, 5, 1) = -32\,w_{\mathrm{tet}}$, and $E_{\mathrm{sen},4}(w_{\mathrm{tet}}; 6, 6, 0) = -48\,w_{\mathrm{tet}}$, so $(-36 - 32 - 2(-48))\,w_{\mathrm{tet}} = 28\,w_{\mathrm{tet}}$. Because $w_{\mathrm{tet}} > 0$ and $s > 0$ imply $w_{\mathrm{tet}}\,s > 0$ in the strict linearly ordered ring $R$, the bounds $0 \le \theta_{\mathrm{eff}}^2 < 1$ give $6 < 7 - \theta_{\mathrm{eff}}^2 \le 7$; multiplying by $w_{\mathrm{tet}}\,s > 0$ yields $6\,w_{\mathrm{tet}}\,s < (7 - \theta_{\mathrm{eff}}^2)\,w_{\mathrm{tet}}\,s \le 7\,w_{\mathrm{tet}}\,s$.

*Item 4.* Since $1 \le N$ implies $((N - 1) : R) = (N : R) - 1$ while $((Z + 1) : R) = (Z : R) + 1$, expanding the parent-minus-daughter neutral-atom mass difference gives
$$
\begin{aligned}
M_{\mathrm{atom}}\bigl(Z, N, B_{\mathrm{par}}, B_e(Z)\bigr) - M_{\mathrm{atom}}\bigl(Z + 1, N - 1, B_{\mathrm{dau}}, B_e(Z + 1)\bigr)
&= (m_{\mathfrak{n}} - m_{\mathfrak{p}} - m_e) + (B_{\mathrm{dau}} - B_{\mathrm{par}}) + \bigl(B_e(Z + 1) - B_e(Z)\bigr) \\
&= \bigl(Q_n + (B_{\mathrm{dau}} - B_{\mathrm{par}})\bigr) + \bigl(B_e(Z + 1) - B_e(Z)\bigr)
\end{aligned}
$$
after substituting $\Delta m_{np} = m_{\mathfrak{n}} - m_{\mathfrak{p}}$ and $Q_n = \Delta m_{np} - m_e$, with the $+Z m_e$ and $-(Z + 1) m_e$ atomic electron rest-mass counters leaving exactly one emitted $-m_e$. For the Thomas--Fermi--Scott step, $1 \le Z$ in $\mathbb{N}$ implies $1 \le (Z : R) = r_0^3 < (Z : R) + 1 = r_1^3$. Since $r_0 > 0$ and $r_1 > 0$, the cubic factorization $r_1^3 - r_0^3 = (r_1 - r_0)(r_1^2 + r_1 r_0 + r_0^2) > 0$ with $r_1^2 + r_1 r_0 + r_0^2 > 0$ forces $r_0 < r_1$, and similarly $(r_0 - 1)(r_0^2 + r_0 + 1) = r_0^3 - 1 \ge 0$ with $r_0^2 + r_0 + 1 > 0$ forces $1 \le r_0 < r_1$. Consequently $r_1^6 = (r_1^3)^2 > (r_0^3)^2 = r_0^6 > 0$ and $r_1^7 - r_0^7 > 0$. Writing
$$
(r_1^7 - r_0^7) - (r_1^6 - r_0^6) = r_1^6(r_1 - 1) - r_0^6(r_0 - 1) = (r_1^6 - r_0^6)(r_0 - 1) + r_1^6(r_1 - r_0)
$$
exhibits a non-negative term $(r_1^6 - r_0^6)(r_0 - 1) \ge 0$ plus a strictly positive term $r_1^6(r_1 - r_0) > 0$, so $(r_1^7 - r_0^7) - (r_1^6 - r_0^6) > 0$. Decomposing the polynomial difference as
$$
(2 c_{\mathrm{num}} r_1^7 - c_{\mathrm{den}} r_1^6) - (2 c_{\mathrm{num}} r_0^7 - c_{\mathrm{den}} r_0^6)
= (2 c_{\mathrm{num}} - c_{\mathrm{den}})(r_1^7 - r_0^7) + c_{\mathrm{den}}\bigl((r_1^7 - r_0^7) - (r_1^6 - r_0^6)\bigr)
$$
combines $(2 c_{\mathrm{num}} - c_{\mathrm{den}})(r_1^7 - r_0^7) \ge 0$ (from $c_{\mathrm{den}} \le 2 c_{\mathrm{num}}$) with $c_{\mathrm{den}}\bigl((r_1^7 - r_0^7) - (r_1^6 - r_0^6)\bigr) > 0$ (from $c_{\mathrm{den}} > 0$), and multiplying by $E_h > 0$ establishes $B_{e,2}^{\mathrm{TFS}}(E_h, c_{\mathrm{num}}, c_{\mathrm{den}}; r_1) - B_{e,2}^{\mathrm{TFS}}(E_h, c_{\mathrm{num}}, c_{\mathrm{den}}; r_0) > 0$.

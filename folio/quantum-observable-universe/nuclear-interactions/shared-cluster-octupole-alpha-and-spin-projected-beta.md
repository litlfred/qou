Let $R$ be a strict linearly ordered commutative ring, let $a_{\mathrm{vol}} \in R$ and $B_{\mathrm{res}} : \mathbb{N} \to \mathbb{N} \to \mathbb{N} \to R$ be arbitrary, let $Z, N \in \mathbb{N}$ satisfy $2 \le Z$ and $2 \le N$, let $A_r, Z_r, N_r \in R$ satisfy $N_r \neq Z_r$, let $C_L, \beta_{\mathrm{eq}} \in R$ satisfy $0 < C_L$ and $\beta_{\mathrm{eq}} \neq 0$, let $E_{\mathrm{gs}}, \Delta E_3, V_{\mathrm{oct}} \in R$ satisfy $E_{\mathrm{gs}}(E_{\mathrm{gs}} - \Delta E_3) = V_{\mathrm{oct}}^2$, $0 < \Delta E_3$, and $2 E_{\mathrm{gs}} \le \Delta E_3$, let $l_{\mathrm{orb}} \in R$ be arbitrary, and let $d_\sigma, n_\sigma, \Delta_{\mathrm{LN}}, V_{\mathrm{GM}} \in R$ satisfy $0 < n_\sigma < d_\sigma$ and $0 < V_{\mathrm{GM}}$ ([shared-$A$ isobaric perturbation and Wigner supermultiplet theorem](#thm:isobaric-perturbation-wigner-and-atomic-rearrangement), [self-consistent radial-star $Q_\alpha^\star$ and prolate WKB theorem](#thm:radial-star-self-consistent-qalpha-and-prolate-wkb)):

1. *Pre-Archimedean shared-$(A - 4)$ discrete $(2, 2)$ $\alpha$-peel core cancellation, symmetry-denominator step positivity, discrete Coulomb pair peel, and equilibrium virial deformation stabilization.* Define total binding $B(z, n) := a_{\mathrm{vol}}(z + n) + B_{\mathrm{res}}(z + n, z, n) \in R$ and twice-cleared multipole deformation binding gain $\delta B_{\mathrm{def},2}(\alpha_L, C_L, \beta_L) := 2\alpha_L \beta_L - C_L \beta_L^2 \in R$ \cite{bohr-wheeler1939,nilsson1955}. Along every $\alpha$-decay step $(Z, N) \to (Z - 2, N - 2)$ with $2 \le Z$ and $2 \le N$, the shared $(A - 4)a_{\mathrm{vol}}$ linear bulk core cancels identically in $R$ prior to Archimedean evaluation, isospin excess is preserved while discrete proton-pair counts peel by $4 Z_r - 6$, the cleared symmetry-denominator jump is strictly positive for $N_r \neq Z_r$, and variational equilibrium $\alpha_L = C_L \beta_{\mathrm{eq}}$ yields strictly positive multipole binding stabilization:

$$
B(Z, N) - B(Z - 2, N - 2) = 4 a_{\mathrm{vol}} + \bigl(B_{\mathrm{res}}(Z + N, Z, N) - B_{\mathrm{res}}((Z - 2) + (N - 2), Z - 2, N - 2)\bigr),
$$

$$
(N_r - 2) - (Z_r - 2) = N_r - Z_r, \qquad Z_r(Z_r - 1) - (Z_r - 2)(Z_r - 3) = 4 Z_r - 6, \qquad 0 < A_r(N_r - Z_r)^2 - (A_r - 4)(N_r - Z_r)^2,
$$

$$
\delta B_{\mathrm{def},2}(C_L \beta_{\mathrm{eq}}, C_L, \beta_{\mathrm{eq}}) = C_L \beta_{\mathrm{eq}}^2 \qquad\text{and}\qquad 0 < \delta B_{\mathrm{def},2}(C_L \beta_{\mathrm{eq}}, C_L, \beta_{\mathrm{eq}}).
$$

2. *Lower-branch $2 \times 2$ parity-projected octupole stabilization and closed-shell spherical fixed point.* On the lower branch $2 E_{\mathrm{gs}} \le \Delta E_3$ of the cleared $2 \times 2$ parity-doublet eigenvalue equation $E_{\mathrm{gs}}(E_{\mathrm{gs}} - \Delta E_3) = V_{\mathrm{oct}}^2$ with $0 < \Delta E_3$ \cite{mayer1949,moller1995}, the ground-state shift is non-positive, vanishes if and only if the cooperative octupole coupling vanishes, and is strictly negative whenever $V_{\mathrm{oct}} \neq 0$:

$$
E_{\mathrm{gs}} \le 0, \qquad \bigl(E_{\mathrm{gs}} = 0 \iff V_{\mathrm{oct}} = 0\bigr), \qquad\text{and}\qquad \bigl(V_{\mathrm{oct}} \neq 0 \implies E_{\mathrm{gs}} < 0\bigr).
$$

3. *Eight-times-cleared axial hexadecapole $P_4$ polar normalization and zero-mean antiderivative cancellation.* Define the eight-times-cleared homogeneous degree-$4$ Legendre hexadecapole polynomial $P_{4,\mathrm{cl}}(z, r^2) := 35 z^4 - 30 z^2 r^2 + 3 (r^2)^2 \in R$ and forty-times-cleared unit-interval antiderivative $F_{4,\mathrm{cl}}(x) := 7 x^5 - 10 x^3 + 3 x \in R$ \cite{moller1995}. Both satisfy exact polar normalization and zero-mean spherical integral cancellation over $R$:

$$
P_{4,\mathrm{cl}}(1, 1) = 8 \qquad\text{and}\qquad F_{4,\mathrm{cl}}(1) - F_{4,\mathrm{cl}}(-1) = 0.
$$

4. *Cleared Land\'e $jj$-coupling spin-projection dichotomy and Gallagher--Moszkowski $\mathrm{ee}\to\mathrm{oo}$ versus $\mathrm{oo}\to\mathrm{ee}$ asymmetry narrowing.* Across spin-orbit aligned ($2j = 2 l_{\mathrm{orb}} + 1$) and anti-aligned ($2j = 2 l_{\mathrm{orb}} - 1$) subshells in $R$ \cite{mayer1949,gallagher-moszkowski1958}, the cleared Land\'e intrinsic spin expectation obeys opposite-sign identities:

$$
(2 l_{\mathrm{orb}} + 1)\bigl((2 l_{\mathrm{orb}} + 1)(2 l_{\mathrm{orb}} + 3) + 3 - 4 l_{\mathrm{orb}}(l_{\mathrm{orb}} + 1)\bigr) = 2(2 l_{\mathrm{orb}} + 1)(2 l_{\mathrm{orb}} + 3),
$$

$$
(2 l_{\mathrm{orb}} + 1)\bigl((2 l_{\mathrm{orb}} - 1)(2 l_{\mathrm{orb}} + 1) + 3 - 4 l_{\mathrm{orb}}(l_{\mathrm{orb}} + 1)\bigr) = -2(2 l_{\mathrm{orb}} - 1)(2 l_{\mathrm{orb}} + 1).
$$

Define the spin-cleared four-parity nuclear pairing energy $P_4^{\mathrm{GM}}(d_\sigma, n, \Delta_{\mathrm{LN}}, V_{\mathrm{GM}}; \epsilon_Z, \epsilon_N) \in R$ equal to $+d_\sigma \Delta_{\mathrm{LN}}$ when $(\epsilon_Z, \epsilon_N) = (\mathrm{true}, \mathrm{true})$, $-d_\sigma \Delta_{\mathrm{LN}} + n V_{\mathrm{GM}}$ when $(\epsilon_Z, \epsilon_N) = (\mathrm{false}, \mathrm{false})$, and $0$ otherwise \cite{bohr-mottelson-pines1958,gallagher-moszkowski1958}. Replacing unattenuated $n = d_\sigma$ by spherical-to-Nilsson spin projection $0 < n_\sigma < d_\sigma$ lowers the even--even-to-odd--odd pairing step by $(d_\sigma - n_\sigma) V_{\mathrm{GM}}$ and narrows the $\mathrm{oo}\to\mathrm{ee}$ versus $\mathrm{ee}\to\mathrm{oo}$ pairing spread by $2(d_\sigma - n_\sigma) V_{\mathrm{GM}} > 0$:

$$
\bigl(P_4^{\mathrm{GM}}(d_\sigma, d_\sigma, \Delta_{\mathrm{LN}}, V_{\mathrm{GM}}; \mathrm{false}, \mathrm{false}) - P_4^{\mathrm{GM}}(d_\sigma, d_\sigma, \Delta_{\mathrm{LN}}, V_{\mathrm{GM}}; \mathrm{true}, \mathrm{true})\bigr) - \bigl(P_4^{\mathrm{GM}}(d_\sigma, n_\sigma, \Delta_{\mathrm{LN}}, V_{\mathrm{GM}}; \mathrm{false}, \mathrm{false}) - P_4^{\mathrm{GM}}(d_\sigma, n_\sigma, \Delta_{\mathrm{LN}}, V_{\mathrm{GM}}; \mathrm{true}, \mathrm{true})\bigr) = (d_\sigma - n_\sigma) V_{\mathrm{GM}},
$$

$$
0 < 2(d_\sigma - n_\sigma) V_{\mathrm{GM}}.
$$

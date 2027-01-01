Let $R$ be a commutative ring. For a composite nucleus of mass number $A = Z + N_n$ carried on $3A$ quark strands under two-row $\mathrm{SU}(2)$ Schur--Weyl duality [@wigner1937; @ram1997], index each two-row Young diagram $\lambda_k = [3A - k, k]$ ($0 \le k \le \lfloor 3A / 2 \rfloor$) by its second-row box count $k$ and isospin $T$ via $2k = 3A - 2T$. Write $2 c_{\mathrm{row}}(N, k) = (N - k)(N - k - 1) + k(k - 3)$ for twice the content sum $\sum_{(r, s) \in [N - k, k]} (s - r)$ [@murphy1992], $2 c_{\mathrm{ferm}}(N, k) = -2 c_{\mathrm{row}}(N, k)$ for the conjugate antisymmetric content sum, and $d(N, k) = \binom{N}{k} - \binom{N}{k - 1}$ (with $\binom{N}{-1} = 0$) for the ballot multiplicity of $[N - k, k]$.

1. (Exact $[3A - k, k]$ Casimir difference and Wigner cusp curvature.) *Whenever $2k = 3A - 2T$ and $2k_0 = 3A - 2T_0$ in $R$, the cleared conjugate content shift satisfies*
   $$
     2\bigl(2 c_{\mathrm{ferm}}(3A, k) - 2 c_{\mathrm{ferm}}(3A, k_0)\bigr)
     = -4\,T(T + 1) + 4\,T_0(T_0 + 1),
   $$
   *giving $c_{\mathrm{ferm}}(\lambda_T) - c_{\mathrm{ferm}}(\lambda_0) = -T(T + 1)$ relative to the balanced singlet $\lambda_0 = [M, M]$ at even $3A = 2M$ ($k = M - T$), and $c_{\mathrm{ferm}}(\lambda_T) - c_{\mathrm{ferm}}(\lambda_{1/2}) = -T(T + 1) + \tfrac{3}{4}$ relative to the minimal doublet $\lambda_{1/2} = [M + 1, M]$ at odd $3A = 2M + 1$. On the lowest block $2T = \lvert d \rvert$ with neutron excess $d = N_n - Z \in \mathbb{Z}$, $-4\,T(T + 1) = -d^2 - 2\lvert d \rvert$; across adjacent isobars $(d - 2, d, d + 2)$ the discrete second difference equals $-8$ ($\Delta^2[-T(T + 1)] = -2$) for all $\lvert d \rvert \ge 2$ and doubles to $-16$ ($\Delta^2[-T(T + 1)] = -4$) at self-conjugate $d = 0$.*

2. (Two-row active block count and Schur--Weyl state-space completeness.) *For every strand count $N \in \mathbb{N}$, the $\lfloor N / 2 \rfloor + 1$ two-row diagrams $[N - k, k]$ satisfy the integer partition of unity*
   $$
     \sum_{k = 0}^{\lfloor N / 2 \rfloor} (N - 2k + 1)\,d(N, k) = 2^N.
   $$
   *At mass number $A$, the two-row quotient activates $\lfloor 3A / 2 \rfloor + 1$ blocks (in particular, $19$ blocks exhausting $2^{36}$ states at $A = 12$).*

3. (Writhe-over-$3A(3A - 1)$ scaling and Casimir--multiplicity unification.) *Over any commutative ring $R$ in which $2$ is not a zero divisor, cancelling $2$ in the writhe-weighted conjugate content shift gives $e\bigl(2 c_{\mathrm{ferm}}(3A, k) - 2 c_{\mathrm{ferm}}(3A, k_0)\bigr) = -2e\bigl(T(T + 1) - T_0(T_0 + 1)\bigr)$, and for every invertible unit $u \in R^\times$ (specializing to the $3A(3A - 1)$ letter count of the full Murphy twist whenever $3A(3A - 1) \in R^\times$),*
   $$
     u^{-1} e\bigl(2 c_{\mathrm{ferm}}(3A, k) - 2 c_{\mathrm{ferm}}(3A, k_0)\bigr)
     = -\bigl(2e\,u^{-1}\bigr)\bigl(T(T + 1) - T_0(T_0 + 1)\bigr).
   $$
   *Over any strict linearly ordered commutative ring with $A \ge 2$, the denominator satisfies $0 < 3A(3A - 1)$ and the cleared writhe bounds $2 \cdot 0 = 0$ at $e = 0$, $3A(3A - 1) \le 9A \cdot 2(A - 1) < 2 \cdot 3A(3A - 1)$ at $e = A - 1$ (clearing $\frac{1}{9A} \le \frac{2(A - 1)}{3A(3A - 1)} < \frac{2}{9A}$), $4 \cdot 3A(3A - 1) < 3A \cdot 2(6A)$ at $e = 6A$ (clearing $\frac{4}{3A} < \frac{12A}{3A(3A - 1)}$), and $2e = 2 \cdot 3A(3A - 1)$ at $e = 3A(3A - 1)$. Moreover, whenever $2T = d$ in a commutative ring $R$,*
   $$
     2\bigl(2\,T(T + 1)\bigr) = d^2 + 2d
     \qquad\text{and}\qquad
     6A\bigl(2\,T(T + 1)\bigr) - 3A\,d^2 = 6A\,d,
   $$
   *clearing $\frac{2\,T(T + 1)}{3A} = \frac{(N_n - Z)^2}{6A} + \frac{\lvert N_n - Z \rvert}{3A}$ and matching the Gaussian binomial-multiplicity curvature $\frac{(N_n - Z)^2}{6A}$ up to the linear Wigner cusp $\frac{\lvert N_n - Z \rvert}{3A}$.*

4. ($\Lambda_{\mathrm{FCC}}$ parity four-colouring, tetrahedral $L^1$ shells, and Weyl kinetic symmetry slope.) *On the face-centered cubic sublattice $\Lambda_{\mathrm{FCC}} = \{(x, y, z) \in \mathbb{Z}^3 : x + y + z \equiv 0 \pmod 2\}$ [@wigner1937; @cook-dallacasa1987], the quotient projection $\mathbb{Z}^3 \to (\mathbb{Z}/2\mathbb{Z})^3$ maps $\Lambda_{\mathrm{FCC}}$ onto the four even-parity cosets $\{(0, 0, 0), (1, 1, 0), (0, 1, 1), (1, 0, 1)\}$ indexing $(p_\uparrow, p_\downarrow, n_\uparrow, n_\downarrow)$ at index $[\mathbb{Z}^3 : \Lambda_{\mathrm{FCC}}] = 2$, and assigns distinct cosets to every nearest-neighbour pair $(u_x - w_x)^2 + (u_y - w_y)^2 + (u_z - w_z)^2 = 2$. Across tetrahedral $L^1$ shells $k = 0, \dots, N$, the spin-doubled cumulative capacity satisfies*
   $$
     3 \sum_{k = 0}^{N} (k + 1)(k + 2) = (N + 1)(N + 2)(N + 3),
   $$
   *taking values $\{2, 8, 20, 40, 70, 112, 168\}$ for $N = 0, \dots, 6$. Whenever $4 u_F^3 = 3\pi_{\mathrm{sq}}$, $2 m_p \varepsilon_F = (u_F m_\pi)^2$, and $3 a_{\mathrm{sym}}^{\mathrm{kin}} = \varepsilon_F$ in $R$, the cleared kinetic symmetry slope satisfies $16\,(6 a_{\mathrm{sym}}^{\mathrm{kin}} m_p)^3 = (3\pi_{\mathrm{sq}})^2 m_\pi^6$ (and $384\,(a_{\mathrm{sym}}^{\mathrm{kin}} m_p)^3 = \pi_{\mathrm{sq}}^2 m_\pi^6$ when $3$ is not a zero divisor), restoring cleared isobaric mass curvature $M_{\mathrm{clr}}(Z + 1) - 2 M_{\mathrm{clr}}(Z) + M_{\mathrm{clr}}(Z - 1) = 2A\,c_{\mathrm{EM}} + 8(a_{\mathrm{sym}}^{\mathrm{pot}} + a_{\mathrm{sym}}^{\mathrm{kin}})$.*

**Theorem (conditional on [the Pauli-ladder Fermi-spacing law](#conj:pauli-ladder-fermi-spacing)).** Let $R$ be a commutative ring equipped with a spin-$\tfrac{1}{2}$ ribbon half-twist datum $(q, q^{-1}, q_{\mathrm{half}}, q_{\mathrm{half}}^{-1}, [2]_q, z, \bar z)$ [@jones1987; @turaev-viro1992] satisfying $q_{\mathrm{half}}^2 = q$, $q_{\mathrm{half}}^{-2} = q^{-1}$, $q_{\mathrm{half}} q_{\mathrm{half}}^{-1} = 1$, $[2]_q = q + q^{-1}$, $[2]_q z = q^2$, and $[2]_q \bar z = q^{-2}$, and define for each edge-link cell count $k \in \mathbb{N}$ the half-twist edge share $s_k = z\,(q_{\mathrm{half}}^{-1})^k$. Let $S$ be a characteristic-zero integral domain.

1. (Polynomial-denominator half-twist skein framing and closed-link mirror square.) *For every $k \in \{0, 1, 2, 3, 4\}$,*
   $$
     [2]_q\,s_k = q_{\mathrm{half}}^{4 - k},
   $$
   *and for every $k \in \{0, 1, 2, 3, 4, 5, 6\}$,*
   $$
     (q^2 + 1)\,s_k = q_{\mathrm{half}}^{6 - k},
   $$
   *lying in $R$ with polynomial denominator $q^2 + 1$ and no fractional power of $q^2 + 1$. At the closed four-cell dihedral link $k = 4$ of the $\Lambda_{\mathrm{FCC}}$ tetrahedral-octahedral honeycomb ($t_e = 2$ tetrahedra and $o_e = 2$ octahedra around an interior edge), $[2]_q\,s_4 = 1$ and $([2]_q\,s_4)^2 = ([2]_q\,z)([2]_q\,\bar z)$; whenever $q_{\mathrm{half}} = 1$, $2 s_k = 1$ for every $k \in \mathbb{N}$.*

2. (Five-class dihedral boundary excess across $k = t_e + o_e \in \{0, 1, 2, 3, 4\}$.) *For any edge-weight decomposition $(W_0, W_1, W_2, W_3, W_4) \in R^5$ graded by the total number $k = t_e + o_e \le 4$ of completed tetrahedral and octahedral $3$-cells in the edge link $\operatorname{Lk}(e)$,*
   $$
     [2]_q\,\sum_{k=0}^{4} s_k W_k - \sum_{k=0}^{4} W_k
     = (q_{\mathrm{half}}^4 - 1) W_0
       + (q_{\mathrm{half}}^3 - 1) W_1
       + (q_{\mathrm{half}}^2 - 1) W_2
       + (q_{\mathrm{half}} - 1) W_3,
   $$
   *so completed four-cell interior edges ($W_4$) carry zero framing excess above $[2]_q^{-1}$.*

3. (Three-scale pion-sphere and $\Lambda_{\mathrm{FCC}}$ Fermi kinetic unification.) *For any nonzero $m_N, m_\pi, \pi_{\mathrm{sq}}, c_{\mathrm{K1}} \in S$ and $\pi_{\mathrm{val}}, s_2, u_s, \varepsilon_{\mathrm{K2}}, a_{\mathrm{K2}}, a_{\mathrm{K1}}, a_{\mathrm{fcc}} \in S$ satisfying $\pi_{\mathrm{val}}^2 = \pi_{\mathrm{sq}}$, $s_2^2 = 2$, the pion-Compton sphere Fermi relations $8 u_s^3 = 9 \pi_{\mathrm{val}}$, $2 m_N \varepsilon_{\mathrm{K2}} = (u_s m_\pi)^2$, and $3 a_{\mathrm{K2}} = \varepsilon_{\mathrm{K2}}$ [@danielewicz-lee2009], the $\tfrac{3}{2}\bar\lambda_\pi$-spaced $\Lambda_{\mathrm{FCC}}$ Wigner--Seitz conversion $32 \pi_{\mathrm{val}} s_2 c_{\mathrm{K1}}^3 = 81$ with $a_{\mathrm{K1}} c_{\mathrm{K1}}^2 = a_{\mathrm{K2}}$, and the [$\bar\lambda_\pi$-grid $\Lambda_{\mathrm{FCC}}$ Weyl cube identity](#prop:level-3a-two-row-isobaric-parabola) $384(a_{\mathrm{fcc}} m_N)^3 = \pi_{\mathrm{sq}}^2 m_\pi^6$,*
   $$
     512(a_{\mathrm{K2}} m_N)^3 = 3 \pi_{\mathrm{sq}} m_\pi^6, \qquad
     2048 \pi_{\mathrm{sq}} c_{\mathrm{K1}}^6 = 6561, \qquad
     2048 \pi_{\mathrm{sq}} a_{\mathrm{K2}}^3 = 6561 a_{\mathrm{K1}}^3,
   $$
   $$
     6561(a_{\mathrm{K1}} m_N)^3 = 12 \pi_{\mathrm{sq}}^2 m_\pi^6, \qquad
     (9 a_{\mathrm{K1}})^3 = (8 a_{\mathrm{fcc}})^3, \qquad
     9 a_{\mathrm{fcc}}^3 = 4 \pi_{\mathrm{sq}} a_{\mathrm{K2}}^3.
   $$

4. (Two-species Pauli-ladder parity steps and isobaric octahedral cancellation.) *For the two-species Kramers-pair ladder $E_d(2m) = d\,m(m - 1)$, $E_d(2m + 1) = d\,m^2$ [@wigner1937] over $R$ with symmetric reference $R_8(A) = d\,A(A - 4)$, every $a, b \in \mathbb{N}$ satisfies*
   $$
     8\bigl(E_d(2a) + E_d(2b)\bigr) - R_8(2a + 2b) = d(2a - 2b)^2,
   $$
   $$
     8\bigl(E_d(2a + 1) + E_d(2b)\bigr) - R_8(2a + 2b + 1) = d(2a + 1 - 2b)^2 + 2d,
   $$
   $$
     8\bigl(E_d(2a + 1) + E_d(2b + 1)\bigr) - R_8(2a + 2b + 2) = d(2a - 2b)^2 + 4d.
   $$
   *Whenever $2 \in S^\times$ and $(3 a_{\mathrm{K2}}, d_A, \Delta_{\mathrm{asym}})$ satisfies [the Pauli-ladder Fermi-spacing law](#conj:pauli-ladder-fermi-spacing) over $S$, every even-even mass number $A = 2a + 2b > 0$ obeys $A\,d_A = 8 a_{\mathrm{K2}}$ and $\Delta_{\mathrm{asym}}(2a, 2b)\,A = a_{\mathrm{K2}}(2a - 2b)^2$ [matching one nuclear density](#conj:one-nuclear-density). Moreover, for any base binding functional $B_0 : \mathbb{N} \times \mathbb{N} \to R$ and any $A$-only octahedral cell energy $E_{\mathrm{oct}}(Z + N_n)$, setting $B(Z, N_n) = B_0(Z, N_n) + E_{\mathrm{oct}}(Z + N_n)$ leaves every self-consistent isobaric $\beta^-$ difference invariant: $Q_n + B(Z + 1, N_n) - B(Z, N_n + 1) = Q_n + B_0(Z + 1, N_n) - B_0(Z, N_n + 1)$.*

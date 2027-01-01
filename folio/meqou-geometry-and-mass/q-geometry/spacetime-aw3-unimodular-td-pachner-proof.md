Each of the four items is verified directly in the commutative ring $R$.

1. *Temperley--Lieb, Iwahori--Hecke, and Zhedanov $\mathrm{AW}(3)$ identities.* Direct multiplication in $\mathrm{Mat}_2(R)$ gives
   $$
   E_1^2 = \begin{pmatrix} \delta^2 & -\delta \\ 0 & 0 \end{pmatrix} = -\delta E_1, \qquad
   E_2^2 = \begin{pmatrix} 0 & 0 \\ -\delta & \delta^2 \end{pmatrix} = -\delta E_2, \qquad
   E_1 E_2 = \begin{pmatrix} 1 & -\delta \\ 0 & 0 \end{pmatrix}, \qquad
   E_2 E_1 = \begin{pmatrix} 0 & 0 \\ -\delta & 1 \end{pmatrix}.
   $$
   Taking the trace of $E_1 E_2$ gives $\operatorname{Tr}(E_1 E_2) = 1 + 0 = 1$, while multiplying $E_1 E_2$ on the right by $E_1$ yields $\bigl(\begin{smallmatrix} -\delta & 1 - 0 \\ 0 & 0 \end{smallmatrix}\bigr) = E_1$ and multiplying $E_2 E_1$ on the right by $E_2$ yields $\bigl(\begin{smallmatrix} 0 & 0 \\ 1 & -\delta \end{smallmatrix}\bigr) = E_2$. Adding $q I$ gives $\sigma_1 = q I + E_1 = \bigl(\begin{smallmatrix} -q^{-1} & 1 \\ 0 & q \end{smallmatrix}\bigr)$ and $\sigma_2 = q I + E_2 = \bigl(\begin{smallmatrix} q & 0 \\ 1 & -q^{-1} \end{smallmatrix}\bigr)$, whose determinants equal $-q\,q^{-1} = -1$ under $q\,q^{-1} = 1$. Squaring $\sigma_1$ produces $\bigl(\begin{smallmatrix} q^{-2} & q - q^{-1} \\ 0 & q^2 \end{smallmatrix}\bigr)$, which agrees with $(q - q^{-1})\sigma_1 + I = \bigl(\begin{smallmatrix} q^{-2} - q\,q^{-1} + 1 & q - q^{-1} \\ 0 & q^2 - q\,q^{-1} + 1 \end{smallmatrix}\bigr)$ because $1 - q\,q^{-1} = 0$; the identical reduction holds for $\sigma_2^2$. For the Artin braid relation, computing both triple products gives
   $$
   (\sigma_1 \sigma_2)\sigma_1 = \begin{pmatrix} -q^{-1}(1 - q\,q^{-1}) & 1 - 2 q\,q^{-1} \\ -q\,q^{-1} & q(1 - q\,q^{-1}) \end{pmatrix}, \qquad
   (\sigma_2 \sigma_1)\sigma_2 = \begin{pmatrix} q(1 - q\,q^{-1}) & -q\,q^{-1} \\ 1 - 2 q\,q^{-1} & -q^{-1}(1 - q\,q^{-1}) \end{pmatrix},
   $$
   both reducing entrywise to $\bigl(\begin{smallmatrix} 0 & -1 \\ -1 & 0 \end{smallmatrix}\bigr)$ under $q\,q^{-1} = 1$. Next, forming $K_3 = q E_1 E_2 - q^{-1} E_2 E_1 = \bigl(\begin{smallmatrix} q & -q\delta \\ q^{-1}\delta & -q^{-1} \end{smallmatrix}\bigr)$ and expanding $q K_2 K_3 - q^{-1} K_3 K_2$ gives
   $$
   q K_2 K_3 - q^{-1} K_3 K_2 = \begin{pmatrix} q\,q^{-1}\delta & -q\,q^{-1}\delta^2 \\ q^2 + q^{-2} - q\,q^{-1}\delta^2 & -(q^3 + q^{-3}) \end{pmatrix}.
   $$
   Substituting $q\,q^{-1} = 1$ simplifies the $(0, 0)$ entry to $\delta$, the $(0, 1)$ entry to $-\delta^2$, the $(1, 0)$ entry to $(q^2 + q^{-2}) - (q^2 + 2 + q^{-2}) = -2$, and the $(1, 1)$ entry to $-(q^3 + q^{-3}) = 2\delta - \delta(\delta^2 - 1)$. Matching against $-\delta^2 K_1 - 2 K_2 - \delta(\delta^2 - 1)I = \bigl(\begin{smallmatrix} \delta^3 - \delta(\delta^2 - 1) & -\delta^2 \\ -2 & 2\delta - \delta(\delta^2 - 1) \end{smallmatrix}\bigr)$ verifies the first Zhedanov relation; interchanging the two basis vectors yields the second relation identically.

2. *Joukowski bar-folding and Takemura $q$-Heun accessory bijection.* Commutativity of addition in $R$ gives $J(z_k, z_k^{-1}) = z_k + z_k^{-1} = z_k^{-1} + z_k = J(z_k^{-1}, z_k)$, while $J(1, 1) = 2$, $J(-1, -1) = -2$, and $2 - (-2) = 4$. The branch points are the zeros of the sextic $D(z) = 16z^6 + 24z^5 + 35z^4 + 50z^3 + 35z^2 + 24z + 16$. Its coefficients read the same in both directions, so dividing by $z^3$ leaves a polynomial in $w = z + z^{-1}$, namely $c(w) = 16w^3 + 24w^2 - 13w + 2$. Both $z$ and $z^{-1}$ give the same $w$, so the zeros of $D$ come in reciprocal pairs, one pair for each root of $c$. The three roots are different, because $c$ and its derivative have no common root: $(36w + 45)\,c(w) + (-12w^2 - 21w + 5)\,c'(w) = 25$. Finally $c(2) = 200$ and $c(-2) = -4$, so $2$ and $-2$ are not roots. This also shows that each pair has two different members, since $z = z^{-1}$ only at $z = \pm 1$, where $w = \pm 2$. For $H_v = I + c_1 E_1 + c_2 E_2$, left multiplication by $E_1$ and right multiplication by $E_2$ yield
   $$
   E_1 H_v E_2 = E_1 E_2 + c_1 E_1^2 E_2 + c_2 E_1 E_2^2 = (1 - \delta c_1 - \delta c_2)\,E_1 E_2
   $$
   by the Temperley--Lieb idempotent relations $E_i^2 = -\delta E_i$ of Item 1. Taking the trace and using $\operatorname{Tr}(E_1 E_2) = 1$ gives $\Delta\beta_1(c_1, c_2) = \operatorname{Tr}(E_1 H_v E_2) - \operatorname{Tr}(E_1 E_2) = -\delta(c_1 + c_2)$. Because $\beta_1(H_v)$ modifies only the linear coefficient of $f(z)$ in $\mathcal{H}_q(\beta_1)$, subtracting $\mathcal{H}_q(\beta_1^{\mathrm{flat}})[f](z)$ cancels both shifted terms $f(q z)$ and $f(q^{-1} z)$ as well as $-\beta_2 z^2 f(z) - \beta_0 f(z)$, leaving $-\Delta\beta_1(c_1, c_2)\,z\,f(z) = \delta(c_1 + c_2)\,z\,f(z)$. When $\delta\,\delta^{-1} = 1$, setting $c_2 = 0$ gives $-\delta^{-1}\Delta\beta_1(c, 0) = -\delta^{-1}(-\delta c) = (\delta\,\delta^{-1})c = c$ and $\Delta\beta_1(-\delta^{-1}\Delta\beta_1, 0) = -\delta(-\delta^{-1}\Delta\beta_1) = \Delta\beta_1$, proving two-sided bijectivity.

3. *Tetrahedral $T_d$ cometric cancellation, Fefferman light-cone diagonalization, and quantum stress.* Across the four vertices $\{v_a\}_{a=0}^3$, each diagonal square satisfies $\sum_{a=0}^3 v_{a,i}^2 = 1 + 1 + 1 + 1 = 4$, whereas for $i \ne j$ two vertices carry $v_{a,i} v_{a,j} = +1$ and two carry $v_{a,i} v_{a,j} = -1$, so $\sum_{a=0}^3 v_{a,i} v_{a,j} = 4\,\delta_{ij}$. Substituting this second-moment isotropy into the tetrahedral star sum gives zero whenever $i \ne j$, and for $i = j$ gives
   $$
   4\cdot 3 g_\perp(u) + 4\bigl(g_\parallel(u) - g_\perp(u)\bigr) = 4\bigl(2 g_\perp(u) + g_\parallel(u)\bigr) = 4\bigl(2(9 - 6 u + 2 u^2) + (9 + 12 u + 8 u^2)\bigr) = 4(27 + 12 u^2) = 108 + 48 u^2,
   $$
   because the linear coefficients $2(-6 u) + 12 u = 0$ cancel identically. Simultaneously, $(q_{1/3}^{-2})^2\,q_{1/3}^4 - 1 = (q_{1/3}\,q_{1/3}^{-1})^4 - 1 = 0$ whenever $q_{1/3}\,q_{1/3}^{-1} = 1$, whereas expanding the unnormalized trace gives $2 + (1 + h)^2 - 3 = 2 + 1 + 2 h + h^2 - 3 = 2 h + h^2$. For the Fefferman light-cone product, expanding $(dz' + q c_q\,d\tau)(q^{-2} dz' - q^{-1} c_q\,d\tau)$ yields
   $$
   q^{-2}(dz')^2 + (q\,q^{-1} - 1) q^{-1} c_q\,dz'\,d\tau - (q\,q^{-1}) c_q^2\,d\tau^2 = -c_q^2\,d\tau^2 + q^{-2}(dz')^2
   $$
   under $q\,q^{-1} = 1$. For the polynomial quantum-stress identity, expanding both sides in the six ring elements $(\psi, \bar\psi, D\psi, D\bar\psi, D^2\psi, D^2\bar\psi)$ gives
   $$
   \rho\,\tilde T + \tilde J^2 = -\bar\psi^2 \psi(D^2\psi) - \bar\psi\psi^2(D^2\bar\psi) + 2\bar\psi\psi(D\bar\psi)(D\psi) + \bar\psi^2(D\psi)^2 - 2\bar\psi\psi(D\bar\psi)(D\psi) + \psi^2(D\bar\psi)^2,
   $$
   which coincides term by term with $(D\rho)^2 - \rho(D^2\rho) = \bigl((D\bar\psi)\psi + \bar\psi(D\psi)\bigr)^2 - \bar\psi\psi\bigl((D^2\bar\psi)\psi + 2(D\bar\psi)(D\psi) + \bar\psi(D^2\psi)\bigr)$.

4. *Shaped $2 \leftrightarrow 3$ Pachner dihedral cocycle and Regge defect law.* Summing the three components of $T_{12}, T_{23}, T_{31}$ cancels $\varphi$ in every triple:
   $$
   (a_N + a_S) + (b_N - \varphi) + (c_N - a_S + \varphi) = a_N + b_N + c_N = \pi_R, \qquad
   (b_N + b_S) + (a_S - \varphi) + (c_S - b_N + \varphi) = a_S + b_S + c_S = \pi_R,
   $$
   and $(c_N + c_S) + (a_N + b_N - c_S - \varphi) + \varphi = a_N + b_N + c_N = \pi_R$. On the nine exterior edges, the three equatorial angles match $a_N + a_S, b_N + b_S, c_N + c_S$ by definition; the three northern cone sums evaluate to $(b_N - \varphi) + \varphi = b_N$, $(c_N - a_S + \varphi) + (a_S - \varphi) = c_N$, and $(c_S - b_N + \varphi) + (a_N + b_N - c_S - \varphi) = a_N$; and the three southern cone sums evaluate to $(c_N - a_S + \varphi) + (a_N + b_N - c_S - \varphi) = (a_N + b_N + c_N) - (a_S + c_S) = \pi_R - (\pi_R - b_S) = b_S$, $(b_N - \varphi) + (c_S - b_N + \varphi) = c_S$, and $(a_S - \varphi) + \varphi = a_S$. Around the interior axial edge $e_{45}$,
   $$
   a_{12} + a_{23} + a_{31} = (a_N + a_S) + (b_N + b_S) + (c_N + c_S) = (a_N + b_N + c_N) + (a_S + b_S + c_S) = 2\pi_R.
   $$
   Finally, for arbitrary angle triples matching on all nine exterior boundary edges, subtracting $S_{\mathrm{Regge}}^{(3)}(\pi_R; T_{12}, T_{23}, T_{31})$ from $S_{\mathrm{Regge}}^{(2)}(T_N, T_S)$ cancels all nine boundary edge summands $\ell_e \theta_e$ term by term, leaving $-\ell_{45}\bigl((a_{12} + a_{23} + a_{31}) - 2\pi_R\bigr) = \ell_{45}\bigl(2\pi_R - (a_{12} + a_{23} + a_{31})\bigr)$, which vanishes when $a_{12} + a_{23} + a_{31} = 2\pi_R$.

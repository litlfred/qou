> *General Volume 1 foundation:* The model-independent statement holds over arbitrary quantum observable universes as [#meqou-geometry-and-mass:thm:bring-zeta5-ring-and-skew-plaquette-invariant](#meqou-geometry-and-mass:thm:bring-zeta5-ring-and-skew-plaquette-invariant); here we record its Standard Model reading.

Let $R$ be a commutative ring with invertible :refterm[aether deformation parameter]{#meqou-foundations:aether-parameter} $q \in R^\times$ ([aether deformation parameter](#meqou-foundations:def:aether-parameter)). Split the zero-writhe three-strand Borromean step $g = \sigma_0\sigma_1^{-1} \in B_3$ ([three-strand Garside amphichirality](#thm:garside-amphichirality-and-strong-cp-vanishing)) into its positive-writhe left chiral half-slot $\sigma_0$ (writhe $+1$) and negative-writhe right chiral half-slot $\sigma_1^{-1}$ (writhe $-1$), and let $\rho \colon B_3 \to \mathrm{End}_R(R^2)$ be the division-free two-dimensional hook Specht representation $V_{(2,1)}$ of $H_3(R, q)$ defined by $\rho(\sigma_0)(e_1, e_2) = (q e_1 + e_2, -q^{-1} e_2)$, $\rho(\sigma_1)(e_1, e_2) = (-q^{-1} e_1, e_1 + q e_2)$, and, on the Garside element $\Delta_3$ \cite{garside1969}, $\rho(\Delta_3)(e_1, e_2) = (-e_2, -e_1)$:

1. *Garside slot exchange, odd-winding commutator determinant, and determinant-square lock breaking.* Each $\rho(\sigma_i)$ satisfies $(\rho(\sigma_i) - q\,\mathrm{id})(\rho(\sigma_i) + q^{-1}\mathrm{id}) = 0$, while $\rho(\Delta_3)^2 = \mathrm{id}$ exchanges the two chiral half-slots via $\rho(\Delta_3)\rho(\sigma_0)\rho(\Delta_3) = \rho(\sigma_1)$ and $\rho(\Delta_3)\rho(\sigma_1^{-1})\rho(\Delta_3) = \rho(\sigma_0^{-1})$. Defining $f_0 := 0$ and $f_{n+1} := q^n - q^{-1} f_n$ in $R$ (so $(q + q^{-1})f_n = q^n - (-q^{-1})^n$), every pair of odd generation windings $(2j + 1, 2k + 1)$ ([three cabling-indecomposable generations](#thm:bring-genus-adams-cabling-three-generations)) satisfies

$$
  \det\nolimits_2\!\bigl[\rho(\sigma_0^{2j+1}),\,\rho(\sigma_1^{-(2k+1)})\bigr]
  \;=\;
  (q^2 + 1 + q^{-2})\,f_{2j+1}^2\,f_{2k+1}^2.
$$

Whenever $R$ is strict linearly ordered with $q > 1$, this commutator determinant is strictly positive across all $(2j + 1, 2k + 1) \in \{3, 5, 7\}^2$, and it is strictly increasing in $q$: for $1 < q_1 < q_2$ its value at $q_1$ is strictly smaller than its value at $q_2$. Furthermore, for $q > 1$ and third-generation scalars $c_u, c_d > 0$, the block operators $M_u := \rho(\sigma_0)^3 \oplus c_u$ and $M_d := \rho(\sigma_1^{-1})^2 \oplus c_d$ on $R^3$ do not commute and break the shared-word determinant-square lock: $\det\nolimits_3 M_u\cdot\det\nolimits_3 M_d = -c_u c_d < 0$.

2. *Orthogonal reality vanishing and coboundary rephasing invariance.* Over any commutative ring $R$, every purely real $3 \times 3$ mixing operator $V \in \mathrm{End}_R(R^3)$ has vanishing Jarlskog plaquette imaginary part $\mathrm{Im}(V_{12}V_{23}V_{13}^* V_{22}^*) = 0$ \cite{cabibbo1963, kobayashi-maskawa1973, jarlskog1985}, and every pair of real symmetric $3 \times 3$ mass-squared operators $(H_u, H_d)$ satisfies $\det\nolimits_3[H_u, H_d] = 0$. In the Gaussian ring $R[i] = R[T]/(T^2 + 1)$, for diagonal $H_d = \mathrm{diag}(d_1, d_2, d_3)$ and Hermitian $H_u$ with off-diagonal entries $(h_{12}, h_{23}, h_{13})$,

$$
  \det\nolimits_3[H_u, H_d]
  \;=\;
  -2i\,(d_2 - d_1)(d_3 - d_2)(d_3 - d_1)\,\mathrm{Im}\bigl(h_{12}\,h_{23}\,h_{13}^*\bigr),
$$

which vanishes under any diagonal coboundary phase rephasing $h_{rs}' = \eta_r a_{rs}\eta_s^*$ ($a_{rs} \in R$, $|\eta_r|^2 = 1$).

3. *Bring $R[\zeta_5]$ pentagon plaquette holonomy.* In the cyclotomic ring $R[\zeta_5] := R[\zeta]/(1 + \zeta + \zeta^2 + \zeta^3 + \zeta^4)$ of Bring's five-fold cyclic homology symmetry \cite{edge1978, braden-disney-hogg-2022} with conjugation $\overline{\zeta_5^r} = \zeta_5^{5 - r}$, the odd generation triple $\{3, 5, 7\}$ maps modulo $5$ to $(\zeta_5^3, \zeta_5^5, \zeta_5^7) = (\zeta_5^3, 1, \zeta_5^2 = \overline{\zeta_5^3})$, with $\zeta_5^r - \overline{\zeta_5^r} \neq 0$ for every nontrivial flux $r \in \{1, 2, 3, 4\}$ over nontrivial $R$. Over any strict linearly ordered ring $R$ with $q > 1$, distinct ordered eigenvalues $d_1 < d_2 < d_3$, and Bring pentagon coordinates $(c_5, s_5) \in R^2$ ($c_5^2 + s_5^2 = 1$, $4c_5^2 + 2c_5 - 1 = 0$, $s_5 > 0$), twisting the $\{3, 5, 7\}$ Specht couplings $(f_3, f_5, f_7)$ by $(c_5 + i s_5)$ yields strictly non-zero Jarlskog commutator determinant:

$$
  \mathrm{Im}\!\bigl(\det\nolimits_3[H_u, H_d]\bigr)
  \;=\;
  -2\,(d_2 - d_1)(d_3 - d_2)(d_3 - d_1)\,f_3\,f_5\,f_7\,s_5 \;<\; 0.
$$

Let $R$ be a commutative ring with first-order jet ring $R[\varepsilon]/(\varepsilon^2) = \{(x, dx) \mid x, dx \in R\}$, let $q \in R^\times$ be an invertible :refterm[aether deformation parameter]{#aether-parameter} ([Aether Deformation Parameter](#def:aether-parameter)) in a :refterm[quantum observable universe]{#quantum-observable-universe} ([Quantum Observable Universe](#def:quantum-observable-universe)), write $h := q - q^{-1} \in R$, and let $z \in R$ satisfy the canonical :refterm[Hecke normal form]{#hecke-normal-form} ([Hecke normal form in $H_n(q)$](#def:hecke-normal-form)) Ocneanu--Markov weight equation $z(q^2 + 1) = q^3$ \cite{wenzl1988}. Let $\mathrm{Mat}_2(R)$ denote the associative $2 \times 2$ ring over $R$ with trace $\mathrm{tr}\bigl(\begin{smallmatrix}a_{11} & a_{12} \\ a_{21} & a_{22}\end{smallmatrix}\bigr) := a_{11} + a_{22}$ and determinant $\det\bigl(\begin{smallmatrix}a_{11} & a_{12} \\ a_{21} & a_{22}\end{smallmatrix}\bigr) := a_{11}a_{22} - a_{12}a_{21}$, and let $H_3(R, h)$ denote the six-basis three-strand Iwahori--Hecke algebra on $\{1, \sigma_1, \sigma_2, T_{s_1 s_2}, T_{s_2 s_1}, T_{s_1 s_2 s_1}\}$ ($\sigma_i^2 = 1 + h\sigma_i$, $\sigma_1\sigma_2\sigma_1 = \sigma_2\sigma_1\sigma_2$, $\sigma_2^{-1} = \sigma_2 - h\cdot 1$) equipped with one-dimensional characters $\chi_{(3)}$ ($\sigma_i \mapsto q$) and $\chi_{(1,1,1)}$ ($\sigma_i \mapsto -q^{-1}$), two-dimensional representation $\rho_{(2,1)} : H_3(R, h) \to \mathrm{Mat}_2(R)$ given by $\sigma_1 \mapsto \bigl(\begin{smallmatrix}-q^{-1} & 1 \\ 0 & q\end{smallmatrix}\bigr)$ and $\sigma_2 \mapsto \bigl(\begin{smallmatrix}q & 0 \\ 1 & -q^{-1}\end{smallmatrix}\bigr)$ with character $\chi_{(2,1)}(x) := \mathrm{tr}\bigl(\rho_{(2,1)}(x)\bigr)$ \cite{hoefsmit1974}, three-strand Markov functional $\mathrm{tr}_{M,3}(z, h; x) := c_1 + z(c_{s_1} + c_{s_2}) + z^2(c_{s_1 s_2} + c_{s_2 s_1}) + z(1 + h z)c_{s_1 s_2 s_1}$, and Borromean core word $V^3 := (\sigma_1\sigma_2^{-1})^3$:

1. *Two-dimensional $(2,1)$ Type-B reflection defect trace, annular blob spectral gap, and unit $\mathbb{Z}/3\mathbb{Z}$ equipartition.* Define the $(2,1)$ Type-B boundary reflection operator $T_0 := \mathrm{diag}(q^2, 1) \in \mathrm{Mat}_2(R)$ with inverse $T_0^{-1} := \mathrm{diag}(q^{-2}, 1)$ and reflection defect trace $\Delta_B(q^{-1}) := (1 - q^{-2}) + (1 - 1) \in R$ \cite{martin-saleur1994,ariki1996}. Then $(T_0 - q^2 I_2)(T_0 - I_2) = 0$, $\det T_0 = q^2$, $\mathrm{tr}(I_2 - T_0^{-1}) = 1 - q^{-2}$, $\Delta_B(q^{-1}) = q^{-1} h$, and $(q^2 + 1)\,\mathrm{tr}(I_2 - T_0^{-1}) = q^2 - q^{-2}$; moreover, for any $\delta k_R^{(0)}, \delta k_G^{(0)}, \delta k_B^{(0)} \in R$ satisfying $\delta k_G^{(0)} = \delta k_R^{(0)}$, $\delta k_B^{(0)} = \delta k_R^{(0)}$, and $\delta k_R^{(0)} + \delta k_G^{(0)} + \delta k_B^{(0)} + \Delta_B(q^{-1}) = 0$, one has $3\,\delta k_R^{(0)} = -(1 - q^{-2})$.
2. *Pure-$(2,1)$ Borromean core localization and canonical $\mathrm{SL}_2$ Wedderburn projection in $H_3(R, h)$.* Both one-dimensional characters annihilate $V^3 - 1$, the two-dimensional $(2,1)$ character evaluates to $-h^4(h^2 + 3)$, and at $z(q^2 + 1) = q^3$ the antisymmetric $(1,1,1)$ Wedderburn weight vanishes across every $x \in H_3(R, h)$, isolating $\mathrm{tr}_{M,3}(z, h; V^3 - 1)$ strictly on the $(2,1)$ sector:
$$
\begin{aligned}
\chi_{(3)}(V^3 - 1) &= 0, \qquad \chi_{(1,1,1)}(V^3 - 1) = 0, \qquad \chi_{(2,1)}(V^3 - 1) = -h^4(h^2 + 3), \\
(q^2 + 1)^2\,\mathrm{tr}_{M,3}(z, h; x) &= (q^4 + 1)\,\chi_{(3)}(x) + q^2\,\chi_{(2,1)}(x) \quad (\forall\,x \in H_3(R, h)), \\
(q^2 + 1)^2\,\mathrm{tr}_{M,3}(z, h; V^3 - 1) &= q^2\,\chi_{(2,1)}(V^3 - 1).
\end{aligned}
$$
3. *Four-strand Type-B Markov factorization and $\mathbb{Z}/3\mathbb{Z}$ color-singlet Borromean equipartition.* The boundary Markov factor $h z = \mathrm{tr}_M(D_1 - 1)$ satisfies $(q^2 + 1)(h z) = q^4\,\mathrm{tr}(I_2 - T_0^{-1})$, and for any $\Lambda_{\mathrm{Bor}}, \delta k_R, \delta k_G, \delta k_B \in R$ satisfying $\delta k_G = \delta k_R$, $\delta k_B = \delta k_R$, and $\delta k_R + \delta k_G + \delta k_B + (h z)\,\mathrm{tr}_{M,3}(z, h; V^3 - 1)\,\Lambda_{\mathrm{Bor}} = 0$, one has
$$
\begin{aligned}
q^2(q^2 + 1)^3\bigl((h z)\,\mathrm{tr}_{M,3}(z, h; V^3 - 1)\bigr) &= \bigl(q^2\,\mathrm{tr}(I_2 - T_0^{-1})\bigr)\bigl(q^6\,\chi_{(2,1)}(V^3 - 1)\bigr), \\
3\,\delta k_R &= -\bigl(h^5 z(z^2 - h z - 1)\bigr)\Lambda_{\mathrm{Bor}}, \\
q^2(q^2 + 1)^3(3\,\delta k_R) &= (q^2 - 1)^5(q^4 + q^2 + 1)\,\Lambda_{\mathrm{Bor}}.
\end{aligned}
$$
4. *Homogeneous pole-order-one cancellation, first-order jet Euler pole-order-two promotion, and cleared Koide tangent propagation.* For any $a, b, \xi, d\xi, s_e, s_\mu, ds_\mu, s_\tau, ds_\tau \in R$ satisfying $\bigl((q, 1) - 1\bigr)(\xi, d\xi) = (q, 1)$ in $R[\varepsilon]/(\varepsilon^2)$ and $P_{\mathrm{Koide}}\bigl((s_e, 0), (s_\mu, ds_\mu), (s_\tau, ds_\tau)\bigr) = 0$ where $P_{\mathrm{Koide}}(s_e, s_\mu, s_\tau) := s_\tau^2 - 4(s_e + s_\mu)s_\tau + (s_e^2 - 4 s_e s_\mu + s_\mu^2)$ \cite{koide1983prd}, one has
$$
\begin{aligned}
(a\,\xi)\,b &= (b\,\xi)\,a, \qquad (q - 1)^2(\xi - q\,d\xi) = q^2, \\
3(s_e^2 + s_\mu^2 + s_\tau^2) - 2(s_e + s_\mu + s_\tau)^2 &= P_{\mathrm{Koide}}(s_e, s_\mu, s_\tau), \\
\bigl(2 s_\tau - 4(s_e + s_\mu)\bigr)\,ds_\tau &= \bigl(4(s_e + s_\tau) - 2 s_\mu\bigr)\,ds_\mu.
\end{aligned}
$$

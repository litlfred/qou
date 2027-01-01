Let $R$ be a commutative ring in a :refterm[quantum observable universe]{#meqou-foundations:quantum-observable-universe} ([Quantum Observable Universe](#meqou-foundations:def:quantum-observable-universe)) with [aether deformation parameter](#meqou-foundations:def:aether-parameter):

1. *Two-stage projective threshold matching.* For any unified inverse coupling $u_U \in R$, ultraviolet and infrared one-loop slope pairs $(b_{1,\mathrm{UV}}, b_{2,\mathrm{UV}}), (b_{1,\mathrm{IR}}, b_{2,\mathrm{IR}}) \in R^2$, and logarithmic intervals $L_{\mathrm{UV}}, L_{\mathrm{IR}} \in R$, define the evolved couplings $u_i := u_U + b_{i,\mathrm{UV}} L_{\mathrm{UV}} + b_{i,\mathrm{IR}} L_{\mathrm{IR}}$ ($i \in \{1, 2\}$) and the projective Weinberg numerator and denominator $\mathcal{N}_W := 3 u_2$, $\mathcal{D}_W := 5 u_1 + 3 u_2$ \cite{amaldi-deboer-furstenau1991}. Then
$$
8\,\mathcal{N}_W - 3\,\mathcal{D}_W = -15\Bigl((b_{1,\mathrm{UV}} - b_{2,\mathrm{UV}}) L_{\mathrm{UV}} + (b_{1,\mathrm{IR}} - b_{2,\mathrm{IR}}) L_{\mathrm{IR}}\Bigr),
$$
cancelling $u_U$ identically over $R$ and superseding the single-projector form of [the categorical Weinberg-angle conjecture](#meqou-standard-model:conj:weinberg-angle-categorical).
2. *Left--Right braided parity hypercharge embedding and thirty-fold cleared beta polynomials.* Under the $\mathrm{SU}(2)_L \times \mathrm{SU}(2)_R \times \mathrm{U}(1)_{B-L}$ hypercharge embedding \cite{pati-salam1974,senjanovic-mohapatra1975,mohapatra-senjanovic1980} with $q \leftrightarrow q^{-1}$ bar-parity ($B_{2R} = B_{2L}$), define for any $N_g, N_H, N_\Phi, N_\chi, N_\Delta \in R$ the integer-coefficient polynomials
$$
\begin{aligned}
B_1^{\mathrm{SM}}(N_g, N_H) &:= 40 N_g + 3 N_H, & B_2^{\mathrm{SM}}(N_g, N_H) &:= 40 N_g - 220 + 5 N_H, & B_3^{\mathrm{SM}}(N_g) &:= 40 N_g - 330, \\
B_{BL}^{\mathrm{LR}}(N_g, N_\chi, N_\Delta) &:= 40 N_g + 15 N_\chi + 90 N_\Delta, & B_2^{\mathrm{LR}}(N_g, N_\Phi, N_\chi, N_\Delta) &:= 40 N_g - 220 + 10 N_\Phi + 5 N_\chi + 20 N_\Delta,
\end{aligned}
$$
and $B_1^{\mathrm{LR}}(N_g, N_\Phi, N_\chi, N_\Delta) := 40 N_g - 132 + 6 N_\Phi + 9 N_\chi + 48 N_\Delta$. Then over $R$:
$$
5\,B_1^{\mathrm{LR}} = 3\,B_2^{\mathrm{LR}} + 2\,B_{BL}^{\mathrm{LR}}, \qquad B_1^{\mathrm{LR}} - B_2^{\mathrm{LR}} = 88 - 4 N_\Phi + 4 N_\chi + 28 N_\Delta, \qquad B_1^{\mathrm{SM}} - B_2^{\mathrm{SM}} = 220 - 2 N_H,
$$
cancelling the generation multiplicity $N_g$ identically.
3. *Two-stage minimal-SM coupling-triangle shift law.* For any $u_U, N_g, N_\Phi, N_\chi, N_\Delta, t_{\mathrm{UV}}, N_H, t_{\mathrm{IR}} \in R$, the minimal-SM linear form $\mathcal{T}_{\mathrm{SM1}}(u_1, u_2, u_3) := 115 u_1 - 333 u_2 + 218 u_3$ \cite{amaldi-deboer-furstenau1991} evaluated on $u_i = u_U + B_i^{\mathrm{LR}} t_{\mathrm{UV}} + B_i^{\mathrm{SM}} t_{\mathrm{IR}}$ ($i \in \{1, 2, 3\}$) satisfies
$$
\mathcal{T}_{\mathrm{SM1}}(u_1, u_2, u_3) = -\bigl(13860 + 2640 N_\Phi + 630 N_\chi + 1140 N_\Delta\bigr)\,t_{\mathrm{UV}} - 1320(N_H - 1)\,t_{\mathrm{IR}}.
$$
4. *Fixed-$\mathcal{F}t$ free-neutron axial rate discriminator.* For cleared superallowed $0^+ \to 0^+$ Fermi rate $\Gamma_{00}(K, v, \rho_V) := 2 K v \rho_V$ and free-neutron decay rate $\Gamma_n(K, f_C, v, \rho_{\mathrm{out}}, \rho_V, \lambda) := K f_C v \rho_{\mathrm{out}} \rho_V (1 + 3\lambda^2)$ \cite{hardy-towner2020}, every $K, f_C, v, \rho_{\mathrm{out}}, \rho_V, \lambda_1, \lambda_2 \in R$ satisfies
$$
2\bigl(\Gamma_n(K, f_C, v, \rho_{\mathrm{out}}, \rho_V, \lambda_1) - \Gamma_n(K, f_C, v, \rho_{\mathrm{out}}, \rho_V, \lambda_2)\bigr) = 3 f_C \rho_{\mathrm{out}}\,\Gamma_{00}(K, v, \rho_V)\,(\lambda_1^2 - \lambda_2^2),
$$
isolating the axial spin--isospin coupling of [the one-body magnetic--axial closure criterion](#meqou-standard-model:prop:magnetic-axial-joint-closure) independently of $v = |V_{ud}|^2$ and $\rho_V = 1 + \Delta_R^V$.

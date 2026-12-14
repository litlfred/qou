**Clause 1 (Stage $T_0$).** By the right counit axiom $\Delta \mathbin{\gg} (\mathcal{A} \mathbin{\triangleleft} \varepsilon) = \rho_{\mathcal{A}}^{-1}$,
$$
  X_\varepsilon
  = \Delta \mathbin{\gg} (\mathcal{A} \mathbin{\triangleleft} \varepsilon) \mathbin{\gg} \rho_{\mathcal{A}}
  = \rho_{\mathcal{A}}^{-1} \mathbin{\gg} \rho_{\mathcal{A}}
  = \mathrm{id}_{\mathcal{A}}.
$$
For $X_\varphi \mathbin{\gg} X_\psi$, naturality of the right unitor gives $\rho_{\mathcal{A}} \mathbin{\gg} \Delta = (\Delta \mathbin{\triangleright} \mathbb{I}) \mathbin{\gg} \rho_{\mathcal{A} \otimes \mathcal{A}}$, and the monoidal exchange law gives $(\mathcal{A} \mathbin{\triangleleft} \varphi) \mathbin{\gg} (\Delta \mathbin{\triangleright} \mathbb{I}) = (\Delta \mathbin{\triangleright} \mathcal{A}) \mathbin{\gg} \bigl((\mathcal{A} \otimes \mathcal{A}) \mathbin{\triangleleft} \varphi\bigr)$. Rewriting $\Delta \mathbin{\gg} (\Delta \mathbin{\triangleright} \mathcal{A}) = \Delta \mathbin{\gg} (\mathcal{A} \mathbin{\triangleleft} \Delta) \mathbin{\gg} \alpha_{\mathcal{A},\mathcal{A},\mathcal{A}}^{-1}$ via coassociativity, pushing $\varphi$ past $\alpha^{-1}$ by inverse associator naturality, collapsing $\alpha_{\mathcal{A},\mathcal{A},\mathbb{I}}^{-1} \mathbin{\gg} \rho_{\mathcal{A} \otimes \mathcal{A}} = \mathcal{A} \mathbin{\triangleleft} \rho_{\mathcal{A}}$ by the tensor right-unitor triangle identity, and applying right-unitor naturality to $\rho_{\mathcal{A}} \mathbin{\gg} \psi = (\psi \mathbin{\triangleright} \mathbb{I}) \mathbin{\gg} \rho_{\mathbb{I}}$ together with $(\mathcal{A} \mathbin{\triangleleft} \varphi) \mathbin{\gg} (\psi \mathbin{\triangleright} \mathbb{I}) = \psi \otimes \varphi$ yields
$$
  X_\varphi \mathbin{\gg} X_\psi
  = \Delta \mathbin{\gg} \bigl(\mathcal{A} \mathbin{\triangleleft} (\Delta \mathbin{\gg} (\psi \otimes \varphi) \mathbin{\gg} \rho_{\mathbb{I}})\bigr) \mathbin{\gg} \rho_{\mathcal{A}}
  = X_{\psi \star \varphi}.
$$
For $\eta^*$, antipode preservation of the unit $\eta \mathbin{\gg} S = \eta$ and the left unit law $(\eta \mathbin{\triangleright} \mathcal{A}) \mathbin{\gg} \mu = \lambda_{\mathcal{A}}$ reduce $\eta^*$ to $\lambda_{\mathcal{A}}^{-1} \mathbin{\gg} \lambda_{\mathcal{A}} \mathbin{\gg} \int_{\mathcal{A}} = \int_{\mathcal{A}}$. For convolution naturality, coaction naturality $f_0 \mathbin{\gg} \delta_{Y_0} = \delta_{X_0} \mathbin{\gg} (\mathcal{A} \mathbin{\triangleleft} f_0)$ gives $(\mathcal{A} \mathbin{\triangleleft} f_0) \mathbin{\gg} (\mathcal{A} \mathbin{\triangleleft} \delta_{Y_0}) = (\mathcal{A} \mathbin{\triangleleft} \delta_{X_0}) \mathbin{\gg} \bigl(\mathcal{A} \mathbin{\triangleleft} (\mathcal{A} \mathbin{\triangleleft} f_0)\bigr)$; sliding $f_0$ across $\alpha_{\mathcal{A},\mathcal{A},-}^{-1}$, across $\mathrm{ev}_{\mathcal{A}} \mathbin{\triangleright} -$ by monoidal exchange, and across $\lambda_-$ by left-unitor naturality yields $(\mathcal{A} \mathbin{\triangleleft} f_0) \mathbin{\gg} \triangleright_{Y_0} = \triangleright_{X_0} \mathbin{\gg} f_0$.

**Clause 2 (Stage $T_1$).** On objects, $\pi_\tau$ is the identity and $\bar{\tau}(X) = \tau(X)$; on each morphism $f \colon X \to Y$, $\pi_\tau(f) = [f]_{\sim_\tau}$ and $\bar{\tau}([f]_{\sim_\tau}) = \tau(f)$ is well-defined by definition of $\sim_\tau$ and injective on quotient equivalence classes, so $\pi_\tau \mathbin{\gg} \bar{\tau} = \tau$ identically as functors. For any monoidal tensor congruence $\mathcal{K}$, the quotient functor $Q_{\mathcal{K}}$ maps $\mathcal{K}$-congruent parallel morphisms to equal morphisms; hence $(\beta_{T, X_0} \mathbin{\gg} \beta_{X_0, T}) \sim_{\mathcal{K}} \mathrm{id}_{T \otimes X_0}$ projects directly to $Q_{\mathcal{K}}(\beta_{T, X_0} \mathbin{\gg} \beta_{X_0, T}) = Q_{\mathcal{K}}(\mathrm{id}_{T \otimes X_0}) = \mathrm{id}_{Q_{\mathcal{K}}(T \otimes X_0)}$.

**Clause 3 (Stage $T_2$).** Suppose toward a contradiction that some family of isomorphisms $\mu_{X,Y} \colon \omega(X) \otimes \omega(Y) \xrightarrow{\sim} \omega(X \otimes Y)$ satisfies $\mu_{X,Y} \mathbin{\gg} \omega(\beta_{X,Y}) = \beta^{\mathbf{E}}_{\omega(X), \omega(Y)} \mathbin{\gg} \mu_{Y,X}$ for all $X, Y \in \mathbf{D}_R$. Setting $X = Y = V$ and composing the square with itself gives
$$
  \mu_{V,V} \mathbin{\gg} \omega(\beta_{V,V} \mathbin{\gg} \beta_{V,V})
  = \beta^{\mathbf{E}}_{\omega(V),\omega(V)} \mathbin{\gg} \beta^{\mathbf{E}}_{\omega(V),\omega(V)} \mathbin{\gg} \mu_{V,V}
  = \mathrm{id}_{\omega(V) \otimes \omega(V)} \mathbin{\gg} \mu_{V,V}
  = \mu_{V,V} \mathbin{\gg} \omega(\mathrm{id}_{V \otimes V})
$$
because $\mathbf{E}$ is symmetric monoidal. Cancelling the isomorphism $\mu_{V,V}$ on the left gives $\omega(\beta_{V,V} \mathbin{\gg} \beta_{V,V}) = \omega(\mathrm{id}_{V \otimes V})$, and faithfulness of $\omega$ forces $\beta_{V,V} \mathbin{\gg} \beta_{V,V} = \mathrm{id}_{V \otimes V}$, contradicting $\beta_{V,V} \mathbin{\gg} \beta_{V,V} \neq \mathrm{id}_{V \otimes V}$.

In the $R$-module $\mathrm{Hom}_{\mathbf{D}_R}(V_0, V_1)$, $q^{-1} + \hbar_q = q^{-1} + (1 - q^{-1}) = 1$ in $R$, so $q^{-1} \cdot (g_H + g_V) + \hbar_q \cdot g_V = q^{-1} \cdot g_H + (q^{-1} + \hbar_q) \cdot g_V = q^{-1} \cdot g_H + g_V$. On the binary biproduct $V_0 \oplus V_1$ with injections $\iota_1, \iota_2$ and projections $\pi_1, \pi_2$ satisfying $\iota_i \mathbin{\gg} \pi_j = \delta_{ij}$, testing $D_{\mathrm{odd}} \mathbin{\gg} D_{\mathrm{odd}}$ on the four biproduct matrix blocks $\iota_i \mathbin{\gg} (D_{\mathrm{odd}} \mathbin{\gg} D_{\mathrm{odd}}) \mathbin{\gg} \pi_j$ eliminates the off-diagonal blocks ($\iota_1 \mathbin{\gg} \pi_2 = 0$ and $\iota_2 \mathbin{\gg} \pi_1 = 0$) and leaves $g_H \mathbin{\gg} x_-$ on $(1,1)$ and $x_- \mathbin{\gg} g_H$ on $(2,2)$, proving $D_{\mathrm{odd}} \mathbin{\gg} D_{\mathrm{odd}} = (g_H \mathbin{\gg} x_-) \oplus (x_- \mathbin{\gg} g_H)$. Finally, setting $\sigma := \beta_{\Omega_1, \Omega_1}$ and $I := \mathrm{id}_{\Omega_1 \otimes \Omega_1}$ in $\mathrm{End}_{\mathbf{D}_R}(\Omega_1 \otimes \Omega_1)$ and substituting $\sigma \mathbin{\gg} \sigma = (q - q^{-1}) \cdot \sigma + I$ together with $q \cdot q^{-1} = 1$ gives
$$
  (q \cdot I - \sigma) \mathbin{\gg} (q \cdot I - \sigma)
  = q^2 \cdot I - 2q \cdot \sigma + (q - q^{-1}) \cdot \sigma + I
  = (q^2 + 1) \cdot I - (q + q^{-1}) \cdot \sigma
  = (q + q^{-1}) \cdot (q \cdot I - \sigma)
$$
since $(q + q^{-1}) q = q^2 + q \cdot q^{-1} = q^2 + 1$. Multiplying by $([2]_q^{-1})^2$ and using $(q + q^{-1}) \cdot [2]_q^{-1} = 1$ yields $P_{\wedge_q} \mathbin{\gg} P_{\wedge_q} = P_{\wedge_q}$, while
$$
  \sigma \mathbin{\gg} (q \cdot I - \sigma)
  = q \cdot \sigma - (q - q^{-1}) \cdot \sigma - I
  = q^{-1} \cdot \sigma - (q^{-1} q) \cdot I
  = (-q^{-1}) \cdot (q \cdot I - \sigma)
$$
multiplied by $[2]_q^{-1}$ yields $\beta_{\Omega_1, \Omega_1} \mathbin{\gg} P_{\wedge_q} = (-q^{-1}) \cdot P_{\wedge_q}$.

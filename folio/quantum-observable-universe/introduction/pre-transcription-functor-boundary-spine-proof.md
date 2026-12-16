**Clause 1 (Stage $T_0$).** By the right counit axiom $(\mathrm{id}_{\mathcal{A}} \otimes \varepsilon) \circ \Delta = \rho_{\mathcal{A}}^{-1}$,
$$
  X_\varepsilon
  = \rho_{\mathcal{A}} \circ (\mathrm{id}_{\mathcal{A}} \otimes \varepsilon) \circ \Delta
  = \rho_{\mathcal{A}} \circ \rho_{\mathcal{A}}^{-1}
  = \mathrm{id}_{\mathcal{A}}.
$$
For $X_\psi \circ X_\varphi$, naturality of the right unitor gives $\Delta \circ \rho_{\mathcal{A}} = \rho_{\mathcal{A} \otimes \mathcal{A}} \circ (\Delta \otimes \mathrm{id}_{\mathbb{I}})$, and the monoidal exchange law gives $(\Delta \otimes \mathrm{id}_{\mathbb{I}}) \circ (\mathrm{id}_{\mathcal{A}} \otimes \varphi) = (\mathrm{id}_{\mathcal{A} \otimes \mathcal{A}} \otimes \varphi) \circ (\Delta \otimes \mathrm{id}_{\mathcal{A}})$. Rewriting $(\Delta \otimes \mathrm{id}_{\mathcal{A}}) \circ \Delta = \alpha_{\mathcal{A},\mathcal{A},\mathcal{A}}^{-1} \circ (\mathrm{id}_{\mathcal{A}} \otimes \Delta) \circ \Delta$ via coassociativity, pushing $\varphi$ past $\alpha^{-1}$ by inverse associator naturality, collapsing $\rho_{\mathcal{A} \otimes \mathcal{A}} \circ \alpha_{\mathcal{A},\mathcal{A},\mathbb{I}}^{-1} = \mathrm{id}_{\mathcal{A}} \otimes \rho_{\mathcal{A}}$ by the tensor right-unitor triangle identity, and applying right-unitor naturality to $\psi \circ \rho_{\mathcal{A}} = \rho_{\mathbb{I}} \circ (\psi \otimes \mathrm{id}_{\mathbb{I}})$ together with $(\psi \otimes \mathrm{id}_{\mathbb{I}}) \circ (\mathrm{id}_{\mathcal{A}} \otimes \varphi) = \psi \otimes \varphi$ yields
$$
  X_\psi \circ X_\varphi
  = \rho_{\mathcal{A}} \circ \bigl(\mathrm{id}_{\mathcal{A}} \otimes (\rho_{\mathbb{I}} \circ (\psi \otimes \varphi) \circ \Delta)\bigr) \circ \Delta
  = X_{\psi \star \varphi}.
$$
For $\eta^*$, antipode preservation of the unit $S \circ \eta = \eta$ and the left unit law $\mu \circ (\eta \otimes \mathrm{id}_{\mathcal{A}}) = \lambda_{\mathcal{A}}$ reduce $\eta^*$ to $\int_{\mathcal{A}} \circ \lambda_{\mathcal{A}} \circ \lambda_{\mathcal{A}}^{-1} = \int_{\mathcal{A}}$. For convolution naturality, coaction naturality $\delta_{Y_0} \circ f_0 = (\mathrm{id}_{\mathcal{A}} \otimes f_0) \circ \delta_{X_0}$ gives $(\mathrm{id}_{\mathcal{A}} \otimes \delta_{Y_0}) \circ (\mathrm{id}_{\mathcal{A}} \otimes f_0) = \bigl(\mathrm{id}_{\mathcal{A}} \otimes (\mathrm{id}_{\mathcal{A}} \otimes f_0)\bigr) \circ (\mathrm{id}_{\mathcal{A}} \otimes \delta_{X_0})$; sliding $f_0$ across $\alpha_{\mathcal{A},\mathcal{A},-}^{-1}$, across $\mathrm{ev}_{\mathcal{A}} \otimes \mathrm{id}_{-}$ by monoidal exchange, and across $\lambda_-$ by left-unitor naturality yields $\triangleright_{Y_0} \circ (\mathrm{id}_{\mathcal{A}} \otimes f_0) = f_0 \circ \triangleright_{X_0}$.

**Clause 2 (Stage $T_1$).** On objects, $\pi_\tau$ is the identity and $\bar{\tau}(X) = \tau(X)$; on each morphism $f \colon X \to Y$, $\pi_\tau(f) = [f]_{\sim_\tau}$ and $\bar{\tau}([f]_{\sim_\tau}) = \tau(f)$ is well-defined by definition of $\sim_\tau$ and injective on quotient equivalence classes, so $\bar{\tau} \circ \pi_\tau = \tau$ identically as functors. For any monoidal tensor congruence $\mathcal{K}$, the quotient functor $Q_{\mathcal{K}}$ maps $\mathcal{K}$-congruent parallel morphisms to equal morphisms; hence $(\beta_{X_0, T} \circ \beta_{T, X_0}) \sim_{\mathcal{K}} \mathrm{id}_{T \otimes X_0}$ projects directly to $Q_{\mathcal{K}}(\beta_{X_0, T} \circ \beta_{T, X_0}) = Q_{\mathcal{K}}(\mathrm{id}_{T \otimes X_0}) = \mathrm{id}_{Q_{\mathcal{K}}(T \otimes X_0)}$.

**Clause 3 (Stage $T_2$).** Suppose toward a contradiction that some family of isomorphisms $\mu_{X,Y} \colon \omega(X) \otimes \omega(Y) \xrightarrow{\sim} \omega(X \otimes Y)$ satisfies $\omega(\beta_{X,Y}) \circ \mu_{X,Y} = \mu_{Y,X} \circ \beta^{\mathbf{E}}_{\omega(X), \omega(Y)}$ for all $X, Y \in \mathbf{D}_R$. Setting $X = Y = V$ and composing the square with itself gives
$$
  \omega(\beta_{V,V} \circ \beta_{V,V}) \circ \mu_{V,V}
  = \mu_{V,V} \circ \beta^{\mathbf{E}}_{\omega(V),\omega(V)} \circ \beta^{\mathbf{E}}_{\omega(V),\omega(V)}
  = \mu_{V,V} \circ \mathrm{id}_{\omega(V) \otimes \omega(V)}
  = \omega(\mathrm{id}_{V \otimes V}) \circ \mu_{V,V}
$$
because $\mathbf{E}$ is symmetric monoidal. Cancelling the isomorphism $\mu_{V,V}$ on the right gives $\omega(\beta_{V,V} \circ \beta_{V,V}) = \omega(\mathrm{id}_{V \otimes V})$, and faithfulness of $\omega$ forces $\beta_{V,V} \circ \beta_{V,V} = \mathrm{id}_{V \otimes V}$, contradicting $\beta_{V,V} \circ \beta_{V,V} \neq \mathrm{id}_{V \otimes V}$.

In the $R$-module $\mathrm{Hom}_{\mathbf{D}_R}(V_0, V_1)$, $q^{-1} + \hbar_q = q^{-1} + (1 - q^{-1}) = 1$ in $R$, so $q^{-1} \cdot (g_H + g_V) + \hbar_q \cdot g_V = q^{-1} \cdot g_H + (q^{-1} + \hbar_q) \cdot g_V = q^{-1} \cdot g_H + g_V$. On the binary biproduct $V_0 \oplus V_1$ with injections $\iota_1, \iota_2$ and projections $\pi_1, \pi_2$ satisfying $\pi_j \circ \iota_i = \delta_{ij}$, testing $D_{\mathrm{odd}} \circ D_{\mathrm{odd}}$ on the four biproduct matrix blocks $\pi_j \circ (D_{\mathrm{odd}} \circ D_{\mathrm{odd}}) \circ \iota_i$ eliminates the off-diagonal blocks ($\pi_2 \circ \iota_1 = 0$ and $\pi_1 \circ \iota_2 = 0$) and leaves $x_- \circ g_H$ on $(1,1)$ and $g_H \circ x_-$ on $(2,2)$, proving $D_{\mathrm{odd}} \circ D_{\mathrm{odd}} = (x_- \circ g_H) \oplus (g_H \circ x_-)$. Finally, setting $\sigma := \beta_{\Omega_1, \Omega_1}$ and $I := \mathrm{id}_{\Omega_1 \otimes \Omega_1}$ in $\mathrm{End}_{\mathbf{D}_R}(\Omega_1 \otimes \Omega_1)$ and substituting $\sigma \circ \sigma = (q - q^{-1}) \cdot \sigma + I$ together with $q \cdot q^{-1} = 1$ gives
$$
  (q \cdot I - \sigma) \circ (q \cdot I - \sigma)
  = q^2 \cdot I - 2q \cdot \sigma + (q - q^{-1}) \cdot \sigma + I
  = (q^2 + 1) \cdot I - (q + q^{-1}) \cdot \sigma
  = (q + q^{-1}) \cdot (q \cdot I - \sigma)
$$
since $(q + q^{-1}) q = q^2 + q \cdot q^{-1} = q^2 + 1$. Multiplying by $([2]_q^{-1})^2$ and using $(q + q^{-1}) \cdot [2]_q^{-1} = 1$ yields $P_{\wedge_q} \circ P_{\wedge_q} = P_{\wedge_q}$, while
$$
  (q \cdot I - \sigma) \circ \sigma
  = q \cdot \sigma - (q - q^{-1}) \cdot \sigma - I
  = q^{-1} \cdot \sigma - (q^{-1} q) \cdot I
  = (-q^{-1}) \cdot (q \cdot I - \sigma)
$$
multiplied by $[2]_q^{-1}$ yields $P_{\wedge_q} \circ \beta_{\Omega_1, \Omega_1} = (-q^{-1}) \cdot P_{\wedge_q}$.

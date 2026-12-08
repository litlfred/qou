*Let $R$ be a commutative ring, let $(\mathbf{C}, \otimes, \mathbb{I}, \beta)$ be a braided monoidal category equipped with an internal Hopf--Haar coordinate object $(\mathcal{A}, \mu, \eta, \Delta, \varepsilon, S, \int_{\mathcal{A}})$ and a natural frame coaction $\delta_X \colon X \to \mathcal{A} \otimes X$, let $\tau \colon \mathbf{C} \to \mathbf{D}_R$ be a functor into an $R$-linear braided monoidal category $\mathbf{D}_R$ possessing binary biproducts, and let $\omega \colon \mathbf{D}_R \to \mathbf{E}$ be a faithful $R$-linear functor into a symmetric monoidal $R$-linear category $\mathbf{E}$. Write diagrammatic composition as $u \mathbin{\gg} v := v \circ u$, left and right whiskering as $\mathcal{A} \mathbin{\triangleleft} f := \mathrm{id}_{\mathcal{A}} \otimes f$ and $g \mathbin{\triangleright} X := g \otimes \mathrm{id}_X$, and define on $(\mathbf{C}, \mathcal{A})$ the Haar evaluation pairing $\mathrm{ev}_{\mathcal{A}} := \mu \mathbin{\gg} \int_{\mathcal{A}}$, left-invariant coalgebra shifts $X_\varphi := \Delta \mathbin{\gg} (\mathcal{A} \mathbin{\triangleleft} \varphi) \mathbin{\gg} \rho_{\mathcal{A}}$, functional convolution $\psi \star \varphi := \Delta \mathbin{\gg} (\psi \otimes \varphi) \mathbin{\gg} \rho_{\mathbb{I}}$, adjoint costate sections $\psi^* := \lambda_{\mathcal{A}}^{-1} \mathbin{\gg} \bigl((\psi \mathbin{\gg} S) \mathbin{\triangleright} \mathcal{A}\bigr) \mathbin{\gg} \mu \mathbin{\gg} \int_{\mathcal{A}}$, and Haar-dual convolution actions $\triangleright_X := (\mathcal{A} \mathbin{\triangleleft} \delta_X) \mathbin{\gg} \alpha_{\mathcal{A},\mathcal{A},X}^{-1} \mathbin{\gg} (\mathrm{ev}_{\mathcal{A}} \mathbin{\triangleright} X) \mathbin{\gg} \lambda_X$. Then:*

1. **Stage $T_0$ ring-free coalgebra transport and convolution naturality.** *For all functionals $\varphi, \psi \colon \mathcal{A} \to \mathbb{I}$ and every morphism $f_0 \colon X_0 \to Y_0$ in $\mathbf{C}$,*
   $$
     X_\varepsilon = \mathrm{id}_{\mathcal{A}}, \qquad
     X_\varphi \mathbin{\gg} X_\psi = X_{\psi \star \varphi}, \qquad
     \eta^* = \int_{\mathcal{A}}, \qquad
     (\mathcal{A} \mathbin{\triangleleft} f_0) \mathbin{\gg} \triangleright_{Y_0} = \triangleright_{X_0} \mathbin{\gg} f_0.
   $$

2. **Stage $T_1$ observable quotient factorization and transparent modularization.** *Let $\mathbf{C}_\tau$ be the hom-set quotient category of $\mathbf{C}$ by $f \sim_\tau g \iff \tau(f) = \tau(g)$ with canonical projection $\pi_\tau \colon \mathbf{C} \twoheadrightarrow \mathbf{C}_\tau$ and induced faithful functor $\bar{\tau} \colon \mathbf{C}_\tau \hookrightarrow \mathbf{D}_R$, and let $\mathcal{K}$ be any monoidal tensor congruence on $\mathbf{C}$ with quotient projection $Q_{\mathcal{K}} \colon \mathbf{C} \to \mathbf{C}/\mathcal{K}$ following Bruguières \cite{bruguieres2000}, Bruguières and Virelizier \cite{bruguieres-virelizier2008}, and Bruguières and Natale \cite{bruguieres-natale2011}. Whenever an object $T \in \mathbf{C}$ has $\mathcal{K}$-transparent double braiding $(\beta_{T, X_0} \mathbin{\gg} \beta_{X_0, T}) \sim_{\mathcal{K}} \mathrm{id}_{T \otimes X_0}$,*
   $$
     \pi_\tau \mathbin{\gg} \bar{\tau} = \tau
     \qquad\text{and}\qquad
     Q_{\mathcal{K}}(\beta_{T, X_0} \mathbin{\gg} \beta_{X_0, T}) = \mathrm{id}_{Q_{\mathcal{K}}(T \otimes X_0)}.
   $$

3. **Stage $T_2$ pre-fibre chiral gerbe obstruction and categorical Dirac--Hecke identities.** *Suppose $V, V_0, V_1, \Omega_1 \in \mathbf{D}_R$ satisfy the chiral self-braiding condition $\beta_{V,V} \mathbin{\gg} \beta_{V,V} \neq \mathrm{id}_{V \otimes V}$, let $q, q^{-1}, [2]_q^{-1} \in R$ satisfy $q \cdot q^{-1} = 1$ and $(q + q^{-1}) \cdot [2]_q^{-1} = 1$ with $\hbar_q := 1 - q^{-1}$, let $g_H, g_V \colon V_0 \to V_1$ and $x_- \colon V_1 \to V_0$ be morphisms in $\mathbf{D}_R$ defining the odd biproduct Dirac endomorphism $D_{\mathrm{odd}} := \pi_2 \mathbin{\gg} x_- \mathbin{\gg} \iota_1 + \pi_1 \mathbin{\gg} g_H \mathbin{\gg} \iota_2$ on $V_0 \oplus V_1$, and suppose $\beta_{\Omega_1, \Omega_1}$ obeys the Hecke relation $\beta_{\Omega_1,\Omega_1} \mathbin{\gg} \beta_{\Omega_1,\Omega_1} = (q - q^{-1}) \cdot \beta_{\Omega_1,\Omega_1} + \mathrm{id}_{\Omega_1 \otimes \Omega_1}$ with $P_{\wedge_q} := [2]_q^{-1} \cdot (q \cdot \mathrm{id}_{\Omega_1 \otimes \Omega_1} - \beta_{\Omega_1, \Omega_1})$. Then:*
   - *for every family of natural tensor-comparison isomorphisms $\mu_{X,Y} \colon \omega(X) \otimes \omega(Y) \xrightarrow{\sim} \omega(X \otimes Y)$ in $\mathbf{E}$, $\omega$ cannot intertwine the braiding of $\mathbf{D}_R$ with the symmetric braiding of $\mathbf{E}$ (realizing the chiral gerbe fibre obstruction of Bressler, Nest, and Tsygan \cite{bressler-nest-tsygan2002a} and Bressler, Gorokhovsky, Nest, and Tsygan \cite{bressler-gorokhovsky-nest-tsygan2007,bressler-gorokhovsky-nest-tsygan2008}); and*
   - *directly inside the morphism spaces of $\mathbf{D}_R$,*
     $$
       q^{-1} \cdot (g_H + g_V) + \hbar_q \cdot g_V = q^{-1} \cdot g_H + g_V, \qquad
       D_{\mathrm{odd}} \mathbin{\gg} D_{\mathrm{odd}} = (g_H \mathbin{\gg} x_-) \oplus (x_- \mathbin{\gg} g_H),
     $$
     $$
       P_{\wedge_q} \mathbin{\gg} P_{\wedge_q} = P_{\wedge_q}, \qquad
       \beta_{\Omega_1, \Omega_1} \mathbin{\gg} P_{\wedge_q} = (-q^{-1}) \cdot P_{\wedge_q}.
     $$

By \cite[Theorem 1.4]{wenzl1988}, $H_{n+m}(q)$ is semisimple with Wedderburn decomposition:
$$
H_{n+m}(q) \;\cong\; \bigoplus_{\lambda \vdash n+m} \mathrm{End}(V_\lambda)
$$
This holds whenever $q$ is generic. In particular, it holds for every real $q > 0$.

The branching for the inclusion $H_n(q) \otimes H_m(q) \hookrightarrow H_{n+m}(q)$ on irreducibles is:
$$
\mathrm{Res}^{H_{n+m}}_{H_n \otimes H_m} V_\lambda
\;\cong\;
\bigoplus_{\substack{\mu \vdash n \\ \nu \vdash m}}
\bigl(V_\mu \boxtimes V_\nu\bigr)^{\oplus c^\lambda_{\mu,\nu}},
$$
where $c^\lambda_{\mu,\nu}$ are the Littlewood–Richardson coefficients. For generic $q$, Tits' deformation theorem gives isomorphisms $H_k(q) \cong \mathbb{C}S_k$ that carry $V_\lambda$ to the Specht module $S^\lambda$ and are compatible with the parabolic subalgebra $H_n(q) \otimes H_m(q)$, so restriction multiplicities agree with those for $S_n \times S_m \subset S_{n+m}$ \cite{geckpfeiffer2000}; for the symmetric groups the multiplicity of $S^\mu \boxtimes S^\nu$ in $\mathrm{Res}\,S^\lambda$ is $c^\lambda_{\mu,\nu}$ \cite{macdonald1995}. One chooses the branching isomorphism that respects the Hoefsmit seminormal basis on each $V_\mu \otimes V_\nu$ component.

An interface element $I \in H_{n+m}(q)$ acts on $V_\lambda$. Restricting to the $(\mu, \nu)$-isotypic component and writing the resulting endomorphism in the LR-multiplied basis defines the operator-valued matrix coefficient:
$$
A^\lambda_{\mu,\nu}(I) \;\in\; \mathrm{End}(V_\mu \otimes V_\nu)^{\oplus c^\lambda_{\mu,\nu}}.
$$

Let $P_{\mu,\nu}$ be the projection of $V_\lambda$ onto its $(\mu,\nu)$-isotypic component $W_{\mu,\nu} \cong (V_\mu \otimes V_\nu) \otimes \mathbb{C}^{c^\lambda_{\mu,\nu}}$. It is the image of a central idempotent of $H_n(q) \otimes H_m(q)$, so it commutes with $\beta_1$ and $\beta_2$, and on $W_{\mu,\nu}$ the product $\beta_1\beta_2 = \beta_2\beta_1$ acts as $\rho_\mu(\beta_1) \otimes \rho_\nu(\beta_2) \otimes \mathrm{id}$. Since $\sum P_{\mu,\nu} = \mathrm{id}$ with $P_{\mu,\nu}P_{\mu',\nu'} = 0$ for distinct pairs, the trace of any operator $X$ on $V_\lambda$ is $\sum_{\mu,\nu} \mathrm{tr}(P_{\mu,\nu} X P_{\mu,\nu})$. For $X = \rho_\lambda(\beta_1 I \beta_2)$, cyclicity of the trace gives
$$
\mathrm{tr}(P_{\mu,\nu}\,\beta_1 I \beta_2\,P_{\mu,\nu})
= \mathrm{tr}\bigl((P_{\mu,\nu} I P_{\mu,\nu})\,\beta_2\beta_1\bigr)
= \mathrm{tr}\Bigl(P_{\mu,\nu} I P_{\mu,\nu}\,\bigl(\rho_\mu(\beta_1) \otimes \rho_\nu(\beta_2) \otimes \mathrm{id}\bigr)\Bigr).
$$
The operator $\rho_\mu(\beta_1) \otimes \rho_\nu(\beta_2) \otimes \mathrm{id}$ is block diagonal for the decomposition $W_{\mu,\nu} = (V_\mu \otimes V_\nu)^{\oplus c^\lambda_{\mu,\nu}}$, so only the $c^\lambda_{\mu,\nu}$ diagonal blocks of $P_{\mu,\nu} I P_{\mu,\nu}$ contribute; these are the components of $A^\lambda_{\mu,\nu}(I)$, and the last trace is $\mathrm{tr}_{V_\mu \otimes V_\nu}\bigl(A^\lambda_{\mu,\nu}(I) \cdot (\rho_\mu(\beta_1) \otimes \rho_\nu(\beta_2))\bigr)$ summed over those blocks. Summing over $(\mu,\nu)$ yields the claimed identity. ∎

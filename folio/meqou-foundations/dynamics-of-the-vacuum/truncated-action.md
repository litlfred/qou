Let $(\mathbf{C}, A)$ be a [quantum universe](#def:quantum-universe) whose category is preadditive with biadditive $\otimes$, with $R := \mathrm{End}_{\mathbf{C}}(\emptystrand)$, and let $A_{\le 0} \subseteq A_{\le 1} \subseteq \cdots$ be finite truncations of $A$, on each of which the pairing $\int ab$ of an [invariant integral](#def:quantum-universe) has a coevaluation with the [snake identities](#def:snake-identity). Let $\Phi \in \mathrm{End}_{\mathbf{C}}(A)$ preserve the truncations: for each $J$ there is $\Phi_J \in \mathrm{End}_{\mathbf{C}}(A_{\le J})$ with $\Phi \circ \iota_J = \iota_J \circ \Phi_J$, where $\iota_J \colon A_{\le J} \to A$ is the inclusion. The **:defterm[truncated action]{#truncated-action}** of $\Phi$ at jet order $J$ is the categorical trace

$$
  \mathfrak{S}_J(\Phi) \;=\; \mathrm{ev}_{A_{\le J}} \circ \mathrm{swap} \circ (\Phi_J \otimes \mathrm{id}_{A_{\le J}^{\vee}}) \circ \mathrm{coev}_{A_{\le J}} \;\in\; R .
$$

The action of $\Phi$ on the vacuum is the sequence $\bigl(\mathfrak{S}_J(\Phi)\bigr)_{J \ge 0}$. When $A$ is itself dualizable and equal to some $A_{\le J}$, the last term is the [categorical action](#def:categorical-action) of $\Phi$.

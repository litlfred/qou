Let $\mathbf{C}$ be a braided [rigid monoidal category](#def:rigid-monoidal-category) with a pivotal structure, let $V$ be an object, and let $\rho \colon B_n \to \mathrm{Aut}(V^{\otimes n})$ be the action of the braid group in which the generator $\sigma_i$ acts by the braiding $c_{V,V}$ on strands $i$ and $i+1$ and by identities elsewhere. The :defterm[braid closure]{#braid-closure} of $\beta \in B_n$ is the closed diagram

$$
  \widehat{\beta} \;=\; \operatorname{tr}\bigl(\rho(\beta)\bigr) \;\in\; \mathrm{End}_{\mathbf{C}}(\emptystrand),
$$

the [categorical trace](#def:categorical-trace) of $\rho(\beta)$. Drawn out, the trace opens $n$ nested strand pairs from the vacuum, braids the $n$ left strands by $\beta$, and closes each braided strand with its return strand: this is Alexander's closure of $\beta$, with the blackboard framing. The same formula defines the closure $\operatorname{tr}(\rho(g))$ of an element $g$ of any group acting on an object through $\rho$.

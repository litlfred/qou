**Scope.** The two hypotheses of the statement, the level-$0$ filtration and the swap symmetry of $\Phi_{\mathrm{mass}}(\beta)$, are used as such. That the six normal-form words form a basis of $H_3(R, q)$ is the standard basis theorem for Hecke algebras of type $A$ \cite{mathas1999}. The positivity of the transient coefficients is a numerical reading and is not proved.

**Idea.** The statement has two parts that come from two different sources. The vanishing of the $\gamma$ coefficient is a matter of where the transient part lives: it is the kernel component of the [descent splitting](#prop:descent-eigenspaces), and hypothesis 1 says that this kernel avoids $\gamma$. The pairing of coefficients, one for $\sigma_0$ and $\sigma_1$ together and one for $L_+$ and $L_-$ together, is a matter of symmetry: the swap $\sigma_0 \leftrightarrow \sigma_1$ permutes the normal-form basis, and an element fixed by a permutation of a basis has equal coefficients on each orbit. The only thing to check is that the symmetry, assumed for the whole mass element, passes to its transient part; it does, because the descended part is a multiple of the identity, which the swap fixes.

**Step 1 — the swap permutes the basis.** The defining relations of $H_3(R, q)$, the quadratic relation $\sigma_i^2 = (q - q^{-1})\sigma_i + \mathbf{1}$ for $i = 0, 1$ and the braid relation $\sigma_0\sigma_1\sigma_0 = \sigma_1\sigma_0\sigma_1$, are unchanged when $\sigma_0$ and $\sigma_1$ are exchanged. So the exchange extends to an algebra automorphism $s$ with $s^2 = \mathrm{id}$. On the basis it acts by
$$
  \gamma \mapsto \gamma,\qquad \sigma_0 \leftrightarrow \sigma_1,\qquad L_+ = \sigma_0\sigma_1 \leftrightarrow \sigma_1\sigma_0 = L_-,\qquad e^- = \sigma_0\sigma_1\sigma_0 \mapsto \sigma_1\sigma_0\sigma_1 = e^-,
$$
the last by the braid relation. The orbits are $\{\gamma\}$, $\{\sigma_0, \sigma_1\}$, $\{L_+, L_-\}$ and $\{e^-\}$.

**Step 2 — the descended part is a multiple of $\gamma$.** By the [definition of the Hecke mass element](#def:hecke-mass-element), $\Phi^{\mathrm{desc}}(\beta)$ is the image of an element of $\mathrm{im}\,\hat\tau_0$ and $\Phi^{\mathrm{trans}}(\beta)$ the image of an element of $\ker\hat\tau_0$. Hypothesis 1 therefore gives $\Phi^{\mathrm{desc}}(\beta) = a_0\,\gamma$ for some $a_0 \in R$, and puts $\Phi^{\mathrm{trans}}(\beta)$ in the span of $\sigma_0, \sigma_1, L_+, L_-, e^-$. Since these six words are a basis, this already says that the $\gamma$ coefficient of the transient part is zero, which is the first half of the conclusion.

**Step 3 — the transient part is symmetric.** Step 2 is what lets the symmetry of the whole element pass to its transient part. As $s(\gamma) = \gamma$, the descended part is fixed by $s$, and by hypothesis 2 so is $\Phi_{\mathrm{mass}}(\beta)$. Hence
$$
  s\bigl(\Phi^{\mathrm{trans}}(\beta)\bigr) = s\bigl(\Phi_{\mathrm{mass}}(\beta)\bigr) - s\bigl(\Phi^{\mathrm{desc}}(\beta)\bigr) = \Phi^{\mathrm{trans}}(\beta).
$$

**Step 4 — equal coefficients on each orbit.** Write $\Phi^{\mathrm{trans}}(\beta) = c_0\sigma_0 + c_1\sigma_1 + c_+L_+ + c_-L_- + c_e e^-$. By Step 1, applying $s$ gives $c_1\sigma_0 + c_0\sigma_1 + c_-L_+ + c_+L_- + c_e e^-$, and by Step 3 this equals the original element. Comparing coefficients in the basis gives $c_0 = c_1$ and $c_+ = c_-$. Setting $a_1 = c_0$, $a_3 = c_+$ and $a_5 = c_e$ gives the displayed normal form, and adding the descended part gives $\Phi_{\mathrm{mass}}(\beta) = a_0\,\gamma + \Phi^{\mathrm{trans}}(\beta)$. ∎

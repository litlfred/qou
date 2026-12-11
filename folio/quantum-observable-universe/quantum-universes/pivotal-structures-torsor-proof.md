A pivotal structure is a natural isomorphism $\mathrm{id} \Rightarrow (-)^{**}$ compatible with $\otimes$; precomposing with an automorphism of the identity keeps it natural and invertible, and the only question each time is compatibility with $\otimes$.

*Unit.* Naturality of $\gamma$ at $\lambda_{\mathbf{1}} \colon \mathbf{1} \otimes \mathbf{1} \to \mathbf{1}$ together with $\gamma_{\mathbf{1} \otimes \mathbf{1}} = \gamma_{\mathbf{1}} \otimes \gamma_{\mathbf{1}}$ gives $\lambda_{\mathbf{1}} \circ \gamma_{\mathbf{1}} = \lambda_{\mathbf{1}} \circ (\gamma_{\mathbf{1}} \otimes \mathrm{id}) \circ \gamma_{\mathbf{1}}$ after moving the second factor through $\lambda$; cancelling the isomorphisms leaves $\gamma_{\mathbf{1}} \otimes \mathrm{id}_{\mathbf{1}} = \mathrm{id}$, and naturality of $\rho$ then gives $\gamma_{\mathbf{1}} = \mathrm{id}_{\mathbf{1}}$.

*Twisting is pivotal.* The comparison $(X \otimes Y)^{**} \cong X^{**} \otimes Y^{**}$ turns $a_{X \otimes Y}$ into $a_X \otimes a_Y$; precomposing with $\gamma_{X \otimes Y} = \gamma_X \otimes \gamma_Y$ and using functoriality of $\otimes$ turns $(a \circ \gamma)_{X \otimes Y}$ into $(a_X \circ \gamma_X) \otimes (a_Y \circ \gamma_Y)$.

*Transitivity.* Both $a$ and $a'$ split over $\otimes$ through the same comparison isomorphism, so its contribution cancels in $a^{-1}_{X \otimes Y} \circ a'_{X \otimes Y}$, which therefore splits as $(a_X^{-1} a'_X) \otimes (a_Y^{-1} a'_Y)$. Twisting $a$ by this difference returns $a'$ on the nose.

*Freeness.* The difference between $a$ and $a \circ \gamma$ is $a^{-1} \circ a \circ \gamma = \gamma$.

*Trace.* In the trace for $\gamma \cdot a$ the pivotal structure enters only as the factor $a_X \circ \gamma_X$ on the left strand, so the loop computes $\operatorname{tr}_a(f \circ \gamma_X)$, and naturality of $\gamma$ gives $f \circ \gamma_X = \gamma_X \circ f$.

*In the setting of the [truncated action](#def:truncated-action), suppose that $A_{\le J+1}$ is a biproduct $A_{\le J} \oplus G_{J+1}$ in which $\iota_{J+1}^{-1}\iota_J$ is the inclusion of the first summand, and let $\bar\Phi_{J+1} = p_G \circ \Phi_{J+1} \circ i_G \in \mathrm{End}_{\mathbf{C}}(G_{J+1})$ be the map induced on the new piece. Then $G_{J+1}$ is dualizable in the Karoubi envelope $\mathrm{Kar}(\mathbf{C})$, whose endomorphism ring of $\emptystrand$ is still $R$, and*

$$
  \mathfrak{S}_{J+1}(\Phi) \;=\; \mathfrak{S}_J(\Phi) + \mathrm{tr}\bigl(\bar\Phi_{J+1}\bigr) .
$$

*In particular the sequence $\mathfrak{S}_J(\Phi)$ is constant from $J_0$ on if and only if $\mathrm{tr}(\bar\Phi_{J+1}) = 0$ for every $J \ge J_0$; it is not independent of $J$ in general.*

**Proof.** Work in $\mathrm{Kar}(\mathbf{C})$, which is preadditive with biadditive $\otimes$, contains $\mathbf{C}$ fully faithfully and has the same $\mathrm{End}(\emptystrand) = R$, so traces computed there are the traces of $\mathbf{C}$. A summand of a dualizable object is dualizable there: if $e = i_G p_G$ is the idempotent of $G = G_{J+1}$ on $X = A_{\le J+1}$, its dual idempotent $e^{\vee}$ on $X^{\vee}$ splits in $\mathrm{Kar}(\mathbf{C})$, and its image $G^{\vee}$, with the evaluation and coevaluation of $X$ restricted along $i_G$, $p_G$ and the splitting of $e^{\vee}$, satisfies the snake identities. Because $\otimes$ is biadditive, the evaluation and coevaluation of a biproduct are the sums of those of its summands, so the trace is additive in the sense $\mathrm{tr}(f) = \mathrm{tr}(p_1 f i_1) + \mathrm{tr}(p_2 f i_2)$ for every endomorphism $f$ of $X_1 \oplus X_2$. Apply this to $f = \Phi_{J+1}$. Since $\Phi$ preserves $A_{\le J}$, the first diagonal block $p_1 \Phi_{J+1} i_1$ is $\Phi_J$, whose trace is $\mathfrak{S}_J(\Phi)$, and the second is $\bar\Phi_{J+1}$. The off-diagonal blocks do not enter the trace. $\square$

For a filtered $\Phi$ the off-diagonal block $p_1 \Phi_{J+1} i_2$ can be nonzero; it carries how $\Phi$ moves the new jet piece into the old ones, and it is invisible to every $\mathfrak{S}_J$.

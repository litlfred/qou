*Part 1.* By the Taylor identity, $S(e + g) - S(e) = \delta S_e(g) + S(g)$. If $S(g) = 0$ and every $\delta S_e(g) = 0$, the difference vanishes. Conversely, $e = 0$ gives $S(g) = S(0) = 0$, and then $\delta S_e(g) = S(e + g) - S(e) - S(g) = 0$. The characterisation is linear in $g$: $S(g + g') = S(g) + \delta S_g(g') + S(g')$ and $S(rg) = r^2 S(g)$ vanish when the conditions hold for $g$ and $g'$, and $\delta S_e$ is linear. So the invariant directions are closed under sums and scalar multiples, and contain $0$.

*Part 2.* Composition is additive in a preadditive category, so $(T + \lambda \circ D) \circ \eta = T \circ \eta + \lambda \circ (D \circ \eta) = T \circ \eta$. Hence $S_{\eta,\varepsilon}(T + \lambda \circ D) = \varepsilon(T \circ \eta)^2 = S_{\eta,\varepsilon}(T)$ for every $T$, and part 1 gives the two vanishing statements.

*Part 3.* The mate slides across the coevaluation: $(f \otimes \mathrm{id}_V) \circ \eta = (\mathrm{id}_{V^{\vee}} \otimes f^{\natural}) \circ \eta$. To see this, insert the definition of $f^{\natural}$ and use the interchange law to move $f$ onto the first coevaluation (associators suppressed):

$$
  (\mathrm{id}_{V^{\vee}} \otimes f^{\natural}) \circ \eta
  = (\mathrm{id}_{V^{\vee}} \otimes \mathrm{ev} \otimes \mathrm{id}_V) \circ \bigl(\eta \otimes ((f \otimes \mathrm{id}_V) \circ \eta)\bigr)
  = \Bigl(\bigl((\mathrm{id}_{V^{\vee}} \otimes \mathrm{ev}) \circ (\eta \otimes \mathrm{id}_{V^{\vee}})\bigr) \otimes \mathrm{id}_V\Bigr) \circ (f \otimes \mathrm{id}_V) \circ \eta .
$$

The snake identity $(\mathrm{id}_{V^{\vee}} \otimes \mathrm{ev}) \circ (\eta \otimes \mathrm{id}_{V^{\vee}}) = \mathrm{id}_{V^{\vee}}$ of the exact pairing turns the right side into $(f \otimes \mathrm{id}_V) \circ \eta$. Subtracting, $D_f \circ \eta = 0$, and part 2 applies.

*Part 4.* The snake identities are exactly the axioms of an exact pairing with evaluation $\lambda_0$ and coevaluation $\tilde\eta$. For this pairing the left mate satisfies $({}^{\natural}f \otimes \mathrm{id}_{V^{\vee}}) \circ \tilde\eta = (\mathrm{id}_V \otimes f) \circ \tilde\eta$. Naturality of the braiding moves each term of $D'_f$ past $c$: $(f \otimes \mathrm{id}_V) \circ c_{V,V^{\vee}} = c_{V,V^{\vee}} \circ (\mathrm{id}_V \otimes f)$ and $(\mathrm{id}_{V^{\vee}} \otimes {}^{\natural}f) \circ c_{V,V^{\vee}} = c_{V,V^{\vee}} \circ ({}^{\natural}f \otimes \mathrm{id}_{V^{\vee}})$. So $D'_f \circ \eta' = c_{V,V^{\vee}} \circ \bigl((\mathrm{id}_V \otimes f) - ({}^{\natural}f \otimes \mathrm{id}_{V^{\vee}})\bigr) \circ \tilde\eta = 0$, and part 2 applies. The braiding is needed because a non-degenerate Frobenius pairing supplies a coevaluation into $V \otimes V^{\vee}$, while the contraction needs one into $V^{\vee} \otimes V$.

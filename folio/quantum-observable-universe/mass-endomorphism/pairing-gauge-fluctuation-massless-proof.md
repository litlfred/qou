**Proof.** The contraction action sees a pairing only through its value on the co-pairing, $T \mapsto T \circ \eta \in \mathrm{End}(\mathbf{1})$. A pure-gauge fluctuation is built so that this value is zero, and a quadratic form cannot see a direction on which its underlying linear map vanishes.

*The gauge direction is killed by $\eta$.* The right mate $f^\vee$ is defined from $f$ by bending the $A^\vee$ strand around with $\eta$ and the evaluation, and the zigzag identities of the exact pairing then give the sliding identity $(f \otimes \mathrm{id}_A) \circ \eta = (\mathrm{id}_{A^\vee} \otimes f^\vee) \circ \eta$: a morphism on the $A^\vee$ leg of the cup can be moved to the $A$ leg as its mate. Hence

$$
  \delta_f \lambda \circ \eta \;=\; \lambda \circ \bigl( (f \otimes \mathrm{id}_A) \circ \eta - (\mathrm{id}_{A^\vee} \otimes f^\vee) \circ \eta \bigr) \;=\; 0 .
$$

*The three identities.* Write $a = \varepsilon(T \circ \eta)$ and $b = \varepsilon(\delta_f\lambda \circ \eta) = \varepsilon(0) = 0$. Then $S(\delta_f\lambda) = b^2 = 0$ and $\tfrac{\delta S}{\delta T}(\delta_f\lambda) = 2ab = 0$. Composition and $\varepsilon$ are linear, so $S(T + \delta_f\lambda) = (a + b)^2 = a^2 + 2ab + b^2$, which is the Taylor identity, and with $b = 0$ it equals $S(T)$. No division by $2$ occurs.

*The general criterion.* Let $S$ be a quadratic form on an $R$-module with polar form $D_T(g) = S(T + g) - S(T) - S(g)$, bilinear and symmetric in $(T, g)$. Translation by $g$ leaves $S$ invariant exactly when $S(g) + D_T(g) = 0$ for all $T$. At $T = 0$ the polar term vanishes, so $S(g) = 0$, and then $D_T(g) = 0$ for all $T$; the converse is immediate. If $g, g'$ both qualify, then $S(g + g') = S(g) + S(g') + D_g(g') = 0$ and $D_T(g + g') = D_T(g) + D_T(g') = 0$, and $S(rg) = r^2 S(g) = 0$, $D_T(rg) = r D_T(g) = 0$; so these directions form a submodule. Again no inverse of $2$ is used.

*The braided case.* For the Frobenius pairing, $A \dashv A^\vee$ is exact with coevaluation $\tilde\eta \colon \mathbf{1} \to A \otimes A^\vee$, and the sliding identity reads $(\mathrm{id}_A \otimes f) \circ \tilde\eta = ({}^\vee\! f \otimes \mathrm{id}_{A^\vee}) \circ \tilde\eta$. Naturality of the braiding moves each side through $\beta_{A, A^\vee}$:

$$
  (f \otimes \mathrm{id}_A) \circ \beta \circ \tilde\eta
  \;=\; \beta \circ (\mathrm{id}_A \otimes f) \circ \tilde\eta
  \;=\; \beta \circ ({}^\vee\! f \otimes \mathrm{id}_{A^\vee}) \circ \tilde\eta
  \;=\; (\mathrm{id}_{A^\vee} \otimes {}^\vee\! f) \circ \beta \circ \tilde\eta .
$$

So the co-pairing $\beta \circ \tilde\eta$ kills $\lambda \circ (f \otimes \mathrm{id}_A - \mathrm{id}_{A^\vee} \otimes {}^\vee\! f)$, and the three identities follow exactly as before. $\square$

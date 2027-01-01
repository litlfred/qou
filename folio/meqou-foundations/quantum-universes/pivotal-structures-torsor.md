Let $\mathbf{C}$ be a [rigid monoidal category](#def:rigid-monoidal-category), and write $\mathrm{Aut}^{\otimes}(\mathrm{id}_{\mathbf{C}})$ for the group of natural automorphisms $\gamma$ of the identity functor with $\gamma_{X \otimes Y} = \gamma_X \otimes \gamma_Y$. When $\mathbf{C}$ has a pivotal structure, the set of its pivotal structures is a torsor under $\mathrm{Aut}^{\otimes}(\mathrm{id}_{\mathbf{C}})$, acting by $(\gamma \cdot a)_X = a_X \circ \gamma_X$:

1. every $\gamma \in \mathrm{Aut}^{\otimes}(\mathrm{id}_{\mathbf{C}})$ is the identity on the unit, $\gamma_{\emptystrand} = \mathrm{id}_{\emptystrand}$, and $\gamma \cdot a$ is again a pivotal structure;
2. for two pivotal structures $a, a'$ the family $\gamma_X = a_X^{-1} \circ a'_X$ lies in $\mathrm{Aut}^{\otimes}(\mathrm{id}_{\mathbf{C}})$ and $\gamma \cdot a = a'$ (transitivity);
3. the element carrying $a$ to $\gamma \cdot a$ is $\gamma$ itself (freeness);
4. the [categorical trace](#def:categorical-trace) for $\gamma \cdot a$ is the trace for $a$ with $\gamma$ inserted, $\operatorname{tr}_{\gamma \cdot a}(f) = \operatorname{tr}_a(\gamma_X \circ f)$; in particular the dimensions change to $d^{\gamma \cdot a}_X = \operatorname{tr}_a(\gamma_X)$.

The set of pivotal structures may be empty; the proposition describes it when it is not. A pivotal structure is therefore a choice made on top of rigidity, and the closed-loop values $d_X$ depend on that choice through item 4.

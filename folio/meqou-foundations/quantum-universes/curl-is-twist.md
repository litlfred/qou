Let $\mathbf{C}$ be a braided [rigid monoidal category](#def:rigid-monoidal-category) with braiding $c$ and duals $X^{*}$ as in the [categorical trace](#def:categorical-trace). The *Drinfeld isomorphism* $D_X \colon X \to X^{**}$ is the comparison of two duals of $X^{*}$, namely $X$ with the evaluation $\mathrm{ev}_X \circ c_{X, X^{*}}$ and $X^{**}$ with its own evaluation. A *balancing twist* is a natural automorphism $\theta$ of the identity functor with $\theta_{\mathbf{1}} = \mathrm{id}$ and $\theta_{X \otimes Y} = c_{Y,X} \circ c_{X,Y} \circ (\theta_X \otimes \theta_Y)$. For a pivotal structure $a$, let $\kappa^{\pm}_V = \operatorname{ptr}_V(c^{\pm 1}_{V,V})$ be the two curls of the [Markov II identity](#thm:markov-moves-trace-identities).

1. **Pivotal structures are twists.** The assignment $a \mapsto \theta$, $\theta_X = D_X^{-1} \circ a_X$, is a bijection from the pivotal structures on $\mathbf{C}$ to its balancing twists. Its inverse is $\theta \mapsto D \circ \theta$.

For a pivotal structure $a$ with twist $\theta$, and every object $V$:

2. **The positive curl is the twist.** $\kappa^{+}_V = \theta_V$. Hence $\operatorname{ptr}_V(\beta \cdot c_{V,V}) = (\mathrm{id}_X \otimes \theta_V) \circ \beta$ for every $\beta \colon X \otimes V \to X \otimes V$.
3. **The negative curl.** The dual of $\kappa^{-}_V$ is the inverse twist of the dual object, $(\kappa^{-}_V)^{*} = \theta_{V^{*}}^{-1}$.
4. **The ribbon condition.** $\kappa^{-}_V = \theta_V^{-1}$ if and only if $\theta_{V^{*}} = (\theta_V)^{*}$.
5. **It is a condition.** There are a symmetric rigid category, a pivotal structure on it and an object $V$ for which $\kappa^{-}_V \neq \theta_V^{-1}$.

A category in which $\theta_{V^{*}} = (\theta_V)^{*}$ holds for every $V$ is a *ribbon category*. The notions are due to André Joyal and Ross Street \cite{joyal1993} and Vladimir Turaev \cite{turaev1994}; the correspondence of item 1 is in the book of Pavel Etingof, Shlomo Gelaki, Dmitri Nikshych and Victor Ostrik \cite{egno2015}.

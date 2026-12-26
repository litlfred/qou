The proposition has one source: a single conjugation turns $V$ into its inverse. Once an element is conjugate to its inverse, any conjugation-invariant quantity that changes sign under inversion must equal its own negative, and so vanishes.

*Reversibility.* The braid relation $\sigma_0\sigma_1\sigma_0 = \sigma_1\sigma_0\sigma_1$ can be rewritten as a rule for moving a conjugation past a generator:
$$
  \sigma_1\sigma_0\sigma_1^{-1} = \sigma_0^{-1}(\sigma_0\sigma_1\sigma_0)\sigma_1^{-1} = \sigma_0^{-1}(\sigma_1\sigma_0\sigma_1)\sigma_1^{-1} = \sigma_0^{-1}\sigma_1\sigma_0 .
$$
Now expand $wVw^{-1} = \sigma_0^2\,\sigma_1\,\sigma_0\sigma_1^{-1}\,\sigma_1^{-1}\sigma_0^{-2}$ and apply the rule to the block $\sigma_1\sigma_0\sigma_1^{-1}$ in the middle. This gives $\sigma_0^2\,\sigma_0^{-1}\sigma_1\sigma_0\,\sigma_1^{-1}\sigma_0^{-2} = \sigma_0\,(\sigma_1\sigma_0\sigma_1^{-1})\,\sigma_0^{-2}$. The same block appears again, and a second application gives $\sigma_0\,\sigma_0^{-1}\sigma_1\sigma_0\,\sigma_0^{-2} = \sigma_1\sigma_0^{-1}$, which is $V^{-1}$.

Conjugation by $w$ is a group automorphism, so it carries $V^n$ to $(wVw^{-1})^n = V^{-n} = (V^n)^{-1}$. For $g$, Proposition \ref{prop:lepton-connector-monodromy} (item 1 with $n = 4$) gives $g = \sigma_0^2\,V\,\sigma_0^{-2}$, so $g^{-1} = \sigma_0^2\,V^{-1}\,\sigma_0^{-2}$. Being conjugate is an equivalence relation, so $g \sim V \sim V^{-1} \sim g^{-1}$; explicitly, $\sigma_0^2 w\,\sigma_0^{-2}$ conjugates $g$ to $g^{-1}$.

*Vanishing.* Homogeneity with $n = -1$ says $\phi(x^{-1}) = -\phi(x)$: a homogeneous function is odd under inversion. Let $x$ be conjugate to its inverse, $c\,x\,c^{-1} = x^{-1}$. Conjugation invariance and oddness give
$$
  \phi(x) = \phi(c\,x\,c^{-1}) = \phi(x^{-1}) = -\phi(x),
$$
so $2\,\phi(x) = 0$, and since $A$ has no torsion, $\phi(x) = 0$. Part 1 supplies such an $x$ in each case: $x = V^n$ and $x = g$.

*Homomorphisms.* First, $\sigma_1$ is conjugate to $\sigma_0$: by the braid relation $(\sigma_0\sigma_1)\,\sigma_0 = \sigma_1\,(\sigma_0\sigma_1)$, so $\sigma_1 = (\sigma_0\sigma_1)\,\sigma_0\,(\sigma_0\sigma_1)^{-1}$. In a commutative target conjugation does nothing, so $\psi(\sigma_1) = \psi(\sigma_0)$. The exponent sum $\varepsilon$ is a well-defined homomorphism because both sides of the braid relation have three letters, each of exponent $+1$. The two homomorphisms $\psi$ and $x \mapsto \psi(\sigma_0)^{\varepsilon(x)}$ then agree on both generators, and so agree on all of $B_3$. Finally $\varepsilon(\mu) = 4 - 1 = 3$ and $\varepsilon(e) = 3$, so $\varepsilon(g) = 3 - 3 = 0$ and $\psi(g) = \psi(\sigma_0)^0 = 1$. $\square$

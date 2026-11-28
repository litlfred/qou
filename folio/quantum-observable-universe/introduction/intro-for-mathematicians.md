The mathematical content stands on its own; no physical reading is needed to check it. The basic objects are these.

- A commutative base ring $R$, not the real numbers ([why not the real numbers](#sec:introduction-why-not-the-reals)), and a [rigid monoidal category](#def:rigid-monoidal-category) over it carrying a Frobenius–Hopf algebra, the *aether* ([Frobenius–Hopf aether](#def:frobenius-hopf-aether)).
- The aether parameter $q$, an invertible scalar that deforms the derivative ([aether parameter](#def:aether-parameter)).
- The Iwahori–Hecke algebras $H_n(q)$ of braids on $n$ strands, obtained as a quotient of the braiding of the category ([Hecke algebra from braiding](#rem:hecke-algebra-from-braiding)), with their Gröbner–Shirshov normal forms ([Hecke normal form](#def:hecke-normal-form)) and the Jones–Ocneanu Markov trace ([Markov trace](#thm:jones-markov-trace)).
- Bring's surface, the compact Riemann surface of genus $4$ on which the state space lives ([Bring's surface](#def:brings-surface)).

Statements are made over $R$ or over $\mathbb{Q}(q)$ wherever possible, and the real numbers enter only at the last step, when $q$ is given a value. Each proof has a Lean counterpart; a theorem that rests on an open conjecture says so in its first line and carries the conjecture as an explicit hypothesis. The route from these objects to a number follows.

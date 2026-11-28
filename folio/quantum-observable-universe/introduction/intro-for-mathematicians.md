The mathematical content stands on its own; no physical reading is needed to check it. The basic objects are these.

- A general commutative base ring $R$, of which the real numbers are one case ([why a general ring](#sec:introduction-why-not-the-reals)), and a [rigid monoidal category](#def:rigid-monoidal-category) over it carrying a Frobenius–Hopf algebra, the *aether* ([Frobenius–Hopf aether](#def:frobenius-hopf-aether)).
- The aether parameter $q$, an invertible scalar that deforms the derivative ([aether parameter](#def:aether-parameter)).
- The Iwahori–Hecke algebras $H_n(q)$ of braids on $n$ strands, obtained as a quotient of the braiding of the category ([Hecke algebra from braiding](#rem:hecke-algebra-from-braiding)), with their Gröbner–Shirshov normal forms ([Hecke normal form](#def:hecke-normal-form)) and the Jones–Ocneanu Markov trace ([Markov trace](#thm:jones-markov-trace)).
- Bring's surface, the compact Riemann surface of genus $4$ on which the state space lives ([Bring's surface](#def:brings-surface)).

Statements are made over a general $R$ or over $\mathbb{Q}(q)$ wherever possible. They are specialised to the real numbers where a construction needs it, for example an ordering such as $q > 1$, and at the last step, when $q$ is given its measured value. Each proof has a Lean counterpart; a theorem that rests on an open conjecture says so in its first line and carries the conjecture as an explicit hypothesis. The route from these objects to a number follows.

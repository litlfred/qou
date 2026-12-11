**Scope.** This proof establishes the displayed identity $\mathrm{Vol}(K_\beta) = \tau_{\mathrm{arch}}(\mathrm{Vol}_q(\beta)) = (\pi_\infty\circ\tau)(\mathrm{Vol}_q(\beta))$ for braids $\beta \in B_n$, under the two hypotheses of the statement: the [Kashaev–Murakami–Murakami volume conjecture](#conj:kashaev-volume-conjecture) for the closure $K_\beta$, and the computation rule that $\tau_{\mathrm{arch}}$ evaluates the algebraic quantum volume of $\beta$ as its Kashaev limit. The second is the identification described in [Kashaev as archimedean realization](#rem:kashaev-as-archimedean-realization).

The idea is that two independent descriptions of one real number are being glued together. Geometry gives the hyperbolic volume of the knot complement; the quantum side gives a limit of coloured Jones invariants at roots of unity. The volume conjecture says these agree, and the archimedean realization says the quantum-side limit is what the fibre functor produces when it is pushed to the real place. Chaining the two equalities puts $\mathrm{Vol}(K_\beta)$ on the far side of $\tau$.

**Step 1: the archimedean restriction is a composite with $\tau$.** The archimedean restriction is defined as $\tau_{\mathrm{arch}} = \pi_\infty \circ \tau$, with $\pi_\infty$ the archimedean projection of the [archimedean realization functor](#def:archimedean-realization-functor): first apply the fibre functor $\tau$, then read off the real value with the archimedean projection $\pi_\infty$. So the second equality in the statement holds by definition, and any value of $\tau_{\mathrm{arch}}$ is a value that passes through $\tau$. That is the precise sense of "factors through $\tau$". Note that $\pi_\infty$ is only an evaluation on objects, not a functor; the functorial part of the composite is all in $\tau$.

**Step 2: the computation rule (a hypothesis).** Let $\mathrm{Vol}_q(\beta)$ be the [algebraic quantum volume](#def:algebraic-quantum-volume) of $\rho(\beta)$, the full Markov trace of the braid's image in $H_n(R,q)$. Because $\beta$ is a braid, it has a closure $K_\beta$, and its coloured Jones invariants $J_N(K_\beta)$ at $q = e^{2\pi i/N}$ are defined. The computation rule, assumed in the statement, says
$$
  \tau_{\mathrm{arch}}\bigl(\mathrm{Vol}_q(\beta)\bigr) \;=\; 2\pi \lim_{N\to\infty} \frac{\log\lvert J_N(K_\beta)\rvert}{N},
$$
the Kashaev limit of $K_\beta$. This is where the restriction to braids enters: a Hecke element outside $\rho(B_n)$ has no closure, so the right-hand side is undefined for it and the proposition says nothing about it.

**Step 3: the volume conjecture.** The [volume conjecture](#conj:kashaev-volume-conjecture) for $K_\beta$ \cite{kashaev1997} \cite{murakami-murakami2001} states that the same Kashaev limit equals $\mathrm{Vol}_{\mathrm{hyp}}(S^3 \setminus K_\beta)$, with value $0$ when the complement is not hyperbolic.

**Step 4: compose.** Steps 2 and 3 express $\mathrm{Vol}(K_\beta)$ and $\tau_{\mathrm{arch}}(\mathrm{Vol}_q(\beta))$ as the same Kashaev limit, so they are equal, and Step 1 rewrites the right-hand side as $(\pi_\infty\circ\tau)(\mathrm{Vol}_q(\beta))$.

The argument uses the volume conjecture only for the knot $K_\beta$ in question. For knots where the conjecture is a theorem, such as the figure-eight knot, the conclusion holds with only the computation rule assumed. $\square$

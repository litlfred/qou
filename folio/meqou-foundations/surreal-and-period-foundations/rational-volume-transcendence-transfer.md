Let $K$ be any field of characteristic zero containing $\mathbb{Q}$, let $r \in \mathbb{Q}$, let $P, Q \in \mathbb{Q}[X]$, and let $V, q_0 \in K$ with $q_0 \notin \{0, 1\}$, $P(q_0) \neq 0$, and $Q(q_0) \neq 0$ satisfy the rational relation

$$
  r \;=\; 2\,\frac{V}{(1 - q_0^{-1})^2}\,\frac{P(q_0)}{Q(q_0)} - 12,
$$

such that the cleared polynomial $\Psi(X) = (r + 12)(X - 1)^2 Q(X) - 2 V X^2 P(X) \in K[X]$ is nonzero.

1. **Unconditional bidirectional transcendence transfer.** Without any period or exponential conjecture,

$$
  V \in \overline{\mathbb{Q}} \;\Longleftrightarrow\; q_0 \in \overline{\mathbb{Q}},
  \qquad\text{equivalently}\qquad
  V \notin \overline{\mathbb{Q}} \;\Longleftrightarrow\; q_0 \notin \overline{\mathbb{Q}}.
$$

Whenever $V$ is transcendental over $\mathbb{Q}$, the parameter $q_0$ cannot equal any rational function $A(\zeta)/B(\zeta)$ of a root of unity $\zeta \in K$ (nor, in $K = \mathbb{R}$, any rational-angle cosine $\cos(2\pi k/N)$ with $k \in \mathbb{Z}$, $N \neq 0$).

2. **Unconditional weight-$0$, prime-logarithm, pure-Tate, and formal-jet rungs.**
   - In any commutative $\mathbb{Q}$-algebra, roots of $\omega^2 - \omega + 1 = 0$ and $4\tau^2 = 3$ are algebraic over $\mathbb{Q}$ and algebraically dependent.
   - The real logarithms $\{\ln p_i\}$ of distinct rational primes are $\mathbb{Q}$-linearly independent; in particular $\frac{1}{2}\ln 3 - \ln 2 \neq 0$.
   - The pure Tate identities $5(\pi^2/5) = \pi^2$, $6(\pi^2/6) = \pi^2$, and $125(4\pi^3/125) = 4\pi^3$ collapse $\mathbb{Q}[\pi, \pi^2/5, \pi^2/6, 4\pi^3/125] = \mathbb{Q}[\pi]$, of transcendence degree $1$ over $\mathbb{Q}$ \cite{lindemann1882}.
   - In the formal power-series ring $\mathbb{Q}[[X]]$, the triple $(X,\, -\ln(1 - X),\, \mathrm{Li}_2(X))$ is algebraically independent over $\mathbb{Q}$.

3. **Conditional four-period independence and Hermite--Lindemann.** Under the Grothendieck period conjecture \cite{kontsevich-zagier2001,bloch2000,zagier1986,thurston1978} for the four-period Kummer--Bloch motive $(\pi, V_{4_1}, G, V_{5_2})$, all four periods are algebraically independent over $\mathbb{Q}$, each is transcendental, and any real solution $q_0$ of the rational relation above with $V = V_{4_1}$ is transcendental over $\mathbb{Q}$. Analogously, Schanuel's conjecture at $n = 1$ implies that $z_0 \neq 0$ and $\exp(z_0)$ cannot both be algebraic over $\mathbb{Q}$.

**Why formal polylogarithmic independence is unconditional while archimedean volume independence is conditional.** In $\mathbb{Q}[[X]]$, the Euler derivation $\vartheta_X = X\,\partial_X$ acts triangularly on the polylogarithm tower ($\vartheta_X\,\mathrm{Li}_2(X) = -\ln(1 - X)$ and $(1 - X)\,\vartheta_X(-\ln(1 - X)) = X$), allowing differential-algebraic induction to rule out polynomial relations unconditionally. Specialising $X$ to an algebraic point destroys $\vartheta_X$, leaving only the motivic Galois action \cite{zagier1986,bloch2000}.

**Scope.** The motivic period conjecture is Grothendieck's, formulated in elementary period-algebra terms by Kontsevich and Zagier \cite{kontsevich-zagier2001}, while the Bloch--Wigner dilogarithm regulator on hyperbolic $3$-manifolds is due to Thurston, Zagier, and Bloch \cite{thurston1978,zagier1986,bloch2000}. What is proved unconditionally here is the field-theoretic equivalence $V \notin \overline{\mathbb{Q}} \iff q_0 \notin \overline{\mathbb{Q}}$, the cyclotomic and rational-cosine exclusions given transcendental $V$, the prime-logarithm $\mathbb{Q}$-linear independence, the pure Tate collapse to $\mathbb{Q}[\pi]$, and the formal-jet algebraic independence of $(X, -\ln(1-X), \mathrm{Li}_2(X))$.

Transcendence of the archimedean numbers $V_{4_1} = \mathrm{Vol}(4_1)$, $G$, and $V_{5_2} = \mathrm{Vol}(5_2)$ over $\mathbb{Q}$ is **not** unconditional in the mathematical literature; every statement concluding $q_0 \notin \overline{\mathbb{Q}}$ at the archimedean real value $V = \mathrm{Vol}(4_1)$ is conditional on the **Grothendieck period conjecture** as an explicit antecedent.

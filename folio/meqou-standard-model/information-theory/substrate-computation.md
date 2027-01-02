Discrete time at the Planck scale replaces continuum differential equations with algebraic gate schedules in the Iwahori--Hecke algebra $H_n(q)$. Under the rank-two Ocneanu--Jones Markov weight $z = q^3/(q^2 + 1)$ of [Toffoli LP-dual stability](#meqou-geometry-and-mass:prop:toffoli-lp-stability), the off-diagonal target-flip amplitudes are rational functions of the :refterm[aether deformation parameter]{#meqou-foundations:aether-parameter} $q$ in $\mathbb{Q}(q)$ with no square-root branch:

$$
  P_{7,6}(q) = -\frac{(q - 1)(q + 1)(q^6 + q^4 + 2q^2 + 1)}{2q(q^2 + 1)^2},
  \qquad
  P_{6,7}(q) = \frac{(q - 1)(q + 1)(2q^6 + q^4 + q^2 + 1)}{2q(q^2 + 1)^2}.
$$

Three structural consequences follow across the positive real axis $q \in (0, \infty)$:

1. **Exact rational persistence away from $q = 1$.** Both off-diagonal transfer amplitudes vanish on $(0, \infty)$ if and only if $q = 1$, satisfying $P_{7,6}(q) < 0 < P_{6,7}(q)$ for $q > 1$ and $P_{7,6}(q) > 0 > P_{6,7}(q)$ for $0 < q < 1$, while the diagonal amplitudes $P_{7,7}(q)$ and $P_{6,6}(q)$ have no positive roots.
2. **Real-$q$ algebraic invertibility versus classical universality.** Every Hecke generator $\sigma_i \in H_n(q)$ is a two-sided unit with inverse $\sigma_i^{-1} = \sigma_i - (q - q^{-1})$, so every finite schedule of local braids in [the $q$-Game of Life](#meqou-geometry-and-mass:prop:q-game-of-life) is bijective and information-preserving for all $q > 0$. For real $q \neq 1$ the crossing eigenvalues $q$ and $-q^{-1}$ do not have unit modulus, so the schedule is invertible rather than unitary; classical reversible universality belongs to [the ordinary Toffoli gate](#meqou-geometry-and-mass:prop:toffoli-circuits-reversible-functions), which is not the value of the braid at $q = 1$ ([no braid of strand types is a Toffoli gate](#meqou-geometry-and-mass:prop:flip-amplitude-and-part)), and three-dimensional steady Beltrami--Reeb flows simulate universal Turing machines ([classical Reeb Turing completeness](#meqou-geometry-and-mass:prop:reeb-turing-completeness-classical)), while unitary quantum universality arises on the unit circle $|q| = 1$ at admissible roots of unity.
3. **Cone stability across the real $q > 1$ regime.** On the all-proton ordering, the dual cone constraint $G(q)\vec{t}(q) \ge 0$ holds for every $q \ge q_c$ with threshold $q_c \in (1/2, 9/10)$ strictly below $q = 1$, and across all eight three-strand nucleon orderings every cone component is strictly positive for all real $q > 1$ (locally $q_0$ in the ambient patch).

**Consistency across patches and scales.**
Because $P_{7,6}(q)$ and $P_{6,7}(q)$ lie in $\mathbb{Q}(q)$, the same rational identities govern three-strand transfer operators across patches where $q(x) > 1$ varies: from deep-quantum regions ($q \to \infty$) down to the local ambient patch ($q = q_0 > 1$) and toward horizon boundaries ($q(x) \to 1^+$). Passing toward $q \to 1^+$ attenuates the off-diagonal transfer amplitudes proportionally to $q - 1$ and dilates the Planck circuit count $t_P(q) = q/(q - 1)$. At the local ambient value $q_0$, the off-diagonal amplitude evaluates to $P_{7,6}(q_0) \approx -0.1438$ while the Planck step count is $t_P(q_0) \approx 10.11$.

**Relation to 't Hooft's cellular-automaton programme.**
Modeling Planck-scale dynamics as a discrete invertible automaton parallels 't Hooft's deterministic cellular-automaton programme \cite{thooft2016}: both treat discrete step-by-step combinatorics as primitive and recover effective quantum amplitudes through coarse-graining. Within the QOU, the coarse-graining map is algebraic rather than statistical. The Markov trace on $H_n(q)$ projects invertible braid evolutions onto cocenter invariants without introducing ad hoc dissipative noise.

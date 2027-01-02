The [step count](#meqou-geometry-and-mass:def:information-theoretic-time) $\mathcal{T}$ is a whole number. Dividing it by the number of steps in one Reeb circuit gives the **phase**, and for $q$ near $1$ the phase behaves as a continuous variable.

**Step count and phase.**
The phase $s$ after $\mathcal{T}$ steps, measured in circuits, is

$$
  s \;=\; \frac{\mathcal{T}}{t_P(q)} \;=\; \hbar_q \cdot \mathcal{T},
$$

where $t_P(q) = q/(q-1)$ is the [Planck time](#meqou-geometry-and-mass:def:planck-time), the number of [steps in one circuit](#meqou-geometry-and-mass:prop:reeb-operations-per-planck). Each step adds the share $\hbar_q$. Both numbers belong to the circuit of the fibre. The [clock](#meqou-foundations:def:categorical-time) of the category, the time operator $T$, counts whole turns without steps, and the direction of time is the order of the braid word ([the arrow](#meqou-geometry-and-mass:rem:information-theoretic-time-arrow)), not a property of $s$ or $\mathcal{T}$.

**Three regimes.**

1. **Discrete** ($q \to \infty$). Here $t_P \to 1$ and $s = \mathcal{T}$. One step is a whole circuit.

2. **Coarse-grained** ($q = q_0$, [local aether $q$](#prop:local-aether-q)). Here $t_P \approx 10.1$. About ten steps make one circuit, and an observable read once per circuit sees only their average.

3. **Continuous** ($q \to 1$, the :refterm[classical limit]{#meqou-foundations:classical-limit-functor}). Here $t_P \to \infty$, the steps become arbitrarily fine, and $s$ is a real variable that parametrises the Reeb flow.

**The passage to continuous phase.**
Let $N \ge 2$ be an integer and take $q = N/(N-1)$, so that $t_P(q) = N$. For a continuously differentiable observable $g$ on one circuit, the average over the $N$ steps is a Riemann sum,

$$
  \frac{1}{N} \sum_{n=0}^{N - 1} g\!\left(\frac{n}{N}\right)
  \;\xrightarrow{\;N \to \infty\;}\;
  \int_0^1 g(s)\,ds,
$$

and the two sides differ by $O(1/N) = O(\hbar_q)$. The error goes to zero with the :refterm[quantum Planck constant]{#meqou-foundations:quantum-planck-constant}. With about ten steps in a circuit it is of the order of a tenth of the variation of $g$.

**The analogy with statistical mechanics.**
A sum over many small steps is replaced by an integral, as when a thermodynamic average replaces a sum over microstates. The correspondence is an analogy, and no equilibrium of the steps is claimed.

| Statistical mechanics | Reeb circuit |
|----------------------|----------|
| Microstates | Single steps |
| Macrostate | Phase $s$ |
| :refterm[Boltzmann constant]{#meqou-geometry-and-mass:boltzmann-constant} $k_B$ | :refterm[Quantum Planck constant]{#meqou-foundations:quantum-planck-constant} $\hbar_q$ |
| Inverse temperature $\beta$ | Steps in a circuit, $t_P = 1/\hbar_q$ |
| Thermodynamic limit | Classical limit $q \to 1$ |

**What one step does.**
Two readings of a step are used in this chapter. In one, a step applies the map $f_q(z) = z^2 + c(q)$ on the :refterm[exceptional divisor]{#meqou-foundations:exceptional-divisor}. In the other, a step evaluates one crossing, which is one [jet order](#rem:jet-planck-steps). No result here links the map to the crossings, or either of them to the twist. In the second reading, the steps of one circuit resolve about $t_P(q)$ orders together, and as $q \to 1$ the orders resolved in one circuit grow without bound.

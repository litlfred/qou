Read strands of type $1$ as protons and strands of type $0$ as neutrons. The amplitude $P_{7,6}(q)$ of [the transfer matrix](#meqou-geometry-and-mass:prop:toffoli-transfer-matrix) is then the target flip from neutron to proton when both control strands are protons. It is read here against the classical Toffoli gate (CCNOT), in which the target bit flips if and only if both control bits are $1$.

**What matches and what does not.**
The labels match: two control strands, one target strand, and the states $6 = \mathfrak{p}\mathfrak{p}\mathfrak{n}$ and $7 = \mathfrak{p}\mathfrak{p}\mathfrak{p}$. The gate does not. By [the flip amplitude and its two-control part](#meqou-geometry-and-mass:prop:flip-amplitude-and-part) the target also flips when one or both controls are neutrons. The part of the flip that needs both controls is $-\hbar_\times^3/4$, with $\hbar_\times = q - q^{-1}$, and at $q = 1$ the braid is the exchange of two strands. The name *$q$-Toffoli braid* refers to the labels only.

**Three Planck steps.**
The $3$-strand braid contains $\binom{3}{2} = 3$ crossings, one for each pair of strands. Counting one crossing for each step, it takes **$3$ Planck steps**, which is $3\hbar_q = 3/t_P$ of a circuit.

| Epoch | $q$ | Steps in a circuit $t_P(q)$ | Braid ($3$ steps), in circuits | $P_{7,6}$ |
|-------|:---:|:---------:|:-------------------:|:---------:|
| Big Bang | $\to \infty$ | $\to 1$ | $\to 3$ | $\to -\infty$ |
| Physical | $q_0$ | $\approx 10.09$ | $\approx 0.297$ | $-0.1438$ |
| Classical | $\to 1$ | $\to \infty$ | $\to 0$ | $0$ |

At the Big Bang each step is a whole circuit. Near the :refterm[classical limit]{#meqou-foundations:classical-limit-functor} the braid covers a vanishing part of a circuit, and all flip amplitudes vanish with $q - 1$.

**Factor anatomy.**
With Markov parameter $z = q^3/(q^2+1)$,
$$
  P_{7,6}(q) = -\,\frac{(q-1)(q+1)\bigl(q^{6} + q^{4} + 2q^{2} + 1\bigr)}{2q\,(q^{2}+1)^{2}} .
$$
The factor $(q - 1)$ measures the departure from classicality. The sextic $q^{6} + q^{4} + 2q^{2} + 1$ has **no positive real root**, and neither does $(q+1)$ for $q > 0$. The amplitude therefore has a **single** sign change on $q > 0$, at $q = 1$, carried entirely by $(q-1)$: it is negative throughout the quantum regime $q > 1$, and in particular at the :refterm[aether]{#meqou-annexes:aether} anchor.

**Orientation.**
$P_{7,6}$ belongs to the flip from neutron to proton and $P_{6,7}$ to the flip from proton to neutron. They are **not** related by a sign: taken each from its own input column, $P_{6,7}(q_0) = +0.1572$ against $P_{7,6}(q_0) = -0.1438$. Each is a difference of traces for two choices of strand types. It is not an amplitude for a decay: the two choices differ by one unit of charge, and no strand here carries that unit away.

**Universality.**
[Circuits of Toffoli gates compute every reversible function](#meqou-geometry-and-mass:prop:toffoli-circuits-reversible-functions) of finitely many bits. This does not pass to the braid. That $P_{7,6}(q) \neq 0$ for $q \neq 1$ gives no gate, and braids of the strand types conserve the number of protons, so they cannot even compute NOT on a type. Computation with braids at roots of unity uses other states, the multiplicity spaces of [Freedman–Larsen–Wang density](#meqou-geometry-and-mass:prop:flw-jones-wenzl-density).

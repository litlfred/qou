Let $(\mathbf{C}, A, \tau)$ be a :refterm[quantum observable universe]{#meqou-foundations:quantum-observable-universe} with :refterm[aether deformation parameter]{#meqou-foundations:aether-parameter} $q$ and :refterm[Planck time]{#meqou-geometry-and-mass:planck-time} $t_P(q) = 1/\hbar_q$. Let $\mathcal{L} \subset M$ be a discrete sublattice of :refterm[brane]{#meqou-annexes:brane} points $\{p_i\}$. Each site carries a two-state fibre carrier $\mathcal{S}_{p_i}$ whose states are written in :refterm[categorical bra–ket notation]{#meqou-annexes:categorical-bra-ket} as kets $|\psi_i\rangle \in \operatorname{Hom}_{\mathbf{C}}(\emptystrand, \mathcal{S}_{p_i})$ (identifying with fibre vectors in $\tau(\mathcal{S}_{p_i})$), with composite lattice register $\mathcal{H}_{\mathcal{L}} := \bigotimes_{p_i \in \mathcal{L}} \mathcal{S}_{p_i}$. The **$q$-Game of Life** ($q$-GoL) is the discrete-time invertible cellular automaton
$$
  \mathcal{U}_{\mathrm{q\text{-}GoL}}
    \colon  \mathcal{H}_{\mathcal{L}}
    \to  \mathcal{H}_{\mathcal{L}},
  \qquad
  |\Psi(t{+}1)\rangle
   = 
  \mathcal{U}_{\mathrm{q\text{-}GoL}}
  |\Psi(t)\rangle.
$$
The operator $\mathcal{U}_{\mathrm{q\text{-}GoL}}$ is constructed entirely from one local gate $\mathrm{Toff}_q$ on three sites, acting on :refterm[Reeb bundle]{#meqou-foundations:reeb-bundle} fibres of neighbour sites. The construction requires five properties:

1. **Building block.** For $q \neq 1$ the local gate $\mathrm{Toff}_q$ is the three-strand $q$-Toffoli braid of [the transfer matrix](#prop:toffoli-transfer-matrix). At $q = 1$ it is the ordinary Toffoli gate
$$
  \mathrm{Toff}_1
  \colon  |c_1, c_2, t\rangle
  \longmapsto
  |c_1, c_2,  t \oplus (c_1 \wedge c_2)\rangle.
$$
The gate at $q = 1$ is part of the definition and not a limit: as $q \to 1$ the braid tends to the exchange of two strands, and [no braid of strand types is a Toffoli gate](#prop:flip-amplitude-and-part) at any $q$. Each $\mathrm{Toff}_q$ with $q \neq 1$ has three crossings and takes three Planck steps. Its flip amplitude with two proton controls is $P_{7,6}(q)$, given under **Well-definedness condition** below.

2. **Superposition.** Cell states admit superpositions $|\psi_i\rangle = \alpha_i|0\rangle + \beta_i|1\rangle$ via Hadamard rotations $H \in \mathrm{End}(\mathcal{S}_{p_i})$. At $q = 1$, where $\mathrm{Toff}_q$ is the ordinary Toffoli gate, the set $\{\mathrm{Toff}_q, H\}$ is universal for **reversible** computation in the following sense: [circuits of Toffoli gates compute every reversible function](#prop:toffoli-circuits-reversible-functions) of finitely many bits, with two further wires that hold $1$ and are returned unchanged. For $q \neq 1$ the gate is invertible (item 4) and its target-flip amplitude $P_{7,6}(q)$ is non-zero, but reversible universality of $\{\mathrm{Toff}_q, H\}$ is not asserted there. The braids alone conserve the number of cells in state $|1\rangle$, so without $H$ they do not compute even NOT.

**Scope of universality.** The standard Toffoli-plus-Hadamard quantum universality theorem applies to unitary gates, whereas $\mathrm{Toff}_q$ is provably **not** unitary for $q \neq 1$ (item 4). Whether a non-unitary invertible gate set can be universal, in the reversible or the quantum sense, is unsettled, so item 2 states universality only at $q = 1$.

3. **Conway's rules as Toffoli circuits.** A cell is live in the next generation if $k = 3$, or if it is live and $k = 2$, where $k$ is the number of its live neighbours. At $q = 1$ circuits of Toffoli gates enact this rule at each site $i$ with neighbourhood $N(i)$. The pair step applies one gate for every pair of neighbours to an ancilla $a$ in the state $|0\rangle$:
$$
  \mathcal{U}_i^{\mathrm{pair}}
   = 
  \prod_{\{j_1, j_2\} \subset N(i)}
  \mathrm{Toff}_1
  \!\left(
    |\psi_{j_1}\rangle,  |\psi_{j_2}\rangle;  |a\rangle
  \right).
$$
It flips the ancilla $\binom{k}{2}$ times, so it writes the second binary digit of $k$. A ripple-carry counter of $m$ binary digits that starts at $0$ holds $k$ modulo $2^m$ after exactly $2m\,|N(i)|$ Toffoli gates. It uses one wire that holds $1$ and, for each neighbour, $m$ fresh wires that hold $0$ for the carries. The carry wires are not returned to $0$. If $|N(i)| \leq 9$, the three digits $k_0, k_1, k_2$ of lowest value suffice, and the next state of a cell in state $s_i$ is
$$
  k_1 \wedge \neg k_2 \wedge (k_0 \vee s_i).
$$
For every finite neighbourhood there is a circuit of Toffoli gates that writes the next state on a wire holding $0$ and returns all other wires as they were, with two further wires that hold $1$. For $q \neq 1$ the same schedule with $\mathrm{Toff}_q$ in place of $\mathrm{Toff}_1$ is an invertible operator. It does not carry out Conway's rules: at any $q$, no combination of braids does so on a cell, its neighbours and any number of further strands that are returned unchanged.

4. **Reversibility.** Let $q > 0$ and $\hbar_\times = q - q^{-1}$. Each crossing of $\mathrm{Toff}_q$ is a factor $\sigma_i + d$, with $d = 0$ for two protons, $d = -\hbar_\times/2$ for a proton and a neutron and $d = -\hbar_\times$ for two neutrons. Every such factor is invertible. For $d = 0$ the inverse is
$$
  \sigma_i^{-1}
   = 
  \sigma_i - (q - q^{-1})\cdot \mathbb{1}.
$$
So $\mathcal{U}_{\mathrm{q\text{-}GoL}}$ is invertible and the automaton is reversible. It is **not** unitary away from the :refterm[classical limit]{#meqou-foundations:classical-limit-functor}. The algebra $H_3(q)$ contains both of its one-dimensional representations, $\sigma_i \mapsto q$ and $\sigma_i \mapsto -q^{-1}$. On a representation that contains both, no positive definite inner product makes $\mathrm{Toff}_q$ unitary for $q \neq 1$, whatever the types of the three strands. The Markov trace form has a nontrivial radical at $z = q^3/(q^2+1)$. Reversibility in the sense a reversible cellular automaton requires — invertibility of the tick — therefore holds for every $q > 0$, being a property of the quadratic relation alone and independent of the amplitude signs discussed below; unitarity holds only at $q = 1$.

5. **:refterm[Information bandwidth]{#meqou-geometry-and-mass:information-bandwidth} budget.** Suppose that the gates are applied one after another and that in each generation every site is the target of at least one gate. Then one generation takes at least $3 |\mathcal{L}|$ Planck steps. The :refterm[aether]{#meqou-annexes:aether} bandwidth $\mathfrak{B}(q) = q \eta_q / (q - 1)^2$ bounds the generation rate:
$$
  \text{gens / sec}
   \leq 
  \frac{\mathfrak{B}(q)}{3  |\mathcal{L}|}
   = 
  \frac{q \eta_q}{3  (q - 1)^2  |\mathcal{L}|}.
$$

**Well-definedness condition.** The evolution by braids is well-defined only when the Toffoli diagonal $P_{7,7}(q)$ is positive and the flip amplitude $P_{7,6}(q)$ is **non-zero**. With Markov parameter $z = q^3/(q^2+1)$, the two amplitudes are

$$
  P_{7,7}(q) \,=\, \frac{q^{3}\bigl(q^{4}+1\bigr)}{\bigl(q^{2}+1\bigr)^{2}},
  \qquad
  P_{7,6}(q) \,=\, -\,\frac{(q-1)(q+1)\bigl(q^{6}+q^{4}+2q^{2}+1\bigr)}{2q\bigl(q^{2}+1\bigr)^{2}}.
$$

For $q > 0$ the first is strictly positive, having no positive root. The second vanishes exactly at $q = 1$: the factor $(q+1)$ is positive there, and the sextic $q^{6}+q^{4}+2q^{2}+1$ has no positive real root, so the whole zero set on $q > 0$ is carried by $(q-1)$. The condition therefore holds on $q \neq 1$, which contains the aether value $q_0 \approx 1.110$.

**Non-vanishing, not positivity.** The criterion is that the flip amplitude does not vanish, not that it carry a particular sign. Invertibility of the tick (item 4) does not depend on it. At $q = 1$ every flip amplitude vanishes and the braid is an exchange of two strands. That is the one point the condition excludes, and there the automaton uses the ordinary Toffoli gate (item 1).

Strict positivity would be a different and stronger requirement: at $z = q^3/(q^2+1)$ it holds only on $0 < q < 1$, since $P_{7,6}(q_0) \approx -0.1438$, and would place the aether outside the well-defined regime. It is not the criterion in force here.

**Direct LP feasibility vs. amplitude sign.** Constructing the $q$-Toffoli as an element of $H_3(q)$ — $T_q = \sigma_1 + \hbar_\times\,\sigma_0\sigma_1$ for the all-proton ordering — and evaluating the LP condition $G\vec t(q_0) \geq 0$ directly against the $H_3(q)$ Markov–Gram matrix gives strictly positive components for all eight strand-type orderings ([Toffoli LP-stability](#prop:toffoli-lp-stability)). Thus the aether satisfies LP feasibility as well as non-vanishing. Two structural properties qualify this: first, the Gram matrix is entrywise non-negative and $\vec t$ is entrywise non-negative for the all-proton ordering, so positivity is forced by shape for $2$ of the $8$ orderings and nontrivial for the remaining $6$; second, $\vec t$ turns negative on $0 < q < 1$, where $P_{7,6}(q) > 0$. The cone condition itself does not fail there at once: for the all-proton ordering it holds exactly for $q \geq q_c$ with $q_c < 9/10$. On $q_c \leq q < 1$ it holds together with a positive flip amplitude.

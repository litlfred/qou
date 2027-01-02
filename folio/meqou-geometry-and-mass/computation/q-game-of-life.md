Let $q > 0$ be real and let $\mathcal{L}$ be a finite set of sites. Each site carries a two-dimensional state space with basis $|0\rangle, |1\rangle$, and $\mathcal{H}_{\mathcal{L}}$ is the tensor product of these spaces over all sites. The **$q$-Game of Life** ($q$-GoL) is the discrete-time invertible cellular automaton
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
The operator $\mathcal{U}_{\mathrm{q\text{-}GoL}}$ is constructed entirely from one local gate $\mathrm{Toff}_q$ on three sites, acting on neighbouring sites. The construction has five properties:

1. **Building block.** For $q \neq 1$ the local gate $\mathrm{Toff}_q$ is the three-strand $q$-Toffoli braid of [the transfer matrix](#prop:toffoli-transfer-matrix). At $q = 1$ it is the ordinary Toffoli gate
$$
  \mathrm{Toff}_1
  \colon  |c_1, c_2, t\rangle
  \longmapsto
  |c_1, c_2,  t \oplus (c_1 \wedge c_2)\rangle.
$$
The gate at $q = 1$ is part of the definition and not a limit: as $q \to 1$ the braid tends to the exchange of two strands, and [no braid of strand types is a Toffoli gate](#prop:flip-amplitude-and-part) at any $q$. Each $\mathrm{Toff}_q$ with $q \neq 1$ has three crossings. Its flip amplitude with both controls of type $1$ is $P_{7,6}(q)$, given under **Well-definedness condition** below.

2. **Superposition.** Cell states admit superpositions $|\psi_i\rangle = \alpha_i|0\rangle + \beta_i|1\rangle$ via Hadamard rotations $H$ on one site. At $q = 1$, where $\mathrm{Toff}_q$ is the ordinary Toffoli gate, the set $\{\mathrm{Toff}_q, H\}$ is universal for **reversible** computation in the following sense: [circuits of Toffoli gates compute every reversible function](#prop:toffoli-circuits-reversible-functions) of finitely many bits, with two further wires that hold $1$ and are returned unchanged. For $q \neq 1$ the gate is invertible (item 4) and its target-flip amplitude $P_{7,6}(q)$ is non-zero, but reversible universality of $\{\mathrm{Toff}_q, H\}$ is not asserted there. The braids alone conserve the number of cells in state $|1\rangle$, so without $H$ they do not compute even NOT.

**Scope of universality.** The standard Toffoli-plus-Hadamard quantum universality theorem applies to unitary gates, whereas $\mathrm{Toff}_q$ is provably **not** unitary for $q \neq 1$. Whether a non-unitary invertible gate set can be universal, in the reversible or the quantum sense, is unsettled, so item 2 states universality only at $q = 1$.

3. **Conway's rules as Toffoli circuits.** At $q = 1$, survival ($k = 2, 3$) and birth ($k = 3$) at site $i$ with neighbourhood $N(i)$ are enacted by circuits of Toffoli gates, whose pair step is the composite operator
$$
  \mathcal{U}_i^{\mathrm{rule}}
   = 
  \prod_{\{j_1, j_2\} \subset N(i)}
  \mathrm{Toff}_1
  \!\left(
    |\psi_{j_1}\rangle,  |\psi_{j_2}\rangle;  |\psi_i\rangle
  \right).
$$
Ancilla qubits encode the neighbour sum. A ripple-carry adder of $O(|N(i)|)$ Toffoli gates computes the binary count $k$. For $q \neq 1$ the same schedule with $\mathrm{Toff}_q$ in place of $\mathrm{Toff}_1$ is an invertible operator, and it does not carry out Conway's rules.

4. **Reversibility.** Each $\mathrm{Toff}_q$ is invertible, with
$$
  \sigma_i^{-1}
   = 
  \sigma_i - (q - q^{-1})\cdot \mathbb{1},
$$
so $\mathcal{U}_{\mathrm{q\text{-}GoL}}$ is invertible and the automaton is reversible. It is **not** unitary away from the :refterm[classical limit]{#meqou-foundations:classical-limit-functor}: the eigenvalues of $\sigma_i$ are $q$ and $-q^{-1}$, of modulus $\neq 1$ for $q \neq 1$, so no inner product makes $\mathrm{Toff}_q$ unitary, and the Markov trace form has a nontrivial radical at $z = q^3/(q^2+1)$. Reversibility in the sense a reversible cellular automaton requires (invertibility of the tick) therefore holds for every $q > 0$, being a property of the quadratic relation alone and independent of the amplitude signs discussed below; unitarity holds only at $q = 1$.

5. **Cost of a generation.** With the gates applied one after another, one generation takes at least $3|\mathcal{L}|$ crossings. So if at most $\mathfrak{B}$ crossings are applied per unit time, there are at most $\mathfrak{B}/(3|\mathcal{L}|)$ generations per unit time.

**Well-definedness condition.** The evolution by braids is well-defined only when the Toffoli diagonal $P_{7,7}(q)$ is positive and the flip amplitude $P_{7,6}(q)$ is **non-zero**. With Markov parameter $z = q^3/(q^2+1)$, the two amplitudes are

$$
  P_{7,7}(q) \,=\, \frac{q^{3}\bigl(q^{4}+1\bigr)}{\bigl(q^{2}+1\bigr)^{2}},
  \qquad
  P_{7,6}(q) \,=\, -\,\frac{(q-1)(q+1)\bigl(q^{6}+q^{4}+2q^{2}+1\bigr)}{2q\bigl(q^{2}+1\bigr)^{2}}.
$$

For $q > 0$ the first is strictly positive, having no positive root. The second vanishes exactly at $q = 1$: the factor $(q+1)$ is positive there, and the sextic $q^{6}+q^{4}+2q^{2}+1$ has no positive real root, so the whole zero set on $q > 0$ is carried by $(q-1)$. The condition therefore holds exactly for $q \neq 1$.

**Non-vanishing, not positivity.** The criterion is that the flip amplitude does not vanish, not that it carry a particular sign. Invertibility of the tick (item 4) does not depend on it. At $q = 1$ every flip amplitude vanishes and the braid is an exchange of two strands. That is the one point the condition excludes, and there the automaton uses the ordinary Toffoli gate (item 1).

Strict positivity would be a different and stronger requirement: at $z = q^3/(q^2+1)$ it holds only on $0 < q < 1$. It is not the criterion used here.

**Direct LP feasibility and amplitude sign.** The positivity of the coordinates is a separate condition. By [Toffoli LP-stability](#prop:toffoli-lp-stability) the vector $G\vec t(q)$ of Gram-weighted coordinates of the $q$-Toffoli braid has six strictly positive components for every $q > 1$ and all eight choices of types. For the types $(1,1,1)$, where $T_q = \sigma_1 + \hbar_\times\,\sigma_0\sigma_1$, the vector $\vec t$ is itself non-negative when $q > 1$, and it has a negative entry when $0 < q < 1$. That is the opposite side of $q = 1$ from the one where $P_{7,6}(q) < 0$, so the sign of the amplitude and the sign of the coordinates select opposite ranges of $q$.

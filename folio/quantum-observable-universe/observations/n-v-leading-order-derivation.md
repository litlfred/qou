*Let $s$ be the Markov-trace-residual rescaling factor at the electroweak slice and $d$ the brane-tower depth from $m_e$ to $v$. Assume the tower law $v/m_e = (s/3)\, q^{d}$ and define $N_v := 3v/m_e$. If $s = |S_5| = 120$ and $d = 90$, then the electroweak topological invariant has the leading-order closed form*

$$
  N_v \;=\; |S_5| \cdot q^{90}
        \;=\; 120 \cdot q^{90}.
$$

## Derivation, conditional on the two conjectures in `uses[]`

The two premises are (i) that the rescaling factor is $s = |S_5| = 120$, the content of [S_5 action on H_n(q) at the electroweak slice](#conj:n-v-bring-action), and (ii) that the depth is $d = 90$ generations, the content of [Brane-tower depth from m_e to v equals 90](#conj:n-v-tower-depth-ninety). Each Hecke generation rescales the mass scale by $q$, so after $d$ generations $v/m_e$ is $q^{d}$ times a prefactor; the tower law takes that prefactor to be $s/3$. Substituting into $N_v = 3v/m_e$ cancels the $3$ against the $1/3$ and gives $N_v = s\, q^{d} = 120\, q^{90}$. So the full group order reappears because the factor $3$ in the definition of $N_v$ undoes the three-fold splitting in the prefactor $s/3 = 40$.

The step from the premises to the displayed form is arithmetic and is checked in Lean over any commutative ring, with $q$, $v$, $m_e$ and $N_v$ as symbols and no measured value. **Neither premise is established**: both remain open conjectures. Once the two integers are fixed the conclusion is a one-line computation, so the open content of this block lies entirely in the premises.

## Comparison to other strategies

Two separate claims about the prefactor $120$ should not be run together, because only one of them is a derivation. That it **minimizes the residual** against the measured electroweak scale is a statement about fit quality: selection against the measured value, and so not evidence for the framework under the repository's no-fitting discipline. That it **derives from the geometric aether** is the assertion of [S_5 action on H_n(q) at the electroweak slice](#conj:n-v-bring-action), which is open. The residual-minimisation does not establish the aether origin, and the aether origin is not what the residual measures.

The numerical comparison with the measured $v$ and $m_e$ is the [measured comparison for the leading-order $N_v$](#rem:n-v-leading-order-measured-comparison).

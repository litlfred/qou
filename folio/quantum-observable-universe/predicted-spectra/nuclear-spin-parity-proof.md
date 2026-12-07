The reason is a counting of half-units. Each nucleon contributes spin $\tfrac{1}{2}$, and coupling one more spin $\tfrac{1}{2}$ to a total $J$ gives $J + \tfrac{1}{2}$ or $J - \tfrac{1}{2}$, so each added nucleon moves the total by one half-unit. After $A$ nucleons the total differs from $0$ by $A$ half-units up to whole units, so it is a whole number exactly when $A$ is even. We make this precise in the representation theory of $U_q(\mathfrak{sl}_2)$, for $q > 0$ with $q \neq 1$ (and classically at $q = 1$), where finite-dimensional modules are semisimple and decompose by weight.

**The input.** The premise of the proposition is that each nucleon, the :refterm[proton]{#categorical-proton} $\mathfrak{p} = \mathcal{B}_3(\mathfrak{u}, \mathfrak{u}, \mathfrak{d})$ or the :refterm[neutron]{#categorical-neutron} $\mathfrak{n} = \mathcal{B}_3(\mathfrak{u}, \mathfrak{d}, \mathfrak{d})$, carries the spin-$\tfrac{1}{2}$ representation $V_{1/2}$. We take this as given; it is the nucleon's assignment as a fermion, and it is not derived here from the closure of the Borromean braid. The nuclear state space is then $V_{1/2}^{\otimes A}$, and its total spin $J$ ranges over the summands $V_J$ that occur in it.

**Weights.** The module $V_{1/2}$ has the two weights $+\tfrac{1}{2}$ and $-\tfrac{1}{2}$. A weight of the tensor product is a sum of one weight from each factor, so every weight of $V_{1/2}^{\otimes A}$ is a sum of $A$ terms $\pm\tfrac{1}{2}$, which is congruent to $A/2$ modulo $1$. Each summand $V_J$ has highest weight $J$, which is one of these weights. Hence $J \equiv A/2 \pmod 1$ for every summand: $J$ is an integer when $A$ is even and a half-integer when $A$ is odd.

**Both values occur.** The highest weight $A/2$ occurs, so $V_{A/2}$ is a summand. Repeated use of the $q$-Clebsch--Gordan rule $V_{1/2} \otimes V_J \cong V_{J+1/2} \oplus V_{J-1/2}$ (for $J \geq \tfrac{1}{2}$) shows that the summands run from $A/2$ down to $0$ for even $A$ and down to $\tfrac{1}{2}$ for odd $A$:

$$
  V_{1/2}^{\otimes A} \cong \bigoplus_{J = J_{\min}}^{A/2} V_J^{\oplus m_J}.
$$

So every allowed $J$ has the parity of $A/2$, and the converse directions of the two equivalences hold too: an integral $J$ forces $A$ even, a half-integral $J$ forces $A$ odd.

**Braiding does not change the parity.** The :refterm[braid group]{#braid-group} $B_A$ acts on $V_{1/2}^{\otimes A}$ through the $R$-matrix by module endomorphisms. A module endomorphism maps each isotypic summand $V_J^{\oplus m_J}$ to itself, so no braid, and hence no choice of how the nucleons are linked, can move a state between integral and half-integral $J$. The parity is fixed by the number of strands $A$ alone. $\square$

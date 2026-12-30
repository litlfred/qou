*Let each nucleon be the fifteen-crossing element of $H_3(q)$
$$
  \mathrm{NF}(N) \;=\; \bigl(\sigma_0(\sigma_1 - h)\bigr)^{3}\,(\sigma_0 + d_{01})(\sigma_0 + d_{02})(\sigma_1 + d_{12})\,(\sigma_0\sigma_1)^{3},
$$
made of the Borromean core, the three [typed quark-pair crossings](#def:typed-crossing-operator) (shift $0$ for $uu$, $-h/2$ for $ud$, $-h$ for $dd$), and the full twist, a full wrap of all three strand pairs, over a commutative ring in which $2$, $q$ and $q - 1$ are invertible, with $h = q - q^{-1}$. Let $\Delta = \mathrm{NF}(n) - \mathrm{NF}(p)$ for the :refterm[neutron]{#categorical-neutron} $[u,d,d]$ and the :refterm[proton]{#categorical-proton} $[u,u,d]$, let $\varepsilon$ be the coordinate-sum functional $\sigma \mapsto 1$ on the normal-form basis (see the scope section below; it is *not* a counit), and let $\mathfrak{E}_0 = m_e/(q(q-1))$ be the per-Hecke-step energy scale. Then*
$$
  \varepsilon(\Delta) = \frac{h\,(h^6 + h^5 - 5h^3 - 9h^2 - 10h - 4)}{4}
$$
*and*
$$
  \varepsilon(\Delta)\cdot\mathfrak{E}_0
  \;=\;
  \frac{m_e\,(q+1)\,P_{12}(q)}{4q^8},
$$
*where $P_{12}(q) = q^{12} + q^{11} - 6q^{10} - 10q^9 + 6q^8 + 15q^7 - 6q^6 - 15q^5 + 6q^4 + 10q^3 - 6q^2 - q + 1$.*

**The full twist**

A pair wrap on strands $i$ and $j$ is the pure-braid generator $A_{ij}$, the full wrap of those two strands: $A_{12} = \sigma_0^2$, $A_{23} = \sigma_1^2$ and $A_{13} = \sigma_1\sigma_0^2\sigma_1^{-1}$. Taking the wrap on every pair of the three strands gives
$$
  A_{12}A_{13}A_{23} \;=\; \sigma_0^2\cdot\sigma_1\sigma_0^2\sigma_1 \;=\; (\sigma_0\sigma_1)^3,
$$
the full twist of three strands. The full twist is central in $B_3$, so its position in the word does not matter. Under the Drinfeld–Kohno correspondence it acts on each irreducible summand by a power of $q$ fixed by the quadratic Casimir.

**Counit versus Markov trace**

The Markov trace with $\mathrm{tr}_M(\mathbf{1}) = 1$, $\mathrm{tr}_M(\sigma_i) = z$ gives
$$
  \mathrm{tr}_M(\Delta) = \frac{h}{4}\Bigl(2h^4 + h^2 - 2 + (h^5 - 5h^3 - 10h)\,z - (h^6 + 9h^4 + 14h^2 + 2)\,z^2\Bigr),
$$
which is quadratic in $z$. At $z = 1$ the Markov trace weights the standard basis as $[1,1,1,1,1,h+1]$ and the coordinate sum weights it as $[1,1,1,1,1,1]$, so
$$
  \mathrm{tr}_M\big|_{z=1} - \varepsilon \;=\; h \cdot (\text{the } e^- \text{ coordinate}),
$$
and the $e^-$ coordinate of $\Delta$ is $-h^2(2h^4 + 7h^2 + 4)/4 \neq 0$. The two functionals therefore differ on $\Delta$ even at the trivial loop value.

**Scope: $\varepsilon$ is not a counit and does not descend to the Temperley–Lieb quotient**

**Two structural distinctions apply; neither alters the algebraic identity above.**

**It is not a counit.** A unital algebra homomorphism into a commutative ring is automatically cyclic, hence a class function. The functional $\varepsilon$ here is the coordinate sum $\sigma \mapsto 1$, which is not multiplicative: applying an algebra homomorphism to $\sigma^2 = h\sigma + 1$ forces $h = 0$ if $\sigma \mapsto 1$. The multiplicative augmentation $\sigma \mapsto q$ is a distinct functional; on $\Delta$ it takes the value $-q^3(q^2-1)(q^2+1)^2/4$.

**It does not descend to $\mathrm{TL}_\infty(q)$.** At $z = q^3/(q^2+1)$, the trace ideal is the Temperley–Lieb radical, and the GNS quotient is $H_\infty(q)/\mathcal{N} \cong \mathrm{TL}_\infty(q)$. A linear functional descends to that quotient if and only if it annihilates the three-row ideal $J_{(1^3)}$. The augmentation $\sigma \mapsto q$ annihilates $J_{(1^3)}$, whereas the coordinate sum does not. The sign character $\sigma \mapsto -q^{-1}$ takes the value $-(q^2-1)(q^2+1)^2/(4q^9) \neq 0$ on $\Delta$, so $\Delta$ has a non-zero $(1^3)$ component and $\varepsilon(\Delta)$ depends on the lift in $H_3(q)$.

How the descending functionals compare with the measured $Q$-value is in [The coordinate sum against the descending functionals](#meqou-empirics:rem:qbeta-counit-descending-comparison).

**Factorization of the energy scale**

The per-Hecke-step energy factors through the information speed $c_q^2 = 1/(q-1)^2$ and the action-per-tick $\hbar_q^{E} = (q-1)/q$:
$$
  \mathfrak{E}_0
  =
  \frac{m_e}{q(q-1)}.
$$
The quantity $\hbar_q^{E}$ is the energy-scale action quantum, distinct from the Hecke parameter $h$.

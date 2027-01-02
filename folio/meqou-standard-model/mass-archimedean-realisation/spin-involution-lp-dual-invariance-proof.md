The proposition is a symmetry argument for a linear programme. If an involution $\sigma$ preserves the trace, the constraint cone and the cost, then it carries feasible points of one programme to feasible points of another with the same objective value, and it does the same for the dual programmes, without changing the dual variable $y_0$. Steps 1 to 3 check the three invariances, Step 4 identifies which programme the involution lands in, and Step 5 does the same for the duals.

**Step 1 (:refterm[Frobenius pairing]{#meqou-foundations:frobenius-pairing} is σ-symmetric).**
The Frobenius pairing $\langle a, b \rangle_\tau := \tau(ab)$
satisfies, for all $a, b \in A$:

$$
  \langle \sigma(a), \sigma(b) \rangle_\tau
  = \tau(\sigma(a)\sigma(b))
  = \tau(\sigma(ba))
  = \tau(ba)
  = \langle b, a \rangle_\tau
  = \langle a, b \rangle_\tau,
$$

where the second equality is anti-multiplicativity, the third
is trace-invariance, and the last is symmetry of $\tau$ (the
Markov / cyclic property). Hence $\sigma$ is an isometry of the
Frobenius pairing.

**Step 2 (σ stabilises the constraint cone).**
Since $\Sigma$ is $\sigma$-stable, the polyhedral cone
$\mathcal{K}_+ := \{x \in A : \tau(\pi_\lambda \cdot x) \geq 0\
\forall \lambda \in \Sigma\}$ satisfies $\sigma(\mathcal{K}_+) =
\mathcal{K}_+$ (apply Step 1 to each constraint).

**Step 3 (σ stabilises the cost functional).**
Because $\sigma(c) = c$ and $\tau \circ \sigma = \tau$:

$$
  \tau(c \cdot \sigma(x))
  = \tau(\sigma(\sigma(c) \cdot x))
  = \tau(\sigma(c \cdot x))
  = \tau(c \cdot x).
$$

The cost is $\sigma$-invariant: replacing $x$ by $\sigma(x)$
does not change the objective.

**Step 4 (σ relates the two LPs).**
Define $\mathrm{LP}(\beta)$ to be the LP with input $\beta$.
The net constraint $\tau(\beta^* \beta \cdot x) =
n_{\mathrm{target}}(\beta)$ transforms under $x \mapsto
\sigma(x)$ to

$$
  \tau(\beta^* \beta \cdot \sigma(x))
  = \tau\bigl(\sigma(\sigma(\beta^*\beta) \cdot x)\bigr)
  = \tau\bigl(\sigma(\beta^*\beta) \cdot x\bigr)
  = \tau\bigl(\sigma(\beta)\,\sigma(\beta)^* \cdot x\bigr),
$$

where the first equality uses anti-multiplicativity and $\sigma^2 = \mathrm{id}$,
the second uses $\tau \circ \sigma = \tau$, and the third uses
$\sigma(\beta^*\beta) = \sigma(\beta)\,\sigma(\beta^*) = \sigma(\beta)\,\sigma(\beta)^*$
(anti-multiplicativity, and $\sigma$ commuting with $*$). Put
$\beta' = \sigma(\beta)^*$; then $\beta'^*\beta' = \sigma(\beta)\,\sigma(\beta)^*$,
so the transformed constraint is the net constraint of $\mathrm{LP}(\beta')$.
By the hypothesis $n_{\mathrm{target}}(\beta') = n_{\mathrm{target}}(\beta)$,
$\sigma$ is a bijection between the feasible sets of $\mathrm{LP}(\beta)$ and
$\mathrm{LP}(\beta')$, preserving the objective. In general
$\sigma(\beta)\,\sigma(\beta)^* \neq \sigma(\beta)^*\sigma(\beta)$, so this does not
relate $\mathrm{LP}(\beta)$ to $\mathrm{LP}(\sigma(\beta))$.

**Step 5 (the dual programmes).**
A point of the dual of $\mathrm{LP}(\beta)$ is a number $y_0$ with prices
$y_\lambda \geq 0$, $\lambda \in \Sigma$, such that

$$
  y_0\,\tau(\beta^*\beta \cdot x) + \sum_{\lambda \in \Sigma} y_\lambda\, \tau(\pi_\lambda \cdot x) = \tau(c \cdot x)
  \qquad \text{for all } x \in A,
$$

and the dual maximises $n_{\mathrm{target}}(\beta)\, y_0$. Put $\sigma(x)$ for $x$. By the rule
$\tau(a\,\sigma(x)) = \tau(\sigma(a)\,x)$ of Step 4 and by $\sigma(c) = c$, this becomes

$$
  y_0\,\tau(\beta'^*\beta' \cdot x) + \sum_{\lambda \in \Sigma} y_\lambda\, \tau(\sigma(\pi_\lambda) \cdot x) = \tau(c \cdot x)
  \qquad \text{for all } x \in A .
$$

Since $\sigma$ permutes the $\pi_\lambda$, this is the dual constraint of $\mathrm{LP}(\beta')$ with the
same $y_0$ and with the prices permuted. So the two duals admit the same numbers $y_0$, and
$n_{\mathrm{target}}(\beta') = n_{\mathrm{target}}(\beta)$ makes their objectives equal. The optimal
$y_0$ are therefore the same:

$$
  y_0^*\bigl(\sigma(\beta)^*\bigr) = y_0^*(\beta). \qquad\square
$$

No duality theorem is used, so this holds over every ordered commutative ring and for every value
of $n_{\mathrm{target}}$.

**Corollary (isospin invariance, not established).**
*For $A = H_n(R, q)$ with $\tau$ the Markov trace and $\sigma = S$
the Hopf antipode, the per-atom canonical braid recipe
satisfies $S(\mathcal{B}_K(Z, N)) \sim \mathcal{B}_K(N, Z)$ (Markov-
conjugate). Consequently, for every central cost operator
$c \in Z(H_n(q))$ (in particular $c = P_\ell = e_\ell(J_1,
\ldots, J_n)$, Murphy 1992) and every $\sigma$-stable Wedderburn
stratum $\Sigma$,*

$$
  y_0^*(Z, N) = y_0^*(N, Z).
$$

*Status.* The direct argument fails at its first step, which
requires $\tau$ to be $S$-invariant for the antipode
$S(\sigma_i) = \sigma_i^{-1}$. At the Markov parameter $z = q^3/(q^2+1)$,
$\tau(\sigma_i) = z = q^3/(q^2+1)$, while
$\tau(\sigma_i^{-1}) = \tau(\sigma_i) - (q - q^{-1}) = 1/\bigl(q(q^2+1)\bigr)$.
Moreover $\sigma_i \mapsto
\sigma_i^{-1}$ does not preserve the Hecke relation over $R$: the
image satisfies $(\sigma_i^{-1} - q^{-1})(\sigma_i^{-1} + q) = 0$, the
relation at $q^{-1}$. It is an algebra map only together with
$q \mapsto q^{-1}$, i.e. the :refterm[bar involution]{#meqou-foundations:bar-involution}, and $\tau$ is
bar-*equivariant*, $\tau(\bar x) = \overline{\tau(x)}$, not invariant.
So the hypothesis $\tau \circ \sigma = \tau$ of the proposition is not
met by the Markov trace with this $\sigma$, and $y_0^*(Z, N) =
y_0^*(N, Z)$ does not follow. The $R$-linear anti-automorphism
$T_w \mapsto T_{w^{-1}}$ does preserve $\tau$, but it fixes every
generator and so does not exchange $Z$ and $N$.

**Corollary (pair-knot operator $Z \leftrightarrow N$ symmetry).**
*For $A = H_n(R, q)$ as above, let $\sigma_{pp} = \sigma_{i_1}
\sigma_{i_2} \sigma_{i_3} \sigma_{i_4}$ be the proton-pair sub-braid
at the $Z=2$ closed :refterm[proton]{#categorical-proton} shell of $({}^3\mathrm{He}, {}^4\mathrm{He})$
(the intra-strand generator product at positions $\{0,1,3,4\}$)
and $\sigma_{nn}$ the analogous neutron-pair sub-braid at the $N=2$
closed :refterm[neutron]{#categorical-neutron} shell of $({}^3\mathrm{H}, {}^4\mathrm{He})$
(positions $\{3Z, 3Z+1, 3(Z+1), 3(Z+1)+1\}$). Then*

$$
  \mathrm{tr}_M(\sigma_{pp}) \;=\; \mathrm{tr}_M(\sigma_{nn}).
$$

*Proof.* The two sub-braids are the same Hecke-algebra element
up to relabelling of generators: each is a 4-letter word of intra-strand
generators with the Hecke quadratic relation $\sigma_i^2 = (q -
q^{-1})\sigma_i + 1$ identically structured (the
proton/neutron distinction enters only through the inter-nucleon
crossings, which are outside the intra-shell sub-braid). The two words differ by an index shift
$\sigma_i \mapsto \sigma_{i+k}$, and the Markov trace is invariant
under that shift (it is determined by the Markov property, which the
shift respects). Hence the traces agree. The antipode $S$ plays no
role, and could not: it sends $\sigma_i$ to $\sigma_i^{-1}$, not to
another positive generator. $\square$

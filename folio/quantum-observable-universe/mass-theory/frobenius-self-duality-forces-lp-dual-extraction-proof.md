The argument has one idea: once the trace pairing is non-degenerate, the map $a \mapsto \tau(a \cdot -)$ identifies the algebra with its dual, so extracting an observable with $\tau$ is the same as producing a dual vector. For the operator-selection programme, the dual vectors that matter are the dual variables of its constraints, so under strong duality the extracted coefficients are shadow prices. Since the Markov trace is degenerate on $H_n$ for $n \ge 3$, the argument is run on the quotient where it is not.

**Steps 1–2 (proved).** The radical of the trace form is the three-row part, the quotient is $TL_n(q)$, the descended pairing is non-degenerate and symmetric, and $\Phi_\tau : a \mapsto \tau(a \cdot -)$ is an isomorphism of $TL_n(q)$ onto its dual: this is [the Frobenius self-duality of the Markov quotient](#prop:markov-quotient-frobenius-self-duality). Steps 3–5 are carried out on $TL_n(q)$; read $H_n$ there as $TL_n$. They are the unproved part.

**Step 3: Operator-selection LP under self-duality.** The
[operator-selection LP](#prop:operator-selection-lp) at level
$n$ has primal:

$$
  \min_{x \in H_n} \tau(\Theta \cdot x)
  \quad \text{s.t.} \quad
  \tau(\mathbf{1} \cdot x) = n_{\mathrm{target}}, \;\;
  \tau(\pi_\lambda \cdot x) \geq 0 \;\; \forall \lambda
$$

where $\Theta$ is the cost operator (knot-energy weight) and
$\pi_\lambda$ is the central idempotent for block $V_\lambda$.

The dual program is

$$
  \max_{u_0, u_\lambda \geq 0} n_{\mathrm{target}} u_0
  \quad \text{s.t.} \quad
  u_0 \mathbf{1} + \sum_\lambda u_\lambda \pi_\lambda
  \;\preceq_\tau\; \Theta
$$

where $\preceq_\tau$ denotes the partial order induced by the
Frobenius pairing: $a \preceq_\tau b \iff \tau(c \cdot (b - a))
\geq 0$ for all $c \succeq_\tau 0$.

**Step 4: Primal-dual coincidence (under standard LP
hypotheses).** Under $\Phi_\tau$, the primal feasible set
$P = \{x \in H_n : \tau(\pi_\lambda \cdot x) \geq 0\}$ is
$\Phi_\tau$-isomorphic to the dual feasible cone
$D = \{u : u \succeq_\tau 0\}$. The cost functional
$x \mapsto \tau(\Theta \cdot x)$ is, under $\Phi_\tau$,
identified with the dual objective $u \mapsto \langle u, \Theta
\rangle$. Strong duality holds whenever the standard finite-
dimensional LP regularity conditions are met: primal
feasibility and primal boundedness (or, equivalently for the
canonical operator-selection LP of
[Knot operator selection as linear program with LP duality](#prop:operator-selection-lp),
existence of a strictly feasible point, i.e. Slater's
condition). For the per-atom operator-selection LP these
hypotheses are verified by direct construction in
[Knot operator selection as linear program with LP duality](#prop:operator-selection-lp);
the proposition adds that the primal-
dual identification itself does not require additional
analytic argument because the Frobenius pairing is non-
degenerate. Strong duality + the Frobenius identification
together imply the $\tau$-extraction is the dual map.

**Step 5: τ-extraction is the dual map.** The Observation
Frame $\mathrm{Obs}_\tau : H_n(R,q) \to H_n(R,q)^*$ defined by
$\mathrm{Obs}_\tau(a) = \tau(a \cdot -)$ is
$\Phi_\tau$. Therefore, an observable produced by τ-extraction
is, by definition, a dual-space element.

**Corollary.** Every coefficient
$c_\lambda \in \mathbb{R}$ that arises as a τ-extracted
observable from a Frobenius-positivity-constrained LP is a
shadow price $u_\lambda^*$ of the corresponding constraint,
since by Step 5 such an observable is an element of the dual space.

**Corollary (mass-formula coefficients are LP-dual variables).**
Conditionally on the [mass-coefficient shadow-price conjecture](#conj:mass-coefficient-shadow-price),
every QOU mass-formula coefficient $C_\lambda$ at every
Hecke level $k$ is the τ-extraction of a shadow price; by Step 5,
every τ-extracted observable is a dual-space element. The
mass formula is therefore canonically a sum of LP-dual
variables:

$$
  \mathfrak{m}(\varrho) = \sum_\ell u^{(\ell)*}
$$

where $u^{(\ell)*}$ is the optimal LP-dual at filtration level
$\ell$ (see
mass-formula-iterative-lp-dual). $\square$

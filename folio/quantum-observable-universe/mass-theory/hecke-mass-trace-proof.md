*Argument sketch.*  The fibre functor $\tau$ is exact and monoidal, so it
commutes with $\Delta$, $\int_A$, and the categorical trace:

1. **Particle image.**  $\tau(\varrho) = \rho(\beta) \in H_n(R, q)$
   by the Hecke quotient.

2. **Frobenius--comultiplication image.**  Since $\tau$ preserves
   monoidal structure, $\tau\bigl((\int_A \otimes \mathrm{id})
   \circ \Delta\bigr)$ is an $\mathrm{SU}_q(2)$-equivariant
   endomorphism of $V^{\otimes n}$, hence an element of $H_n(R, q)$
   by [quantum Schur--Weyl duality](#prop:quantum-schur-weyl-duality),
   over a field and for $q$ not a root of unity.

3. **Trace correspondence.**  The categorical trace
   $\mathrm{tr} \colon \mathrm{End}_{\mathbf{C}}(A) \to R$
   maps under $\tau$ to the Markov trace
   $\mathrm{tr}_M \colon H_n(R, q) \to k$
   ([Jones--Markov trace](#thm:jones-markov-trace), uniqueness).

Combining: $\mathrm{tr}(\alpha_\varrho) =
\mathrm{tr}_M(\tau(\alpha_\varrho)) =
\mathrm{tr}_M(\Phi_{\mathrm{mass}}(\beta))$. That the mass
$\mathfrak{m}(\varrho) = \int_A \alpha_\varrho$ equals the categorical
trace $\mathrm{tr}(\alpha_\varrho)$ is assumed, not proved, and it is one
reason the statement is a conjecture; [the definition of mass](#def:mass-identity)
notes that the two differ in general.

The trace-level split follows because $\tau$ is exact: it preserves the
idempotent splitting $\hat{\tau}_n$, and the Markov trace is linear.
This step is a theorem once the element splits. It does not give the
decomposition of the mass itself, which is
[the topological decomposition of mass](#conj:topological-mass).

The trace is not the volume over $\hbar_q^{2}$: no braid class has its
[vacuum volume scale](#def:vacuum-volume-scale) as mass
([the two differ](#prop:vacuum-volume-scale-not-mass)).

Let $(\mathbf{C}, A, \tau)$ be a
[model of a quantum universe](#meqou-foundations:def:quantum-universe-model) over a commutative ring $R$, equipped with a Frobenius--Hopf [invariant integral](#meqou-foundations:def:quantum-universe) $\int_A \colon A \to \emptystrand$,
Hecke algebra $H_n(R, q)$
([Hecke algebra](#meqou-foundations:rem:hecke-algebra-from-braiding)) and Markov trace
$\mathrm{tr}_M \colon H_n(R, q) \to k$
([Jones--Markov trace](#meqou-foundations:thm:markov-trace-ring-level)).

Let $\varrho \colon \emptystrand \to A$ be a vortex morphism with braid
representative $\beta \in B_n$.  The **mass integrand**
([mass identity](#meqou-geometry-and-mass:def:mass-identity)) is the composition

$$
  \alpha_\varrho
  =
  (\textstyle\int_A \otimes \mathrm{id})
  \circ \Delta
  \circ \varrho
  \colon \emptystrand \to A,
$$

and $L_{\alpha_\varrho} \in \mathrm{End}_{\mathbf{C}}(A)$ is left multiplication by $\alpha_\varrho$ in the Frobenius--Hopf algebra $A$.

The **:defterm[Hecke mass element]{#hecke-mass-element}** of the vortex $\varrho$ is

$$
  \Phi_{\mathrm{mass}}(\beta)
  \;:=\;
  \tau\bigl(L_{\alpha_\varrho}\bigr)
  \;\in\; H_n(R, q).
$$

Its **descended** and **transient** parts are

$$
  \Phi^{\mathrm{desc}}(\beta) := \tau\bigl(\hat{\tau}_n(L_{\alpha_\varrho})\bigr),
  \qquad
  \Phi^{\mathrm{trans}}(\beta) := \tau\bigl(L_{\alpha_\varrho} - \hat{\tau}_n(L_{\alpha_\varrho})\bigr),
$$

where $\hat{\tau}_n$ is the :refterm[descent projection]{#meqou-foundations:descent-involution} ([:refterm[descent]{#meqou-foundations:descent} eigenspaces](#meqou-foundations:prop:descent-eigenspaces)).

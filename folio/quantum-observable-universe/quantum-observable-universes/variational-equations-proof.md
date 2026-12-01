Each equation is obtained by computing
$\delta\mathfrak{S}_q = 0$ with respect to the indicated variable, using
the non-degeneracy of $\int_A$.

*Item (1): Vary $\int_A$.*
The statement takes the categorical Einstein equation as a hypothesis;
the following variation indicates where it comes from.  The gravity term $\mathrm{tr}(q \cdot R_{\int})$ depends on $\int_A$
through the Frobenius--Ricci endomorphism $R_{\int}$.  Varying
$\int_A \mapsto \int_A + \delta\!\int_A$ and requiring
$\delta\mathfrak{S}_q = 0$ for all $\delta\!\int_A$ gives, by
non-degeneracy of the categorical trace,
$R_{\int} - \tfrac{1}{2}\mathrm{tr}(R_{\int})\mathrm{id}_A = T_q[\nabla, \psi]$,
where the stress-energy $T_q$ collects the $\int_A$-dependence of the
gauge and matter terms.  Taking the categorical trace of both sides,
with $\mathrm{tr}(\mathrm{id}_A) = \dim A$, gives the trace condition
$\mathrm{tr}(T_q) = \bigl(1 - \tfrac{1}{2}\dim A\bigr)\mathrm{tr}(R_{\int})$,
which any admissible stress-energy endomorphism must satisfy.
The coefficient $-\tfrac12$ is not obtained from this variation; it is derived from [the trace-reversal contraction](#prop:palatini-trace-reversal), given that the gravity term is the Palatini four-form.

*Item (2): Vary $\nabla$.*
The gauge term
$\int_A \circ \mathrm{tr}_A(F_\nabla \wedge_q \star_q F_\nabla)$
depends on $\nabla$ through $F_\nabla = \nabla^2$, with
$\delta F_\nabla = d_\nabla(\delta\nabla)$.  Integrating by parts
(via non-degeneracy of $\int_A$) moves $d_\nabla$ onto
$\star_q F_\nabla$, and the matter term contributes
$\int_A \mathrm{tr}_A(\delta\nabla \wedge \star_q J_\psi)$ by the
definition of $J_\psi$.  Requiring the sum to vanish for every
$\delta\nabla$ gives $d_\nabla \star_q F_\nabla = \star_q J_\psi$.
Both sides are $(n-1)$-forms, as $\star_q$ maps $k$-forms to
$(n-k)$-forms.  In the abelian case on a finite cochain complex this
step is `QOU.Electromagnetism.DiscreteAmpere.ampere_euler_lagrange`.
Whether a $q$-correction of degree $n-1$ is added for $q \neq 1$ is
open: it would come from the failure of $\wedge_q$ to be graded
commutative, and $\wedge_q$ is not defined in this setting.

*Item (3): Vary $\psi$.*
The matter term $\int_A(\psi^* \cdot D_\nabla\psi)$ is quadratic
in the field: linear in $\psi$ and linear in $\psi^*$.  Treating
$\psi$ and $\psi^*$ as independent variables, as for any complex field,
the variation $\psi^* \mapsto \psi^* + (\delta\psi)^*$ changes the term
by $\int_A\bigl((\delta\psi)^* \cdot D_\nabla\psi\bigr)$.  Requiring
this to vanish for all $\delta\psi$ gives $D_\nabla\psi = 0$ by non-degeneracy
of $\int_A$ and the dagger structure
([positive definite dagger](#prop:positive-definite-dagger)).

The argument is the routine identification "$T_q$-orbits on the
projective quotient are unique up to reparameterisation".

**Step 1: $T_q$ acts canonically on $\mathbb{P}(V)$.** The
projective-line object $\mathbb{P}(V) = G_q / T_q$ is, by
construction, the quotient of $G_q$ by the right action of $T_q$.
The residual *left* $T_q$-action on $G_q$ descends to a well-defined
$T_q$-action on the quotient, yielding a canonical homomorphism
$T_q \hookrightarrow \mathrm{Aut}_{\mathbf{C}}(\mathbb{P}(V))$. The
image is a one-dimensional connected subgroup, hence a $U(1)$.

**Step 2: the Reeb flow factors through this $T_q$.** By
construction ([Constructive Reeb derivation on Bring's coordinate
ring](#ex:categorical-reeb-brings)), the Reeb generator
$\xi = e_3 \in \mathfrak{su}(2)$ is the infinitesimal generator of
the :refterm[maximal torus]{#maximal-torus} $T_q \subset G_q$. The one-parameter group
$\phi_t = \exp(t \xi) \subset G_q$ is therefore exactly $T_q$
(as a real one-parameter group). Its induced action on
$\mathbb{P}(V) = G_q / T_q$ is the standard $T_q$-action of Step 1.
Hence $\langle \phi_t \rangle = T_q \subset \mathrm{Aut}_{\mathbf{C}}(\mathbb{P}(V))$.

**Step 3: the chart-swap factors through the same $T_q$.** By
[affine-chart origin of $i$ and $q$](#rem:affine-chart-origin-of-i-and-q),
the chart-swap family
$\rho_\varTheta : Z \mapsto e^{i\varTheta} Z$
on the affine coordinate $Z$ of the
[contact affine chart](#def:contact-affine-chart) is the
$U(1)$ acting on $\mathbb{P}(V)$ by scaling the standard affine
chart at $0$. This scaling is, by construction of the projective
quotient $\mathbb{P}(V) = G_q / T_q$, the induced left $T_q$-action
of Step 1 (the $T_q$-grading on the affine coordinate $Z$ has weight
$-1$ for $Z = y x^{-1}$, hence $T_q$ scales $Z$ by a phase). Hence
$\langle \rho_\varTheta \rangle = T_q \subset \mathrm{Aut}_{\mathbf{C}}(\mathbb{P}(V))$.

**Step 4: conclusion.** Both subgroups equal $T_q$ by Steps 2–3, so
they are equal as subgroups of $\mathrm{Aut}_{\mathbf{C}}(\mathbb{P}(V))$.

**Explicit parameterisation (corollary).** The two parameterisations
differ only by a scale and sign determined by SU(2) conventions. With
$\xi = e_3 = \tfrac{i}{2}\mathrm{diag}(1, -1) \in \mathfrak{su}(2)$ and
$Z = y x^{-1}$ ($x$ weight $+\tfrac{1}{2}$, $y$ weight $-\tfrac{1}{2}$, so
$Z$ has $T_q$-weight $-1$), $\exp(t\xi)$ multiplies $x$ by $e^{it/2}$ and
$y$ by $e^{-it/2}$, so the flow acts as

$$
  \phi_t \cdot Z  =  e^{-it}\, Z  =  \rho_{-t}(Z)
  \qquad (\text{equivalently } \varTheta = -t),
$$

a phase rotation, as Steps 2–4 require. The real diagonal element
$\tfrac{1}{2}\mathrm{diag}(1,-1) = -i\xi$ lies in the complexification
$\mathfrak{sl}_2(\mathbb{C})$, not in $\mathfrak{su}(2)$; its flow
$Z \mapsto e^{-t} Z = \rho_{it}(Z)$ is a real dilation, outside $T_q$.
The two are related by the Wick rotation $t \mapsto -it$, under which
real dilation time corresponds to the imaginary chart-swap angle
$\varTheta = i\,t$ (the Bargmann–Hall–Wightman forward-tube reading). $\square$

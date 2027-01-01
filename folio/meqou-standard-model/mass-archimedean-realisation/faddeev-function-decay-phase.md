Let $S(q_0)$ be a real function that is odd under the bar involution and describes a decay. Its natural carrier is not the compact product $\Phi_q$ but Faddeev's non-compact function $\Phi_b$, the modular double. What is open is the **argument-identification map**: a map $q_0 \mapsto z(q_0)$ from the :refterm[aether]{#meqou-annexes:aether} parameter to the logarithm of the meridian holonomy, such that the fibre-branch Faddeev
phase at the identified argument reproduces $S$:

$$
  \arg \Phi_{b(q_0)}\bigl(z(q_0)\bigr) \;=\; S(q_0),
  \qquad
  b(q_0) \;=\; \sqrt{\tfrac{\ln q_0}{2\pi}}.
$$

The identification is taken as a hypothesis parametrized by the argument
map itself: a bare existence claim ($\forall q_0\, \exists z$) would be
near-vacuous by pointwise choice against the unbounded continuous phase, so
the hypothesis carries the structural map as a parameter, and it is not
asserted to hold. Two consequences are derived unconditionally from the
hypothesis:

1. (**Unimodular readout.**) At the identified argument the $\Phi_b$
   value is the pure phase $e^{i S(q_0)}$ — $S(q_0)$ is the argument of
   a $\sigma$-unitary
   ([unitary phases are bar-odd](#prop:phi-b-unitary-bar-odd)).

2. (**Zero crossing, conditional on a sign change.**) *If* $S$ is
   continuous on $q_0 > 1$ and changes sign there, the intermediate value
   theorem gives a $q^{*}$ with $S(q^{*}) = 0$, and there the $\Phi_b$
   readout is $1$. No such sign change is established. (The onward
   identification of this $S$-channel with the resurgent monodromy datum
   $A_\omega$ has no literature support and is not derivable.)

**The fibre branch ($\lvert q \rvert = 1$, real $b$) and construction status**

The physical regime of the bar-odd face is the **fibre branch**: real
$b$, where the modular parameter $q_b = e^{i\pi b^2}$ satisfies
$\lvert q_b \rvert = 1$ and equals the pure phase $e^{i \ln q_0 / 2}$ at
the aether map. On
this branch the modular-double product diverges and the construction is
the real single integral defining $\Phi_b$, whose structural laws —
self-duality $\Phi_{b^{-1}} = \Phi_b$, unitarity
$\lvert \Phi_b \rvert = 1$, the inversion relation, and
$\sigma$-unitarity $\Phi_b \cdot \overline{\Phi_b} = 1$ — hold for the
defined object unconditionally. By the rigidity clause of
([unitary phases are bar-odd](#prop:phi-b-unitary-bar-odd)), the
fibre-branch $\Phi_b$ is an intrinsically bar-odd carrier.

Of the two analytic identifications behind the construction, the
**integrability** of the Faddeev kernel is an unconditional
theorem: the near-$0$ piece (the
$-2z/t^2$ subtraction cancels the pole, via the two-sided cubic $\sinh$
estimates and a global $\lvert \sin y - y \rvert \le 2\lvert y \rvert^3$
bound), the exponential-domination tail on $[1, \infty)$,
and hence integrability on all of
$(0, \infty)$ are all hypothesis-free —
the two standard majorant facts ($e^{-bt}$ and $t^{-2}$ integrable on
$[1, \infty)$) are standard facts, not assumptions. The
**definition-to-contour identity** is a theorem too. For $b > 0$ and
$0 < \mathrm{Re}\, w < b + b^{-1}$ put

$$
  G_b(w) \;=\; \exp\Bigl(-\int_{\mathbb{R} + ic}
    \frac{e^{wt}}{(e^{bt} - 1)(e^{t/b} - 1)}\,\frac{dt}{t}\Bigr),
$$

with $c > 0$ small enough that the line runs below the other poles. Then
$\Phi_b(x) = 1 / G_b\bigl(\tfrac{b + b^{-1}}{2} - ix\bigr)$ for every real $x$.
To see this, subtract from the integrand a rational function with the same polar
part at $t = 0$ and its only other pole below the real axis. That function has
integral zero along the line, which runs above all its poles. The remainder has
no pole between the line and the real axis, so its line moves down to the real
axis, where the odd part cancels. The even part is the kernel in the real integral for $\Phi_b$ plus a
multiple of $1/(1 + t^2)$, and the multiple gives the terms $\pi x^2/2$ and
$\pi(b^2 + b^{-2})/24$ of the phase. The two shift
equations of $G_b$ continue it to a meromorphic function of $w$, so $\Phi_b$
extends to a full Faddeev $\Phi_b$ on $\mathbb{C}$ satisfying both
modular-double shift equations.

**Binding channel: conditional only**

The identification of the bar-odd face with the decay observable
$\mathfrak{Q}_\beta = \mathrm{Im}\,\mathfrak{V}$ — and with it any
"decay equals binding" reading of the Gram-ghost mode — is conditional
on the complex-volume unification
([binding–$Q_\beta$ complex volume](#meqou-geometry-and-mass:conj:binding-qbeta-complex-volume)).
$\Phi_b$ touches binding **only** through that unproven channel
identity; no statement here assumes it. The channel is taken as an
explicit hypothesis ($u(q_0)$ map + deformed volume + the identity
$S = \mathrm{Im}\,\mathfrak{V}(u(q_0))$), and its composition with the
argument-identification map is derived, not assumed: the $\Phi_b$ phase then
equals the imaginary part of the deformed volume, equivalently a deformed
Chern–Simons phase, and the sign flip of $S$ forces an aether point with
vanishing deformed Chern–Simons part.

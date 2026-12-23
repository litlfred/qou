The proof compares two algebra maps from $H_n(q)$ onto $TL_{n+1}(\delta)$. The first is
the quotient by the trace radical. Its target is identified with Temperley–Lieb by a
dimension count, and on generators it is $\sigma_i \mapsto q - e_i$. The second is the
skein quotient $\pi$ precomposed with $\theta$. A one-line computation shows that it also
sends $\sigma_i \mapsto q - e_i$. Two algebra maps that agree on generators are equal, so
they have the same kernel, and unwinding $\theta$ gives $\ker\pi = \theta(\mathrm{rad})$.
The twist is needed because the two quotients single out opposite eigenvalues of
$\sigma_i$. The trace keeps the shapes with at most two rows, where $\sigma_i$ acts by
$q$ on a pair in a common row. The skein relator $U_i = q\sigma_i + 1$ vanishes on the
other eigenvalue $-q^{-1}$. The map $\theta$ exchanges $q$ and $-q^{-1}$.

Throughout, $K$ has characteristic zero, $q \ne 0$ is not a root of unity, and
$\mathrm{tr}$ is the Markov trace at $z = q^3/(q^2+1)$. Some of the results used below are stated
over $\mathbb{C}$. They hold over $K$: the algebras, the trace and the seminormal
matrices are defined over the subfield $\mathbb{Q}(q) \subseteq K$, this subfield embeds in $\mathbb{C}$
with $q$ going to a number that is not a root of unity, and ranks and dimensions of linear
systems do not change when a field is extended.

**Step 1: $\theta$ is an algebra involution.** Put $h = q - q^{-1}$. The relation
$\sigma_i^2 = h\sigma_i + 1$ yields $\sigma_i(\sigma_i - h) = 1$, so
$-\sigma_i^{-1} = h - \sigma_i$. The elements $\tau_i = h - \sigma_i$ satisfy the same
relations as the $\sigma_i$. For the quadratic relation,
$\tau_i^2 = h^2 - 2h\sigma_i + (h\sigma_i + 1) = h\tau_i + 1$. Far commutation is
immediate. For the braid relation, expanding $\tau_1\tau_2\tau_1 - \tau_2\tau_1\tau_2$
leaves $-h^2(\sigma_1 - \sigma_2) + h(\sigma_1^2 - \sigma_2^2)$, and the quadratic
relation turns the second term into $h^2(\sigma_1 - \sigma_2)$, so the difference is
zero. Hence $\sigma_i \mapsto h - \sigma_i$ extends to an algebra endomorphism $\theta$,
and $\theta^2 = \mathrm{id}$ on generators, so $\theta$ is an involution. On the two
eigenvalues it acts by $q \mapsto h - q = -q^{-1}$ and back.

**Step 2: $H_n(q)/\mathrm{rad} \cong TL_{n+1}(\delta)$ with
$\sigma_i \mapsto q - e_i$.** The radical is a two-sided ideal, because
$\mathrm{tr}$ is cyclic. Constructing a surjection from Temperley–Lieb onto the quotient and
counting dimensions establishes the isomorphism.

*A surjection $TL \to H/\mathrm{rad}$.* Let $\rho$ be the representation of
$H_n(q)$ on $V^{\otimes(n+1)}$ with $\dim V = 2$ of [quantum Schur–Weyl duality](#prop:quantum-schur-weyl-duality). In it,
$q - \rho(\sigma_i)$ is the action of the Temperley–Lieb generator $e_i$ on the $i$-th and
$(i+1)$-th tensor factors, so the elements $q - \rho(\sigma_i)$ satisfy all the
Temperley–Lieb relations; they are checked in the proof of [the Jones–Markov theorem](#thm:jones-markov-trace). The Markov trace at this $z$ is a normalised quantum trace in
this representation, by [the construction of the trace](#thm:markov-trace-ring-level):
$\mathrm{tr}(x) = (1+q^2)^{-(n+1)}\,\mathrm{Tr}(D^{\otimes(n+1)}\rho(x))$
for a diagonal $D$ with $\mathrm{Tr}\,D = 1 + q^2$. So if $\rho(x) = 0$, then
$\mathrm{tr}(xy) = 0$ for every $y$, that is $\ker\rho \subseteq \mathrm{rad}$.
Therefore every Temperley–Lieb relation, evaluated at $e_i \mapsto q - \sigma_i$, holds
modulo $\mathrm{rad}$. This gives an algebra map
$\psi \colon TL_{n+1}(\delta) \to H_n(q)/\mathrm{rad}$ with $e_i \mapsto q - \sigma_i$.
It is surjective, because $\sigma_i = q - (q - \sigma_i)$.

*Dimensions.* The Jones normal forms span $TL_{n+1}$ and there are $C_{n+1}$ of them,
which is shown in the proof of [the Jones–Markov theorem](#thm:jones-markov-trace). So
$\dim TL_{n+1} \le C_{n+1}$. On the other side, by
[the semisimplicity criterion](#prop:hecke-semisimple-criterion), part (ii), $H_n(q)$ is split
semisimple with blocks $\mathrm{End}(V_\lambda)$, $\lambda \vdash n+1$, and
$\mathrm{tr} = \sum_\lambda y_\lambda\chi_\lambda$. The trace form of each matrix block
is nondegenerate. So an element lies in $\mathrm{rad}$ exactly when its components
vanish in every block with $y_\lambda \ne 0$, and
$H_n(q)/\mathrm{rad} \cong \bigoplus_{y_\lambda \ne 0}\mathrm{End}(V_\lambda)$. By
the formula $y_\lambda = s_\lambda(q, q^{-1})/[2]_q^{\,n+1}$ of
[the Jones–Markov theorem](#thm:jones-markov-trace), of which
[the vanishing of the antisymmetriser weight](#prop:convention-d-kills-antisymmetriser)
is the first case,
$y_\lambda$ vanishes identically for three or more rows. It equals
$[n-2k+2]_q/[2]_q^{\,n+1}$ for $\lambda = (n+1-k, k)$, which is nonzero because $q$ is
not a root of unity. The squared dimensions of the two-row shapes sum to $C_{n+1}$. A
surjection from a space of dimension at most $C_{n+1}$ onto one of dimension $C_{n+1}$
is bijective. So $\psi$ is an isomorphism, and the composite
$\Phi \colon H_n(q) \to H_n(q)/\mathrm{rad} \xrightarrow{\psi^{-1}} TL_{n+1}$ has
$\ker\Phi = \mathrm{rad}$ and $\Phi(\sigma_i) = q - e_i$.

**Step 3: $\pi\circ\theta = \Phi$.** The identity $\pi(q\sigma_i + 1) = q e_i$ yields
$\pi(\sigma_i) = e_i - q^{-1}$. Hence

$$
  \pi(\theta(\sigma_i)) \;=\; h - (e_i - q^{-1}) \;=\; q - e_i \;=\; \Phi(\sigma_i).
$$

Both sides are algebra maps out of $H_n(q)$, which is generated by the $\sigma_i$, so
$\pi\circ\theta = \Phi$. Taking kernels, and using $\theta^{-1} = \theta$, gives
$\theta(\ker\pi) = \ker(\pi\circ\theta) = \mathrm{rad}$. Applying $\theta$ once more
gives $\ker\pi = \theta(\mathrm{rad})$.

**Step 4: the untwisted inclusion fails at $n = 2$.** Let $U_i = q\sigma_i + 1$ and
$r = U_1U_2U_1 - q^2U_1 \in H_2(q)$. Then
$\pi(r) = q^3(e_1e_2e_1 - e_1) = 0$, so $r \in \ker\pi$. To decide whether
$r \in \mathrm{rad} = \ker\Phi$, compute $\Phi(U_i) = q(q - e_i) + 1 = a - q e_i$ with
$a = q^2 + 1$. In $TL_3(\delta)$ the five elements $1, e_1, e_2, e_1e_2, e_2e_1$ span,
and $\dim TL_3 = C_3 = 5$ by Step 2, so they form a basis. Every product of at least one
$e_i$ lies in the span of the last four. So the coefficient of $1$ in $\Phi(r)$ comes
only from the scalar terms:

$$
  a^3 - q^2 a \;=\; (q^2+1)\bigl((q^2+1)^2 - q^2\bigr) \;=\; (q^2+1)(q^4+q^2+1).
$$

This is nonzero, since $q^4 + q^2 + 1 = (q^6 - 1)/(q^2 - 1)$ and $q$ is not a root of
unity. Hence $\Phi(r) \ne 0$ and $r \notin \mathrm{rad}$. The same scalar is the action
of $r$ on the one-row block $(3)$, where every $\sigma_i$ acts by $q$. That block has at
most two rows, so it survives in the trace quotient, and the skein relator does not
vanish on it. ∎

*A **:defterm[confined particle]{#confined-particle}** is a tuple*

$$
  P \;=\; (\mathrm{name},\ \ell,\ [K]_M,\ n_0)
$$

*where:*

1. *$\mathrm{name}$ is a symbol drawn from a fixed registry of particle shortcuts.*
2. *$\ell \in \mathbb{Z}_{\ge 0}$ is the **:refterm[confinement level]{#confinement-level}** (quark = 0, nucleon = 1, atom = 2, molecule/compound = 3, $\ldots$).*
3. *$[K]_M$ is the **Markov-equivalence class** of a closed braid $K$. It is represented canonically by the Gröbner–Shirshov normal form of its associated Hecke element $T_w \in H_{n_0}(q)$.*
4. *$n_0$ is the **coarse strand count** at level $\ell$: the minimal number of strands needed to express $K$ as a closed braid at its own level.*

*The class $[K]_M$ is not intrinsically confined at any particular $q$. Confinement is a $q$-indexed predicate $\mathrm{confined}(P, q)$ on the finished element $T_w$. Let $y_\lambda \ge 0$ be the shadow prices of the [confinement SDP](#prop:confinement-sdp), and let $\chi_\lambda = \operatorname{tr} \pi_\lambda$ be the character of the Wedderburn block $\lambda$ of $H_{n_0}(q)$. Then $\mathrm{confined}(P, q)$ holds if and only if $\chi_\lambda(T_w) \ge 0$ on every block with $y_\lambda > 0$. This is constraint (1) of the SDP, per-block Frobenius positivity, read on the word. A confined particle is **stable at $q$** if and only if it is additionally Frobenius-non-degenerate there.*

**Endpoint rule.**
*A computation that produces a particle, such as a $\gamma\gamma$ production or a Gröbner–Shirshov reduction, is a finite sequence $x_0, x_1, \ldots, x_m$ of elements of $H_{n_0}(q)$. Each term is obtained from the previous one by a photon insertion or by a normal-form rewrite. The computation is **confined** when its input $x_0$ and its output $x_m$ are confined. No condition is placed on the interior terms $x_1, \ldots, x_{m-1}$. A normal-form rewrite does not change the element, so it cannot change confinement; only a partial product can be unconfined.*

*Write $V = \sigma_0\sigma_1^{-1}$ for the neutral pair-production vertex. For $1 < q \le 23/20$ and $y_{(2,1)} > 0$, the powers $V^k$ with $k \le 7$ are confined exactly at $k = 0, 3, 6$. The Borromean core $V^3$ is therefore produced from the vacuum through the two unconfined steps $V$ and $V^2$. If every step had to be confined, no non-trivial power of $V$ could be reached from the vacuum.*

**Canonical representative.**
*Among all closed-braid words in $[K]_M$, one chooses the one with the shortlex-minimal Gröbner–Shirshov normal form as the canonical representative $\mathrm{GS}(P)$. One computes the witness data $k_{\max}(P, q)$ on this representative. Two particles are equal if and only if their names are equal, which occurs if and only if $\mathrm{GS}(P_1) = \mathrm{GS}(P_2)$.*

**Archimedean specialisation.** What follows sits on the archimedean side of the algebraic→archimedean wall. It invokes real- or complex-analytic constructs. Any generic categorical identities it draws on remain valid over an abstract coefficient ring; only their archimedean realisation is specialised here.

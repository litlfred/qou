Let $\pi_V = \varTheta_A \wedge \iota_\xi$ be the :refterm[contact projection]{#contact-projection} of the [categorical Reeb derivation](#def:categorical-reeb), assumed idempotent, and $\pi_H = \mathrm{id} - \pi_V$. Given fixed $d$, $\pi_V$, and $q$, the
[categorical $q$-exterior derivative](#def:categorical-q-ext-deriv)

$$
  d_q \;=\; q^{-1} d + (1 - q^{-1})  \pi_V \circ d
$$

is the unique morphism $D \colon \Omega^k(A) \to \Omega^{k+1}(A)$ satisfying:

1. $\pi_H \circ D = q^{-1}\, \pi_H \circ d$: the horizontal part of the output is the horizontal part of $d$, rescaled by $q^{-1}$;
2. $\pi_V \circ D = \pi_V \circ d$: the vertical part of the output is the vertical part of $d$.

Equivalently, $d_q = T_q \circ d$ with $T_q = q^{-1}\pi_H + \pi_V$. The conditions constrain the components of the output of $d_q$, not its restriction to horizontal or vertical inputs: for any form $\alpha$, $d_q\alpha - q^{-1}d\alpha = (1 - q^{-1})\,\pi_V d\alpha$, which need not vanish when $\alpha$ is horizontal.

**Archimedean specialisation.** What follows sits on the archimedean side of the algebraic→archimedean wall: it invokes real- or complex-analytic constructs: real-valued physical observables, real-analytic bounds, transcendental constants, or numerical evaluation at the :refterm[aether parameter]{#aether-parameter} $q_0$. Any generic categorical or $q$-deformation identities it draws on remain valid over an abstract coefficient ring; only their archimedean realisation is specialised here.

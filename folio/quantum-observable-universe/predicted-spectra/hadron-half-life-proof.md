The [half-life](#def:hadron-half-life) is defined through a rate built from five factors. What needs justification is that each factor is well defined, that the ones fixed by the algebra have the stated closed forms, and that the dependence statement at the end of the definition is correct: the rate depends on $q$ and the unit $\mu_0$, on the strand charges and $c_{\mathrm{em}}$ only through $t_2$, and on nothing else once the nucleus and its phase-space input $f(Q)$ are given. Each factor is examined in turn to record whether it is computed from $q$ or supplied as an input.

**Decay rate from $q$ and $\mu_0$**

The torus knot $T_{3,5}$ mediates beta decay ([beta decay as crossing change](#def:beta-decay-skein), [force identification](#rem:force-knot-identification)). The $T_{3,5}$ braid $(\sigma_1\sigma_2)^5$ inserts at the converting quark. Its $10$ crossings partition into the electron word $e^- = \sigma_0\sigma_1\sigma_0$ ($3$, an explicit braid factor of the vertex), the neutrino unknot ($0$), and the nuclear re-reduction residue ($7$). The fundamental weak coupling is the weak vertex form factor $\mathcal{W}_2(q)$, the two-term Lagrangian trace of the $T_{3,5}$ braid word on three strands.

The decay rate is

$$
  \Gamma_\beta(p, A)
  = 
  \frac{|\mathcal{W}_2(q)|^2 \cdot \mu_0}{2\pi^3}
   \cdot 
  [2]_q
   \cdot 
  |\mathcal{M}_q|^2
   \cdot 
  f(Q).
$$

Each factor of the rate is evaluated in sequence.

1. **Weak vertex form factor** $\mathcal{W}_2(q) = t_1 + c_{\mathrm{em}}\,t_2$, the two-term Lagrangian trace of $X = (\sigma_1\sigma_2)^5$ on $V^{\otimes 3}$, $V = \mathrm{span}(u, d)$. With $W_m$ the weight spaces ($m = \#u - \#d$) and $\rho$ the Jimbo representation,

   $$
     t_1 = \frac{1}{[2]_q^3}\sum_m q^m\,\mathrm{Tr}_{W_m}\rho(X),
     \qquad
     t_2 = \frac{1}{[2]_q^3}\sum_m q^m\,\mathrm{Tr}_{W_m}\bigl(E(Q)^{\mathrm{conn}}\rho(X)\bigr).
   $$

   Here $Q = \sum_{i<j} Q_i Q_j$ is the all-pairs charge insertion, $E$ its expectation onto the commutant of $H_3(q)$ on $W_m$, and $E(Q)^{\mathrm{conn}}$ its part with the scalar $\mathrm{Tr}_{W_m}Q/\dim W_m$ removed.

   - **One-term part.** $t_1$ is the Markov trace at $z = q^3/(q^2+1)$, $t_1 = \mathcal{W}(q) = q^2(q^{12} + q^8 - 1)/(q^2+1)^2$, with $\mathcal{W}(1) = 1/4$. The vanishing of the rate in the classical limit $q \to 1$ is carried by the $q$-prefactor of the rate, which is zero at $q = 1$, and not by the vertex factor.
   - **Connected part.** $W_{\pm 3}$ are one-dimensional, so they contribute nothing to $t_2$. On $W_{\pm 1}$ the trivial isotypic idempotent is $P_{(3)} = v v^{\mathsf T}/(q^4+q^2+1)$ with $v = (1, q, q^2)$. For any diagonal insertion $Q$ the connected expectation is $\kappa\,(\tfrac32 P_{(3)} - \tfrac12)$, where $\kappa = \sum_b Q_b\,(d_b - \tfrac13)$ and $d = (1, q^2, q^4)/(q^4+q^2+1)$. Since $\mathrm{Tr}(P_{(3)}\rho(X)) = q^{10}$ and $\mathrm{Tr}_{W_{\pm 1}}\rho(X) = q^{10} - 1$,

     $$
       t_2 = \frac{(q\,\kappa_+ + q^{-1}\kappa_-)(2q^{10} + 1)}{2\,[2]_q^3}.
     $$

   - **When the correction vanishes.** If the three vertex strands carry one charge type, $Q$ is constant on each $W_m$, so $\kappa_\pm = 0$ and $\mathcal{W}_2 = \mathcal{W}$ for every $c_{\mathrm{em}}$. It also vanishes for every colouring under the colour-block projection, where only braids that keep quark strands with quark strands enter $E$.
   - **When it does not.** With mixed quark and lepton strands under the $H_3$ projection, $t_2 \neq 0$ and $t_2 \propto q^2 - 1$. It depends on which strand carries which charge. Write Q for a quark strand and L for a lepton strand. With quark charges $(u, d) = (\tfrac23, -\tfrac13)$ and lepton charges $(\nu, e^-) = (0, -1)$:

     | strands $(0, 1, 2)$ | $t_2$ |
     |---|---|
     | $(\mathrm{Q}, \mathrm{Q}, \mathrm{Q})$ or $(\mathrm{L}, \mathrm{L}, \mathrm{L})$ | $0$ |
     | $(\mathrm{L}, \mathrm{Q}, \mathrm{Q})$ | $-2q^2(q^2-1)(2q^{10}+1)/\bigl(9(q^2+1)^3\bigr)$ |
     | $(\mathrm{Q}, \mathrm{L}, \mathrm{L})$ | $+2q^2(q^2-1)(2q^{10}+1)/\bigl(9(q^2+1)^3\bigr)$ |
     | $(\mathrm{Q}, \mathrm{Q}, \mathrm{L})$ | $\dfrac{q^2(q^2-1)(2q^{10}+1)(q^4+4q^2+1)}{9(q^2+1)^3(q^4+q^2+1)}$ |
     | $(\mathrm{L}, \mathrm{L}, \mathrm{Q})$ | the negative of $(\mathrm{Q}, \mathrm{Q}, \mathrm{L})$ |
     | $(\mathrm{Q}, \mathrm{L}, \mathrm{Q})$ | $\dfrac{q^2(q^2-1)^3(2q^{10}+1)}{9(q^2+1)^3(q^4+q^2+1)}$ |
     | $(\mathrm{L}, \mathrm{Q}, \mathrm{L})$ | the negative of $(\mathrm{Q}, \mathrm{L}, \mathrm{Q})$ |

     Each entry has the factor $q^2 - 1$, so the correction vanishes in the classical limit. The relative sensitivity of the rate to $c_{\mathrm{em}}$ at $c_{\mathrm{em}} = 0$ is $2t_2/t_1$.
     Their numerical values are compared in the half-life comparison.

   The rate therefore depends on three inputs: the coefficient $c_{\mathrm{em}}$, the charges on the three vertex strands, and the projection that defines $E$ once lepton strands are present. No value of any of them is chosen. When the three strands carry one charge type, $\mathcal{W}_2 = t_1$ is a rational function of $q$ alone.
2. **$q$-integer modulation** $[2]_q = q + q^{-1}$. This is the categorical dimension of the $\mathrm{SU}_q(2)$ fundamental representation, a function of $q$ alone. At $q = 1$ it is the classical factor $2$.
3. **$q$-deformed matrix element** $|\mathcal{M}_q|^2$. This is the Markov trace ratio between parent and daughter Gröbner--Shirshov normal forms ([trace ratio observable](#prop:trace-ratio-observable)):

   $$
     |\mathcal{M}_q|^2
     = 
     s^2
      \cdot 
     \prod_{i=0}^{p}
     \left|
       \frac{\hat{V}_i^{\mathrm{par}}}{\hat{V}_i^{\mathrm{dau}}}
     \right|^2
   $$

   Here $s^2 = (q^{1/2} - q^{-1/2})^2$, and each Markov-traced generator volume $\hat{V}_i = z \cdot a_i + b_i$ is a rational function of $q$ by the [factorization theorem](#thm:markov-trace-factorization), so this factor depends only on $q$ and on the parent and daughter nuclei. Generators beyond $p$ are shared by parent and daughter and cancel in the ratio, which is why the product stops at $p$.
4. **Phase-space integral** $f(Q)$. The $Q$-value ([transition energy](#def:Q-value-transition)) is the categorical action difference $Q = \mathfrak{S}_q(\mathrm{par}) - \mathfrak{S}_q(\mathrm{dau}) - \mathfrak{S}_q(e)$. At $q = 1$ it reduces to the classical energy balance $M_{\mathrm{par}} - M_{\mathrm{dau}} - m_e$. The action of each nucleus is evaluated at $q$ via the skein resolution of its composite link ([skein generation](#prop:skein-generation)) and the pair Skein mass formula ([pair Skein mass formula](#lem:pair-skein-mass-formula)), $\mathcal{S}_{ab}(q) = (q^3\mu_a + q^{-1}\mu_b)/(q^2+1)$. The dependence of $f$ on $Q$ is not derived: the classical fifth-power Sargent law $f(Q) \propto Q^5$ is an empirical rule, and the proposition takes $f(Q)$ as an input.
5. **Dimensional scale** $\mu_0$. This energy converts Skein units to physical units of energy and time; it fixes the scale of $\Gamma_\beta$ and leaves every ratio of rates unchanged. It is not a free unit: once $\hbar$ and $c$ are fixed, one unit of scale survives and $\mathrm{Cal}_e$ fixes it ([no free scale](#prop:no-free-scale)), so $\mu_0$ is $m_e c^2$ times a pure number depending on $q$. The number follows from factor 4. There the $Q$-value is a difference of categorical actions, one of which is the electron's $\mathfrak{S}_q(e)$, and $\mu_0$ converts these Skein units to energy; so the electron's action converts to the electron mass, $\mathfrak{S}_q(e)\,\mu_0 = m_e c^2$, and

$$
  \mu_0 \;=\; \frac{m_e c^2}{\mathfrak{S}_q(e)}.
$$

   The pure number is therefore $1/\mathfrak{S}_q(e)$, the inverse action of the electron word $\sigma_0\sigma_1\sigma_0$. The action is taken in the normalisation of the mass tower, $\mathfrak{S}_q(e) = q(q-1)$, so $\mu_0$ is the mass-tower energy unit of the [energy-scale remark](#rem:energy-scale-planck),

$$
  \mu_0 \;=\; E_0 \;=\; \frac{m_e c^2}{q(q-1)},
$$

   and the pure number is $1/(q(q-1))$. The crossing energy $3\mathfrak{E}_\times$ of the three crossings of $\sigma_0\sigma_1\sigma_0$ is not this action.

**Conclusion.** Collecting the factors, $[2]_q$, $|\mathcal{M}_q|^2$ and, for a uniform charge assignment, $\mathcal{W}_2 = t_1$ are functions of $q$ and the two nuclei; $\mu_0$ sets the units; and $f(Q)$ is an input evaluated at a $Q$-value that is itself computed at $q$. For mixed strands the only further dependence enters through $c_{\mathrm{em}}\,t_2$, which is the dependence the definition states. The rate formula itself is the defining model and is not derived from the categorical action.

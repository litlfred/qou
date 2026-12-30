**Conditional on Borromean quark conjecture.**
*The $Q$-value of free :refterm[neutron]{#categorical-neutron} $\beta^-$-decay $n \to p + e^- + \bar\nu_e$ is derived symbolically from the categorical three-calibration inputs $m_e$ ($H^0$) and $q_0$ ($H^1$). The value $\mathfrak{Q}_\beta(n)$ ($H^2$) is the $\beta$-decay datum being predicted, not used as input.*

**Single-wrap normal-form computation**

A single wrap of typed crossings in $H_3(q)$ represents the proton and neutron. Let $h = q - q^{-1}$. A $uu$ crossing is $\sigma$, a $dd$ crossing is $\sigma^{-1} = \sigma - h$, and a mixed $ud$ crossing is the average $\tfrac12(\sigma + \sigma^{-1}) = \sigma - \tfrac h2$.

This typed-crossing assignment is the only input in the construction that tells $u$ from $d$. It is a definition, not a derived result. No weight-preserving operator that commutes with the isospin lowering operator $F_3$ separates $uud$ from $udd$ beyond the pivot factor.

**Proton** $[u, u, d]$: the typed crossing operators give:
$$
  L_+ - \tfrac{h}{2}\sigma_0
$$

**Neutron** $[u, d, d]$:
$$
  L_+ - h\sigma_0 - \tfrac{h}{2}\sigma_1 + \tfrac{h^2}{2}\gamma
$$

**Symbolic $\Delta$**

$$
  \Delta
  =
  n - p
  =
  \tfrac{h^2}{2}\gamma - \tfrac{h}{2}\sigma_0 - \tfrac{h}{2}\sigma_1.
$$

The $L_+$ and $L_-$ contributions cancel exactly because both nucleons share the same Hopf content at single wrap. In characters, $\chi_{(2,1)}(\Delta) = 0$: the two nucleons have the same two-dimensional character, and the difference lives in the one-dimensional characters, $\chi_{(3)}(\Delta) = -\tfrac hq\,\chi_{(3)}(p)$ and $\chi_{(1,1,1)}(\Delta) = hq\,\chi_{(1,1,1)}(p)$, with $\chi_{(3)}(p) = \tfrac{q^2+1}{2}$ ([trace difference](#prop:deuteron-binding-dressing-proton-net)).

**$Q$-value from two inputs**

The energy scale $E_0 = m_e / \bigl(q_0(q_0 - 1)(1 - \hbar_q^2)\bigr)$, with $\hbar_q = 1 - q_0^{-1}$, converts dimensionless differences to MeV. This tower-summed form is the canonical energy scale, though the first-principles derivation of its geometric series remains open. The functional applied to $\Delta = n - p = \tfrac{h^2}{2}\gamma - \tfrac{h}{2}\sigma_0 - \tfrac{h}{2}\sigma_1$ is the Markov trace at $z = q^3/(q^2+1)$, which sends $\gamma \mapsto 1$ and $\sigma_i \mapsto z$:

$$
  \mathfrak{Q}_\beta
  =
  \bigl|\mathrm{tr}_M(\Delta)\bigr| \times E_0
  =
  \Bigl|\frac{h^2}{2} - h\,z\Bigr|\,\frac{m_e}{q(q-1)(1-\hbar_q^2)}
  =
  \frac{h\,(q^4+1)}{2q\,(q^2+1)}\,\frac{m_e}{q(q-1)(1-\hbar_q^2)}.
$$

Only the trivial channel contributes: $\mathrm{tr}_M(\Delta) = y_{(3)}\chi_{(3)}(\Delta)$ with $y_{(3)} = (q^4+1)/(q^2+1)^2$.

At $z = q^3/(q^2+1)$ the sign block $(1^3)$ has trace weight $0$, so $\mathrm{tr}_M$ evaluates $\Delta$ modulo the trace radical. Although $\Delta$ has a non-zero sign-block projection (every $\sigma_i$ acts there by $-q^{-1}$, giving $\tfrac{h^2}{2} + \tfrac{h}{q} = \tfrac12(q^2 - q^{-2})$), that component lies in the radical and every representative with the same two-row projection yields the same value.

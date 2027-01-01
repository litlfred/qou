**Conditional on [Inter-nucleon Hecke channel assignment from Bring color-tube weighting](#conj:inter-nucleon-channel-color-tube).**
*This is a reading, not a theorem. Charge conjugation $C$ is read as the **flavor swap on color sheets** that exchanges each quark flavor with its antimatter-conjugate:*

$$
  C \;:\;
  \begin{cases}
    u \;\longleftrightarrow\; \bar u, \\
    d \;\longleftrightarrow\; \bar d,
  \end{cases}
$$

*applied independently to each of the three color sheets of every nucleon-coloured braid strand. The :refterm[proton]{#categorical-proton} flavor triple $(u, u, d)$ maps to $(\bar u, \bar u, \bar d)$ (the antiproton); the :refterm[neutron]{#categorical-neutron} flavor triple $(u, d, d)$ maps to $(\bar u, \bar d, \bar d)$ (the antineutron). $C$ is an involution ($C^2 = \mathrm{id}$). That it commutes with the color-tube weighted averaging is part of the reading, because no weight tensor is defined yet in [Inter-nucleon Hecke channel assignment from Bring color-tube weighting](#conj:inter-nucleon-channel-color-tube).*

**Separating $C$ from the CPT composite**

The framework historically collapses C, P, T into the single bar-involution [Bar-involution and its $P_{\mathrm{avg}}$ / $P_{\mathrm{skew}}$ projections](#meqou-foundations:def:bar-involution) on Hecke generators ($q \mapsto q^{-1}$ together with $\sigma_i \mapsto \sigma_i^{-1}$). That conflation suppresses the **distinct categorical sources** of the three discrete symmetries:

| Symmetry | Categorical source | Acts on |
|----------|--------------------|---------|
| **C** | flavor swap on color sheets | quark-flavor content of nucleon braid strands |
| **P** | mirror reflection of braid diagram | writhe / signed-crossing classification ([signed-crossing bar-involution classification](../stochastic-mechanics/bar-involution-table3-data.md)) |
| **T** | Markov-trace word reversal | trace-cyclicity dual |

On Markov traces, the bar-involution $q \mapsto q^{-1}$, $\sigma_i \mapsto \sigma_i^{-1}$ acts as the **composite CPT** in this categorisation, not as C alone. As maps of $H_n(q)$ it does not factor this way: the mirror $\sigma_i \mapsto \sigma_i^{-1}$ is an algebra map only together with $q \mapsto q^{-1}$, so $P$ is already the bar-involution, and $T$ is the non-trivial anti-involution $\sigma_w \mapsto \sigma_{w^{-1}}$. The C-component acts on the color sheets, orthogonal to P (braid-diagram mirror) and T (trace reversal).

**What is proved and what is read**

The reading relies on the color-sheet flavor structure posited in the conjecture [Inter-nucleon Hecke channel assignment from Bring color-tube weighting](#conj:inter-nucleon-channel-color-tube). Specifically:

1. **C is well-defined.** The flavor-content map $(F_1, F_2) \mapsto (\bar F_1, \bar F_2)$ commutes with the color-tube weight tensor $W_{c_1 c_2}(F_1, F_2)$—i.e. $W_{c_1 c_2}(\bar F_1, \bar F_2) = W_{c_1 c_2}(F_1, F_2)$ (the weights are flavor-conjugation invariant). This is more than the crossing needs: when $\sum W = 1$, and $2$ and $q - q^{-1}$ can be cancelled, the weighted crossing depends on $W$ only through the signed sum $\sum_{c_1, c_2} W_{c_1 c_2}\,\epsilon_{c_1 c_2}$. So $C$ leaves the crossing unchanged exactly when it leaves that sum unchanged, and this does not force the entries of $W$ to be invariant.
2. **C is an involution.** Each color sheet flips back to its original flavor under two applications.
3. **CPT factors on traces.** For the Markov trace, $\mathrm{tr} \circ \overline{(\cdot)} = \mathrm{tr} \circ (C \circ P \circ T)$: $C$ acts on colour-sheet labels only, so it fixes $H_n(q)$, and word reversal $T$ preserves the Markov trace, so on traces the composite is the mirror $P$, which is the bar-involution of [Bar-involution and its $P_{\mathrm{avg}}$ / $P_{\mathrm{skew}}$ projections](../../meqou-foundations/braids-and-knots/bar-involution.md). Items 2 and 3 hold without any conjecture. Item 1 cannot be stated as a theorem until the weight tensor $W$ is defined.

When all three hold, $C$ constitutes the well-defined Z/2 categorical symmetry on the color-sheet flavor data. On Markov traces the CPT composite factors as $\mathrm{CPT} = C \cdot P \cdot T$ in the natural order.

**Algebraic invariants**

- **Gröbner–Shirshov filtration degree.** Degree zero: $C$ is a $\mathbb{Z}/2$ symmetry on color-sheet labels rather than on Hecke words of positive Coxeter length.
- **Jet order.** Order $h^0$: the $C$-action is independent of $q$ and lifts directly through the color-tube tensor.
- **Bar-symmetry.** $C$ is bar-symmetric: it preserves $q$ and commutes with $\sigma_i \leftrightarrow \sigma_i^{-1}$, since it acts on color-sheet labels rather than on Hecke generators. Composing $C$ with $PT$ yields the bar-involution, while $C$ alone is bar-trivial ([discrete-symmetry bar-involution table](../../meqou-geometry-and-mass/mechanics-of-the-aether/bar-involution-table4-data.md)).

**The reading in summary**

The reading asks for a map $C$ on color-sheet flavors with $C^2 = \mathrm{id}$, with $W_{c_1 c_2}(C F_1, C F_2) = W_{c_1 c_2}(F_1, F_2)$ for all nucleon flavor contents $F_1, F_2$ and color sheets $c_1, c_2$, and with the Markov trace of the bar-involution factoring as $\mathrm{tr} \circ (C \circ P \circ T)$, where $P$ is the braid-diagram mirror and $T$ is the Markov-trace word reversal. These data are supplied by the color-tube weighting once [Inter-nucleon Hecke channel assignment from Bring color-tube weighting](#conj:inter-nucleon-channel-color-tube) is established.

**Downstream consequence**

The matter/antimatter sheet structure on Bring's surface ([Color tube fibers](../../meqou-geometry-and-mass/brings-surface/color-tube-fibers.md)) acquires an induced $C$-action that descends to the $\mathrm{SO}(3)$ fiber.

**Numerical evaluation and open inputs**

At the 50-digit aether deformation parameter $q_0$, the flavor-conjugation involution leaves the color-tube weighted inter-nucleon Hecke generator invariant across all sixteen nucleon pairs in $\{p, n, \bar p, \bar n\}$, in both the diagonal two-dimensional Hecke representation and a non-diagonal conjugate of it, with the $\epsilon$ and $W$ tensors invariant entry by entry under the uniform specialization $W = 1/9$ while the closed form of $W$ remains open.

It can become a statement with a proof once [Inter-nucleon Hecke channel assignment from Bring color-tube weighting](#conj:inter-nucleon-channel-color-tube) supplies a weight tensor.

**Cross-references**

- Upstream class: [Inter-nucleon Hecke channel assignment from Bring color-tube weighting](#conj:inter-nucleon-channel-color-tube)
- [Bar-involution and its $P_{\mathrm{avg}}$ / $P_{\mathrm{skew}}$ projections](../../meqou-foundations/braids-and-knots/bar-involution.md)—the bar-involution = CPT composite identification on Markov traces

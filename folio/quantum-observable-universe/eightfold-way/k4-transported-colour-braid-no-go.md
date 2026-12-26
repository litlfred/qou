*Let $R$ be a commutative ring with a linear order making it a strict ordered ring, and let $p, p^{-1}, q, q^{-1} \in R$ with $p p^{-1} = 1$, $q q^{-1} = 1$, $0 < p$ and $0 < q$. On the $(2,1)$ Hecke block let $s_c = \sigma + p^{-1}$ and $a_c = p - \sigma$ be the cleared colour projectors at parameter $p$, and define the transported crossing on $(2,1)_c \otimes (2,1)_f$ by*

$$S_i = s_{c,i} \otimes \sigma_i(q) + a_{c,i} \otimes \bigl(-\sigma_i(q)^{-1}\bigr), \qquad i = 0, 1.$$

*Then $S_0 S_1 S_0 = S_1 S_0 S_1$ if and only if $p^2 = 1$ and $q^2 = 1$ (`k4_transported_4x4_yang_baxter_iff_p2_q2_eq_one`).*

Over any commutative ring with $p p^{-1} = 1$ and $q q^{-1} = 1$, two entries of the braid defect $D = S_0 S_1 S_0 - S_1 S_0 S_1$ have closed forms (`k4YangBaxterDefect_entries_exact`):

$$D_{02} = (q - q^{-1})^2 (q + q^{-1}) (p^2 + 1 + p^{-2}), \qquad D_{12} = 2\bigl((p - p^{-1})^2 - (q - q^{-1})^2\bigr).$$

The fixed-label alternative puts the same flavour operator in both channels. Then the colour factor is $s_c + a_c = (p + p^{-1}) \cdot 1$, a scalar, so the crossing does not act on colour. Over $\mathbb Z$ at $p = 1$, $s_c - a_c \neq 2 \cdot 1$ (`k0_fixed_label_preserves_flavour_braid_no_colour_transport`).

> **Scope.** The generators $S_i$ are defined, following the probe's transported ansatz; they are not derived. The theorem concerns one $4 \times 4$ tensor block. It does not prove that the full $216$-dimensional problem reduces to this block. The named class `FrameworkNativeSu3ColourActionPremise`, for an injective $\mathrm{SU}(3)$ colour action that moves with the strand, has no instance in Lean.

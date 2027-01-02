*Over any [aether algebra](#def:aether-parameter) $R$ (with unit $q \in R^{\times}$), let $\mathbf{C}$ be a preadditive [$R$-linear category](#def:rigid-monoidal-category), let $d \colon X \to Y$ be a morphism in $\mathbf{C}$, and let $\pi_V \in \mathrm{End}_{\mathbf{C}}(Y)$ be a vertical splitting idempotent ($\pi_V \circ \pi_V = \pi_V$) with horizontal complement $\pi_H = \mathrm{id}_Y - \pi_V$. Define the first-order deformed operator*

$$
  d_q \;:=\; q^{-1}d + (1 - q^{-1})\,\pi_V \circ d \colon X \to Y.
$$

*Then:*

1. **Horizontal--vertical characterisation.** *$d_q$ is the unique morphism $D \colon X \to Y$ satisfying $\pi_H \circ D = q^{-1}\,(\pi_H \circ d)$ and $\pi_V \circ D = \pi_V \circ d$.*
2. **Fraction-free identity.** *$q\,d_q = \pi_H \circ d + q\,(\pi_V \circ d)$.*
3. **Parameter determination.** *If the horizontal component $\pi_H \circ d$ is $R$-torsion-free ($r\,(\pi_H \circ d) = 0 \implies r = 0$ for all $r \in R$), then $d_{q'} = d_q$ for any unit $q' \in R^{\times}$ forces $q' = q$.*
4. **Classical point.** *If $q = 1$, then $d_q = d$.*

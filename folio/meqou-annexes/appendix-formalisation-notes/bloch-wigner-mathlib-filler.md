The Lean file [`QOU/Transcendental/MassTheory/BlochWignerMathlibFiller.lean`](../../quantum-observable-universe/lean/QOU/Transcendental/MassTheory/BlochWignerMathlibFiller.lean) restricts the Bloch-Wigner dilogarithm to unit-circle shape parameters $z = e^{i\theta}$:

$$
  D(z) \;:=\; \mathrm{Im}(\mathrm{Li}_2(z))\;+\; \log|z| \cdot \arg(1 - z),
\qquad
  D(e^{i\theta}) \;=\; \mathrm{Cl}_2(\theta).
$$

The logarithm $\log|z|$ vanishes on the unit circle. This restriction covers the figure-eight knot, the Whitehead link and the Borromean rings, whose shape parameters are roots of unity.

See [Table 1](#tbl:bloch-wigner-mathlib-filler-table1-data).

See [Table 2](#tbl:bloch-wigner-mathlib-filler-table2-data) for added Lean carriers.

The figure-eight knot, the Whitehead link and the Borromean rings have ideal triangulations whose shapes are roots of unity. The general extension $D : \mathbb{C} \setminus \{0,1\} \to \mathbb{R}$ remains an open Mathlib gap.

See [Table 3](#tbl:bloch-wigner-mathlib-filler-table3-data) for remaining blocked components.

This filler assigns every Bloch-Wigner value in the $\alpha_{\text{EM}}$ chain an explicit Lean carrier. Each level of the hierarchy $\mathrm{Cl}_2 \hookrightarrow D \hookrightarrow \text{hyperbolic volumes}$ has a Lean carrier. The substantive theorems relating the levels are not yet formalised.

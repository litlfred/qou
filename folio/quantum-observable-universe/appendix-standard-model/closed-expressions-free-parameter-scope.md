The parameter sections say of some quantities that they have no free parameter. Three elementary facts bound what such a claim says.

*Closed expressions.* An expression built from integers, $q$, $q^{-1}$ and three calibration values by addition, subtraction and multiplication takes one value once those inputs are fixed (`calibratedExpr_unique_of_pinned_cal123`). This holds by construction. The work lies in showing that a given observable is such an expression.

*Stored values.* A number read from a table has no visible free parameter, yet the table may hold anything. It agrees with a closed expression when the table entry was produced by that expression, and the absence of literals in the code that reads it is no evidence for this (`lookup_facade_provenance_soundness_and_counterexample`).

*Two conditions for three unknowns.* If $(x_1, x_2, x_3)$ solves two linear equations with coefficient rows $a$ and $b$ over a commutative ring, then so does $(x_1, x_2, x_3) + t\,(a \times b)$ for every $t$, where $a \times b$ is the cross product. If the third component of $a \times b$ is not zero, the third unknown changes with $t$ over an integral domain. In that case two measured anchors leave the third coefficient free. If that component is zero, the two anchors may still determine it.

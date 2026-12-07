Let $K$ be a field, $q \in K^\times$, and write $[2] = q + q^{-1}$ and $[n]_q$ for the quantum integers, with $[n+2] = [2][n+1] - [n]$, $[0] = 0$, $[1] = 1$. Let $V_2$ be the two-dimensional irreducible representation of $U_q(\mathfrak{sl}_2)$, with weights $q$ and $q^{-1}$, and let $o$ be the [hyperbolic coordinate](#def:hyperbolic-coordinate-o).

**Conjecture (conditional).** The one-sided weak-vertex weight, as a formal series $w(o) \in K[\![o]\!]$, is the graded Hilbert series of $\mathrm{Sym}(V_2)$ evaluated at $t = -o$:

$$
  w(o) = \sum_{n \ge 0} (-1)^n\,[n+1]_q\, o^n .
$$

Equivalently, $w(o)\,(1 + q\,o)(1 + o/q) = 1$, so that $w(o) = 1/(1 + [2]\,o + o^2)$, which equals $1/(1 + h + o^2)$ at $o = h/[2]$ with $h = q - q^{-1}$.

The classical limit $q = 1$ is $\sum_n (-1)^n (n+1)\, o^n = (1+o)^{-2}$, where $n+1$ is the dimension of the irreducible representation of highest weight $n$.

The following are proved over $K$ and do not depend on the conjecture.

1. *Generating-function identity.* $\bigl(\sum_n [n+1]_q\, t^n\bigr)\,(1 - [2]\,t + t^2) = 1$ in $K[\![t]\!]$.
2. *Factorisation.* $1 + [2]\,o + o^2 = (1 + q\,o)(1 + o/q)$.
3. *Classical limit.* At $q = 1$ the coefficients are $(-1)^n(n+1)$ and the series times $(1+o)^2$ is $1$.
4. *Two forms agree.* A series has coefficients $(-1)^n[n+1]_q$ if and only if it is the inverse of $(1 + q\,o)(1 + o/q)$.
5. *Decoy.* The classical coefficients $n+1$ are not the quantum ones: over $\mathbb{Q}$, $[3]_2 = 21/4 \ne 3$.

The Lean statement of the conjecture is the class `HilbertSeriesVertexWeight`, whose field `coeff_weight` asserts the coefficient formula for each $n$. The conditional theorems derive the closed form $w = (1 + [2]\,o + o^2)^{-1}$ and the product form under that hypothesis; no instance of the class is asserted.

**Proof of the unconditional items.** Item 1 is the three-term recursion for $[n]_q$ read coefficient by coefficient; item 2 expands the product and uses $q\,q^{-1} = 1$; item 3 specialises item 1 and $[n]_1 = n$; item 4 follows from item 1 and cancellation of the nonzero series $(1+qo)(1+o/q)$. $\square$

Both anchors are averages of $q$-dimensions over all partitions of a fixed
size, so the proof has one tool, the $q$-hook-length formula, and one
bookkeeping device, conjugation of partitions. For $\lambda \vdash n$,

$$
  \dim_q V_\lambda = \frac{[n]_q!}{\prod_{\square \in \lambda} [h(\square)]_q},
$$

the $q$-analogue of the count of standard tableaux, with $[m]_q$ the balanced
$q$-integer $q^{m-1} + q^{m-3} + \cdots + q^{1-m}$. Conjugating $\lambda$ transposes its
Young diagram and permutes its boxes' hook lengths without changing them, so
$\lambda$ and its conjugate always have the same $q$-dimension. This halves the
work.

*The anchor $c = 1$.* The partitions of $2$ are $(2)$ and its conjugate
$(1,1)$. The hooks of $(2)$ are $2$ and $1$, whose product $[2]_q [1]_q$ is the
whole of $[2]_q!$, so $\dim_q V_{(2)} = 1$, and the same holds for $(1,1)$.
The average of two ones is $1$, at every $q > 0$:
$\mathrm{lw}(1)(q) = 1$.

*The anchor $c = 3$.* The partitions of $4$ form the conjugate pairs
$(4) \leftrightarrow (1^4)$ and $(3,1) \leftrightarrow (2,1,1)$, and the
self-conjugate $(2,2)$. The one-row shape $(4)$ has hooks $4,3,2,1$, which
again exhaust $[4]_q!$, so it and $(1^4)$ have $q$-dimension $1$. The hooks of
$(3,1)$ are $4,2,1,1$, so

$$
  \dim_q V_{(3,1)} = \frac{[4]_q [3]_q [2]_q}{[4]_q [2]_q} = [3]_q
  = q^2 + 1 + q^{-2},
$$

and $(2,1,1)$ has the same value. The hooks of $(2,2)$ are $3,2,2,1$, so

$$
  \dim_q V_{(2,2)} = \frac{[4]_q [3]_q [2]_q}{[3]_q [2]_q [2]_q}
  = \frac{[4]_q}{[2]_q} = q^2 + q^{-2},
$$

the last step because $[4]_q = q^3 + q + q^{-1} + q^{-3} = (q + q^{-1})(q^2 + q^{-2})$. Adding
the five values, the pairs contribute $2 \cdot 1 + 2(q^2 + 1 + q^{-2})$ and the
middle shape $q^2 + q^{-2}$, a total of $4 + 3q^2 + 3q^{-2}$. Dividing by
$c + 1 = 4$ gives the first form,
$\mathrm{lw}(3)(q) = (3q^2 + 4 + 3q^{-2})/4$.

*The $h$-form.* With $h = q - q^{-1}$ one has $h^2 = q^2 - 2 + q^{-2}$, so
$q^2 + q^{-2} = h^2 + 2$. Substituting,
$(4 + 3(h^2 + 2))/4 = (10 + 3h^2)/4 = \tfrac52 + \tfrac34 h^2$.

Every step is an identity of Laurent polynomials in $\mathbb{Z}[q, q^{-1}]$;
the hypothesis $q > 0$ is used only to cancel the $q$-integers in the
denominators, which are positive. $\square$

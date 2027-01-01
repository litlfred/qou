> *General Volume 0 foundation:* The model-independent statement holds over arbitrary quantum observable universes as [#meqou-foundations:prop:partition-a-function-euler-characteristic](#meqou-foundations:prop:partition-a-function-euler-characteristic); here we record its Standard Model reading.

*Let $\lambda$ be a partition, written as a weakly decreasing list, with
a-function grade $n(\lambda)$ and Wedderburn dimension $\dim V_\lambda$. Set*

$$
  \Delta_\lambda \;=\; (-1)^{n(\lambda)}\,\dim V_\lambda .
$$

*Then both factors are identified with independently-defined objects:*

1. *(**value**) the DT / 3d-index Euler characteristic on the graded pieces equals
   $\Delta_\lambda$,*

$$
  \sum_{k=0}^{n(\lambda)} (-1)^k \dim \mathrm{gr}_k
  \;=\; (-1)^{n(\lambda)}\,\dim V_\lambda ;
$$

2. *(**chirality**) the a-function parity equals the geometric longest-element sign,*

$$
  (-1)^{n(\lambda)} \;=\; (-1)^{\sum_i \binom{\lambda'_i}{2}} ,
$$

*where $\lambda'$ is the conjugate partition. Both hold for every $n$, with no restriction.*

**Why this is a theorem and not a definition**

Writing $\Delta_\lambda = (-1)^{n(\lambda)}\dim V_\lambda$ by itself asserts nothing — it names
a product of a sign and a dimension. The content is in how each factor is read:

- the magnitude is the **Euler characteristic** of the graded object that places $V_\lambda$ in
  the single degree $n(\lambda)$. That placement is an input: the a-function supplies the degree
  $n(\lambda)$ but does not force the concentration, since a valuation and a total dimension do
  not determine an Euler characteristic ([the degree-blindness remark](#meqou-foundations:rem:valuation-degree-blindness)), and the coinvariant Euler characteristic differs from the concentrated one on every block with $\dim V_\lambda > 1$ except $(2,2)$ ([fake-degree Euler parity](#meqou-foundations:prop:fake-degree-euler-parity));
- the sign is forced as a **geometric** invariant — the longest-element sign of the associated
  Weyl-group datum — rather than being posited as the jet-order parity.

The bridge between the two readings of the sign is the combinatorial identity
$n(\lambda) = \sum_i \binom{\lambda'_i}{2}$, which is what removes the earlier $n \le 5$
restriction: the chirality leg had been established only for small $n$ until that identity was
proved in general.

**Scope — the value only**

This fixes the **per-partition value**. It does **not** address the many-body binding
**magnitude**, which remains open: no per-block weight converts an intensive quantity into an
extensive one, so the missing contribution is a separate additive extensive term rather than a
different choice of $\Delta_\lambda$. Six closure ansätze have failed on the deuteron for
exactly that reason. Nothing here should be read as narrowing that gap.

The QOU :refterm[aether]{#meqou-annexes:aether} selects the knots whose Seifert genus is bounded by :refterm[Bring's surface]{#meqou-foundations:brings-surface} genus ([Complete decomposition of the tensor tower](#meqou-foundations:prop:knot-eigenbasis-complete), [Exhaustiveness of the QOU knots in the Descartes space (open)](#meqou-foundations:rem:knot-exhaustiveness)):

$$
  \mathrm{Knots}_{\mathrm{Bring}}
  \;:=\;
  \bigl\{ K \,:\, g(K) \;\leq\; 4 \bigr\}.
$$

By the [generation completeness theorem](#meqou-foundations:prop:knot-eigenbasis-complete), a finite list of torus-knot generators combined with skein crossing changes generates this class. The recursive atom-word atlas lists the canonical low-genus representatives.

**Genus stratification and generators**

The full enumeration of Bring-embeddable knots by genus appears in [Table: Bring-embeddable knot table](#tbl:bring-embeddable-knots-table-data). Every Bring-embeddable knot derives from seven torus-knot generators:

$$
  \{T(2, 3),\; T(2, 5),\; T(2, 7),\; T(2, 9),\; T(3, 4),\; T(3, 5),\; T(5, 2)\}
$$

via skein crossing changes. These generators satisfy $g(T(p, q)) = (p-1)(q-1)/2 \in [1, 4]$, and appropriate skein moves preserve the $g \leq 4$ bound.

**Falsifiability and depth-2 witnesses**

For each Bring-embeddable knot $K$ with dominant cell $\lambda_K$ in $H_n(q)$ and shape parameter $z_K \in \overline{\mathbb{Q}}^\times$:

$$
  [\mathrm{Vol}(K)] \;=\; \tau_{\mathrm{arch}}\bigl( e_{\lambda_K}
  \cdot \mathrm{Li}_2^q(z_K) \bigr) \;\in\; \mathcal{P}_2 / \mathcal{P}_1.
$$

Under the conjectural correspondence equating Gröbner--Shirshov filtration depth with Goncharov period depth, every entry in the principled atlas must satisfy:

$$
  \mathrm{Vol}(K) \;\stackrel{!}{=}\; \tau_{\mathrm{arch}}\bigl(
  e_{\lambda_K} \cdot \mathrm{Li}_2^q(z_K) \bigr).
$$

A single counter-example falsifies the depth correspondence. The nodes $5_2$, $6_2$ and $6_3$ have not yet been checked. Checking a node means identifying $\lambda_K$ and $z_K$, and computing the projection $e_{\lambda_K}$ as the explicit Goncharov-period witness ([Explicit central primitive idempotents $e_\lambda$ via Jucys–Murphy elements](#prop:explicit-central-idempotent)).

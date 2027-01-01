The :refterm[bar involution]{#meqou-foundations:bar-involution} swaps $L_+ \leftrightarrow L_-$ and $q
\leftrightarrow q^{-1}$ while fixing $L_0$. On the left side of (S) it
gives $\overline{L_+ - L_-} = \overline{L_+} - \overline{L_-} = L_- - L_+$,
which is $-(L_+ - L_-)$. On the right side it sends the coefficient
$q - q^{-1}$ to $q^{-1} - q = -(q - q^{-1})$ and fixes $L_0$, so
$\overline{(q - q^{-1})L_0} = -(q - q^{-1})L_0$. Both sides change sign,
so the barred relation is $-1$ times (S) and holds exactly when (S) does.

**Corollary (case-split collapse).**

Any proof in the braid--knot framework that establishes a property
$\Phi(L_+)$ for the positive crossing automatically establishes
$\Phi(L_-)$ for the negative crossing, **provided** $\Phi$ is
formulated $\overline{\,\cdot\,}$-equivariantly (i.e., $\Phi(\overline{x})
= \overline{\Phi(x)}$ on the relevant target).  The bar involution
transports the proof verbatim.

Wherever the corollary applies — a pair of positive/negative
crossing computations, a per-crossing-sign feasibility check, an
enumeration of $L_+$ and $L_-$ contributions to a state sum — the
bar-antisymmetry of (S) means those contributions enter the
analysis as **bar-paired** terms, not independent ones.  The
case-split is pure bookkeeping.

**Categorical statement.**

The bar involution defines a contravariant functor
$\overline{\,\cdot\,} \colon H_n(q) \to H_n(q^{-1})^{\mathrm{op}}$
sending each generator $\sigma_i$ to $\sigma_i^{-1}$ in the opposite
algebra.  The Skein relation is the assertion that this functor
intertwines the two crossing types, with the sign flip in (S)
encoding the antisymmetry. $\square$

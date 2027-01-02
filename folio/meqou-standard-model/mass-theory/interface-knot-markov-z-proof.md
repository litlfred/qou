The ratio of a braid's trace to that of its vacuum braid is a product of one factor per interface crossing. A connector at the end of a word contributes $z$ or $z - h$ by the Markov axiom and the skein relation; the block-multiplicativity lemma shows that the same is true for a connector between two blocks, because the block to its right lives on fresh strands and can be traced separately.

*(Markov axiom and Hecke skein.)*

For a positive interface generator $\sigma_g$, the **Markov axiom**
([Existence and non-degeneracy of the Markov trace (Jones, 1987)](#meqou-foundations:thm:jones-markov-trace)) gives
$$
  \mathrm{tr}_M(\alpha \cdot \sigma_g) \;=\; z \cdot \mathrm{tr}_M(\alpha)
  \qquad \forall\, \alpha \in H_{n}(q).
$$
For a negative interface generator $\sigma_g^{-1}$, the **Hecke skein
relation** $\sigma_g^{-1} = \sigma_g - h \cdot \mathbf{1}$ combined
with linearity of $\mathrm{tr}_M$ gives
$$
  \mathrm{tr}_M(\alpha \cdot \sigma_g^{-1})
  \;=\; \mathrm{tr}_M(\alpha \cdot \sigma_g) - h \cdot \mathrm{tr}_M(\alpha)
  \;=\; (z - h) \cdot \mathrm{tr}_M(\alpha).
$$
These two identities apply when the interface generator is the last
letter. In $\mathcal{B}_K$ an interface generator sits *between* two
blocks, so the iteration needs a block-multiplicativity lemma.

**Lemma (block multiplicativity).** Let $x \in H_{k+1}(q)$, let
$y \in H_m(q)$, and let $\mathrm{sh}_{k+1}(y)$ be $y$ with every
$\sigma_i$ replaced by $\sigma_{i+k+1}$. Then
$$
  \mathrm{tr}_M\bigl(x\,\mathrm{sh}_{k+1}(y)\bigr) = \mathrm{tr}_M(x)\,\mathrm{tr}_M(y),
  \qquad
  \mathrm{tr}_M\bigl(x\,\sigma_{k+1}\,\mathrm{sh}_{k+1}(y)\bigr) = z\,\mathrm{tr}_M(x)\,\mathrm{tr}_M(y).
$$

*Proof.* Put $a = x$ or $a = x\sigma_{k+1}$; in both cases $a$ lies in
$H_{k+2}(q)$. Consider the linear map $y \mapsto \mathrm{tr}_M(a\,\mathrm{sh}_{k+1}(y))$.
For $m = 1$ it gives $\mathrm{tr}_M(a)$. For $m \ge 2$, write a basis
element of $H_m(q)$ as $T_u\,\sigma_{m-1}\,T_v$ with $u, v \in S_{m-1}$, or
as $T_u$ with $u \in S_{m-1}$. In the first case $\mathrm{sh}(T_v)\,a\,\mathrm{sh}(T_u)$ lies in
$H_{m+k}(q)$, so cyclicity, the Markov property for the top generator
$\sigma_{m+k}$, and cyclicity again give
$$
  \mathrm{tr}_M\bigl(a\,\mathrm{sh}(T_u)\,\sigma_{m+k}\,\mathrm{sh}(T_v)\bigr)
  = z\,\mathrm{tr}_M\bigl(\mathrm{sh}(T_v)\,a\,\mathrm{sh}(T_u)\bigr)
  = z\,\mathrm{tr}_M\bigl(a\,\mathrm{sh}(T_u T_v)\bigr).
$$
In the second case $\mathrm{sh}(T_u)$ lies in $H_{m+k}(q)$ and the trace
restricts. This is the same recursion that computes $\mathrm{tr}_M(y)$ from
$\mathrm{tr}_M(1) = 1$, so the map equals $\mathrm{tr}_M(a)\,\mathrm{tr}_M(y)$.
The Markov property gives $\mathrm{tr}_M(x\sigma_{k+1}) = z\,\mathrm{tr}_M(x)$.

Now write $\mathcal{B}_K = b_1\,\varepsilon_1\,b_2\,\varepsilon_2 \cdots
\varepsilon_{A-1}\,b_A$, where $b_i$ is the word of the $i$-th nucleon on
its own block of strands and $\varepsilon_i = \sigma_{g_i}^{\pm 1}$ joins
blocks $i$ and $i+1$; the vacuum braid is $b_1 b_2 \cdots b_A$. Applying
the lemma $A - 1$ times, with $\sigma^{-1} = \sigma - h$ for the negative
connectors, gives $\mathrm{tr}_M(\mathcal{B}_K) = z^{p_+}(z-h)^{p_-}
\prod_i \mathrm{tr}_M(b_i)$, and $\mathrm{tr}_M(\mathcal{B}_K^{\mathrm{vac}})
= \prod_i \mathrm{tr}_M(b_i)$. Dividing yields the boxed identity
($\star$).

**Averaged (bar-invariant) p-n interface**

The proposition assumes every connector is a single generator
$\sigma_g^{\pm1}$. The same Markov input also evaluates a connector that is
not of that form, and this is recorded for comparison; it lies outside the
hypothesis of the proposition and is not used above. Consider the
**bar-invariant** ($q \leftrightarrow q^{-1}$ symmetric) combination
$$
  \sigma_{\mathrm{bar}} \;:=\; \tfrac{1}{2}\bigl(\sigma_g + \sigma_g^{-1}\bigr)
  \;=\; \sigma_g - \tfrac{h}{2}\cdot\mathbf{1},
$$
the last equality again from the Hecke skein $\sigma_g^{-1} = \sigma_g - h$.
Linearity of $\mathrm{tr}_M$ then gives
$$
  \mathrm{tr}_M(\alpha\cdot\sigma_{\mathrm{bar}})
  \;=\; \mathrm{tr}_M(\alpha\cdot\sigma_g) - \tfrac{h}{2}\,\mathrm{tr}_M(\alpha)
  \;=\; \Bigl(z - \tfrac{h}{2}\Bigr)\cdot\mathrm{tr}_M(\alpha).
$$
Thus the three per-interface factors $z$ (positive), $z-h$
(negative) and $z-\tfrac{h}{2}$ (bar-invariant combination) all follow by
trace-linearity from the *single* Markov axiom $\mathrm{tr}_M(\alpha\sigma_g) =
z\,\mathrm{tr}_M(\alpha)$ plus the skein $\sigma_g^{-1}=\sigma_g-h$; none is an
independent input or a fit. The division-free form
$\mathrm{tr}_M(\alpha(\sigma_g+\sigma_g^{-1})) = (2z-h)\,\mathrm{tr}_M(\alpha)$ holds
over any commutative ring (the $\tfrac12$ normalisation is
deferred to the archimedean realisation, per the base-ring convention).

**The three factors are one bar-orbit**

Writing $\overline{\phantom{x}}$ for the involution $q \mapsto q^{-1}$, the
positive and negative factors are **bar-conjugates of each other**:

$$
  \overline{z} \;=\; \frac{q^{-3}}{q^{-2}+1} \;=\; \frac{1}{q\,(q^{2}+1)}
  \;=\; z - h .
$$

So $f_{pp} = z$ and $f_{nn} = \overline{z}$, and the p-n factor is exactly
their mean,

$$
  z - \tfrac{h}{2} \;=\; \tfrac{1}{2}\bigl(z + \overline{z}\bigr),
$$

which is the bar-symmetriser of $z$ and so is bar-even. The p-n factor is
the bar-symmetrisation of the p-p factor.

This also fixes where a flavour weighting can act. The colour-tube-weighted
form of the p-n factor is the same mean with unequal weights:

$$
  z - h\Bigl(\tfrac{1}{2} - \tfrac{\delta}{4}\Bigr)
  \;=\; w_{p}\, f_{pp} + w_{n}\, f_{nn},
  \qquad
  w_{p} = \tfrac{1}{2} + \tfrac{\delta}{4},
  \quad
  w_{n} = \tfrac{1}{2} - \tfrac{\delta}{4},
  \quad
  w_{p} + w_{n} = 1,
$$

with $\delta$ the aether flavour split of
[the aether flavor split identification](#ident:flavor-split-aether-mass). A like-flavour
bond has no mean to tilt: averaging $f_{pp}$ with itself returns $f_{pp}$ for
any weights summing to one. This is why the weighting is defined at the p-n
interface and nowhere else.

The weighted factor is not bar-invariant. Indeed $\delta$ is bar-mixed,
$\overline{\delta} = -q^{2}\delta$, and

$$
  \overline{f^{\,\mathrm{weighted}}_{pn}} - f^{\,\mathrm{weighted}}_{pn}
  \;=\; \frac{(q-1)^{5}(q+1)^{3}(q^{2}+1)}{12\,q^{5}},
$$

nonzero for $q \neq 1$.
The unweighted factor above is the only one of the two that is bar-even, and
the derivation in this proof, by trace-linearity from the single Markov axiom,
yields that one. The weighted form requires $\delta$ as an additional input
and is therefore not obtained here.

**The obstruction is one factor of $q^{2}$, and it is repairable**

Write a general weighted p-n factor with offset $\varepsilon$,
$f_{pn}(\varepsilon) = (\tfrac12 + \varepsilon) f_{pp} + (\tfrac12 - \varepsilon) f_{nn}$.
Since $f_{nn} = \overline{f_{pp}}$, the involution *swaps* the two terms, so

$$
  \overline{f_{pn}} - f_{pn}
  \;=\; -\bigl(\overline{\varepsilon} + \varepsilon\bigr)\,\frac{q^{2}-1}{q},
$$

which vanishes if and only if $\overline{\varepsilon} = -\varepsilon$: the offset must
be bar-odd, and symmetrising the weight would not repair it.

The colour weighting uses $\varepsilon = \delta/4$, and
$\overline{\delta} = -q^{2}\delta$, so it misses bar-oddness by exactly a factor
of $q^{2}$ and nothing else. That factor localises: in the factored form
$\delta \sim \hbar_q^{2}\, h_q\, [2]_q$ of
[the closed and factored forms of the aether flavor split](#prop:flavor-split-aether), the Hecke
crossing $h_q$ is already bar-odd and the doublet integer $[2]_q$ is bar-even,
so the obstruction comes from the $\hbar_q^{2}$ prefactor alone.

Consequently a bar-invariant colour weighting exists: $\varepsilon = q\,\delta\,E/4$
is bar-odd for *any* bar-even $E$, since $\overline{q\delta} = -q\delta$. Two
natural members are $E = 1$ and $E = [2]_q/2$ (the latter being the bar-odd
projection of $\delta$).

Bar-invariance is necessary but not sufficient: it fixes the parity and
leaves a whole bar-even function $E$ free, so it does not by itself determine
the weighting; selecting $E$ requires re-deriving the colour weighting from the
colour-tube geometry, and no particular $E$ is asserted here. The four identities $\overline{z} = z - h$, the
bar-symmetriser form, the bar defect $-(\overline{\varepsilon} + \varepsilon)h$, and the
equivalence of bar-evenness with a bar-odd offset are identities of rational functions and hold over an arbitrary field of
characteristic zero.

**Interface census**

Per-atom interface census, read off the canonical atom braid words:

- **D**: $p \cdot \sigma_3 \cdot n$: 1 positive (p-n).
- **T**: $p \cdot \sigma_3 \cdot n \cdot \sigma_6^{-1} \cdot n$: 1 positive (p-n) + 1 negative (n-n).
- **${}^{3}$He**: $p \cdot \sigma_3 \cdot p \cdot \sigma_6 \cdot n$: 2 positive (p-p, p-n).
- **${}^{4}$He**: $p \cdot \sigma_3 \cdot p \cdot \sigma_6 \cdot n \cdot \sigma_9^{-1} \cdot n$: 2 positive (p-p, p-n) + 1 negative (n-n).

**Structural reading**

The interface knot $\bowtie_K$ is the Markov-axiom
boundary contribution to the canonical atomic braid:

- **Positive interface** $\sigma_g$ (p-p or p-n boundary) $\to$ factor $z$
  (single application of the Markov axiom).
- **Negative interface** $\sigma_g^{-1}$ (n-n boundary, antisymmetric quark
  pair) $\to$ factor $z - h$ (Markov axiom + Hecke skein $\sigma^{-1} =
  \sigma - h \cdot \mathbf{1}$).

The crossing-sign / nucleon-flavor pairing is encoded in
$\bowtie_K$ via the counts $p_+(K)$ and $p_-(K)$, which are read off the
canonical-braid construction.

So each interface in the canonical atomic braid
contributes a Markov-trace factor that is either $z$ or $z - h$,
determined by the crossing sign, and no fitted parameter enters at the
level of $\mathrm{tr}_M$. $\square$

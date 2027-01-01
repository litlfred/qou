> *General Volume 0 foundation:* The model-independent statement holds in general as [#meqou-foundations:prop:braid-crossing-mirror-markov-shift](#meqou-foundations:prop:braid-crossing-mirror-markov-shift); here we record its Standard Model nuclear-sector specialisation.

*Let $\beta = \sigma_{i_1}^{\epsilon_1} \cdots \sigma_{i_\ell}^{\epsilon_\ell}$ be a signed braid word on $n \ge 2$ strands, and let its **mirror** be $\beta^* = \sigma_{i_1}^{-\epsilon_1} \cdots \sigma_{i_\ell}^{-\epsilon_\ell}$, which reverses every crossing. Let $H_n$ carry the Hecke quadratic $\sigma_i^2 = a\,\sigma_i + 1$ with $a = q - q^{-1}$, and let $\mathrm{tr}_{a,z}$ be a normalised Markov trace with parameter $z$. Then:*

1. *the mirror is an involution, $(\beta^*)^* = \beta$, and it negates the writhe, $e(\beta^*) = -e(\beta)$;*
2. *if $a \neq 0$, the mirror does not preserve the Markov trace at fixed $q$: $\mathrm{tr}(\sigma_0) = z$ but $\mathrm{tr}(\sigma_0^{-1}) = z - a$;*
3. *(mirror law) let $\mu$ be a unit with $\mu^2 z = z - a$. Then $\mu^{e(\beta^*)}\,\mathrm{tr}_{a,z}(\beta^*) = \mu^{-e(\beta)}\,\mathrm{tr}_{-a,\,z-a}(\beta)$ for every normalised Markov trace $\mathrm{tr}_{-a,\,z-a}$ with the mirrored data. So the writhe-normalised invariant of $\beta^*$ at $(q, \mu)$ equals that of $\beta$ at $(q^{-1}, \mu^{-1})$.*

The mirror is read as **parity** $P$: the mirror picture of an [antiparticle](#def:antiparticle) is the CP image, the mirror word with the dual strand weights. This reading is not part of the statement. The mirror differs from three other maps. The [bar-involution](#meqou-foundations:def:bar-involution) reverses every crossing and also sends $q$ to $q^{-1}$. [Charge conjugation](#conj:c-from-color-flavor-swap) acts on colour-sheet flavour labels and not on the Hecke generators. [Word reversal](#meqou-geometry-and-mass:prop:t-from-trace-cyclicity) reverses the order of the letters.

The mirror here and the word reversal of [Orientation reversal as Markov-trace word reversal (trace cyclicity dual)](#meqou-geometry-and-mass:prop:t-from-trace-cyclicity) are different maps. They commute, each is an involution, and their composite is braid inversion $\beta \mapsto \beta^{-1}$, the path in configuration space run backwards; the three form a Klein four-group with the identity. On every Markov trace word reversal is invisible, so there crossing reversal and inversion agree; on a palindromic word such as the electron $\sigma_0\sigma_1\sigma_0$ they agree as words. With the mirror read as parity $P$, word reversal is time reversal $T$, and braid inversion is their composite $PT$.

**The action**

For a braid word $\beta = \sigma_{i_1}^{\epsilon_1} \cdots
\sigma_{i_\ell}^{\epsilon_\ell}$ in $B_n$, write $\beta^*$ for its mirror word:

$$
  \beta^* \;=\;
  \sigma_{i_1}^{-\epsilon_1} \cdots \sigma_{i_\ell}^{-\epsilon_\ell}
  \qquad (q\text{ held fixed}).
$$

On the writhe, this gives $w(\beta^*) = -w(\beta)$, a sign flip on
the bar-anti-symmetric writhe quantity classified in
[`bar-involution-table3-data`](../../meqou-foundations/braids-and-knots/bar-involution.md#tbl:bar-involution-table3-data).

**The mirror and the bar-involution**

The bar-involution acts as both:

$$
  (\text{bar}) \;:\;
  \sigma_i \mapsto \sigma_i^{-1},
  \qquad
  q \mapsto q^{-1}.
$$

The former reading split bar into three factors:

| Acts on | Symbol map | Former reading | Adopted reading |
|---------|------------|----------------|------------------------------------|
| Hecke generator chirality only | $\sigma_i \mapsto \sigma_i^{-1}$, $q$ fixed | $P$ | $P$, the word part of the antiparticle's mirror picture |
| Color sheets only | flavor $u \leftrightarrow \bar u$ | $C$ | $C$, the dual weights |
| Markov trace cyclicity only | braid word reversal | $T$ | orientation reversal; composed with crossing reversal it gives braid inversion $PT$ |

The mirror (this proposition) is the first row. It fixes $q$, fixes color-sheet flavors, and fixes trace cyclicity; it only mirrors the diagram. It does not preserve the Markov trace at fixed $q$: it carries the trace at $q$ to the trace at $q^{-1}$ (see the last section), which is why the mirror picture of an antiparticle is read at $q^{-1}$ ([antiparticle mass readout](#def:antiparticle-mass-readout)). At the letter level the bar-involution keeps both eigenlines (see the next section), so the factorisation bar $= P \cdot C \cdot T$ is not supported.

**Structural invariants**

- **GB filtration level**: ℓ-dependent per-atom (the mirror preserves Coxeter
  length but flips signs of generators).
- **Jet order**: $h^0$ (the mirror fixes $q$; no q-deformation parameter
  enters its action).
- **Bar-symmetry status**: bar-trivial (the mirror does not act on $q$;
  the bar-involution acts on $q$ AND $\sigma_i$, so the mirror alone is a strict
  sub-action).

Writhe $w(K)$ (the observable that the mirror negates) is classified in
[`bar-involution-table3-data`](../../meqou-foundations/braids-and-knots/bar-involution.md#tbl:bar-involution-table3-data)
as bar-anti-symmetric, consistent: the bar-involution and the mirror both reverse every crossing.

**Scope at the Hecke-letter level**

**The mirror is a map on braid words, not on $H_n(q)$.** The mirror is defined by $\sigma_i \mapsto \sigma_i^{-1}$ with $q$ held fixed. On the braid group $B_n$ this is an involution. It does not descend to the Hecke algebra: an algebra map of $H_n(q)$ that is linear over the scalars and sends a generator to its inverse forces $2(q - q^{-1}) = 0$, so it exists only when $q^2 = 1$ in characteristic other than $2$. The reason is that $\sigma_i^{-1}$ satisfies the Hecke relation at the parameter $q^{-1}$, not at $q$.

**What does descend.** Let $P_+$ and $P_-$ be the idempotents of $\sigma_i$ for its eigenvalues $q$ and $-q^{-1}$, and let $e^- = \sigma_0\sigma_1\sigma_0$ with mirror $e^-_T = \sigma_0^{-1}\sigma_1^{-1}\sigma_0^{-1}$, the word in the mirror picture of the positron, which also carries the dual weights. Three involutions send a letter to a letter, and they form a Klein four-group.

- **The mirror $\sigma_i \mapsto \sigma_i^{-1}$ together with $q \mapsto q^{-1}$** is the bar involution on a letter. It keeps $P_+$ and $P_-$ and sends $e^-$ to $e^-_T$. It does not act on strand weights, so it is not $C$.
- **The map $\sigma_i \mapsto -\sigma_i^{-1}$** keeps $q$, exchanges $P_+$ and $P_-$, and sends $e^-$ to $-e^-_T$. Its profile is that of $PT$.
- **The map $\sigma_i \mapsto -\sigma_i$ together with $q \mapsto q^{-1}$** exchanges $P_+$ and $P_-$ and sends $e^-$ to $-e^-$. It is the only one of the three with the profile of $P$. It is not linear over the scalars unless $q^2 = 1$, and $q \mapsto q^{-1}$ has no counterpart at the real aether value $q_0$.

**The bar involution as composite $CPT$.** At the letter level the bar involution keeps both eigenlines. A map with the profile of $CPT$ would exchange them, as $P$ does. So the former factorisation bar $= P \cdot C \cdot T$ is not supported at the letter level, where bar has the profile of $T$.

**Why the quadratic is not preserved.** Multiplying $(\sigma_i - q)(\sigma_i + q^{-1}) = 0$ by $\sigma_i^{-2}$ gives $(\sigma_i^{-1})^2 = (q^{-1} - q)\,\sigma_i^{-1} + 1$, which is the Hecke relation at $q^{-1}$. The quadratic at $q$ is therefore not preserved by the mirror with $q$ fixed.

**Consumers / downstream**

- The writhe-based chirality classification
  [Chirality factor $1 + w \cdot h$ from ribbon-twist framing (writhe $w$)](#meqou-geometry-and-mass:prop:chirality-writhe-ribbon-derivation)
  gets a categorical home: chirality measures the mirror-anti-symmetric
  part of a knot, separately from C and from word reversal.

**What remains open**

The reading of the mirror as parity is a modelling choice. It is not settled at the level of single letters: the map with the eigenline profile of $P$ is $\sigma_i \mapsto -\sigma_i$ together with $q \mapsto q^{-1}$ (see the scope section above), not the mirror.

**Cross-references**

- The sibling $\mathbb{Z}/2$ factors, charge conjugation and word reversal:
  [Charge conjugation $C$ as the color-sheet flavor-swap $u \leftrightarrow \bar u$, $d \leftrightarrow \bar d$](../../meqou-geometry-and-mass/brings-surface/c-from-color-flavor-swap.md),
  [Orientation reversal as Markov-trace word reversal (trace cyclicity dual)](../../meqou-geometry-and-mass/mass-endomorphism/t-from-trace-cyclicity.md)
- Bar-involution: [Bar-involution and its $P_{\mathrm{avg}}$ / $P_{\mathrm{skew}}$ projections](../../meqou-foundations/braids-and-knots/bar-involution.md) Tables 1-4

**Refutation of trace preservation at fixed $q$**

The mirror with $q$ held fixed does not preserve the Markov trace. The smallest counterexample is the one-letter braid $\sigma_0 \in B_2$: $\mathrm{tr}_M(\sigma_0) = z$ while $\mathrm{tr}_M(\sigma_0^{-1}) = z - (q - q^{-1})$, and the failure already occurs for a concrete trace on $H_2$.

What the mirror does instead is change parameters. The inverses $\sigma_i^{-1}$ satisfy the Hecke relation with $q - q^{-1}$ replaced by $q^{-1} - q$, and the Markov trace with parameter $z$ is a Markov trace for them with parameter $z - (q - q^{-1})$. So the mirror carries the Markov trace at $(q, z)$ to the Markov trace at $(q^{-1}, z - (q - q^{-1}))$.

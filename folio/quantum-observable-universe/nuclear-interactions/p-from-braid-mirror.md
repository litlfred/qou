*Within the QOU framework the **mirror reflection of the braid diagram** — each crossing $\sigma_i \mapsto \sigma_i^{-1}$ and vice versa, with the q-parameter held fixed ($q \mapsto q$, not $q \mapsto q^{-1}$) — is crossing reversal. It agrees with **time reversal** $T$ (braid inversion $\beta \mapsto \beta^{-1}$) on every Markov trace and on palindromic words such as the electron, and it is not parity ([antiparticle](#def:antiparticle): the antiparticle keeps the word and dualises the strand weights). The mirror negates the signed writhe $w(K) \mapsto -w(K)$ of every braid word, is an involution, and is **distinct from**:*

- *the bar-involution [Bar-involution and its $P_{\mathrm{avg}}$ / $P_{\mathrm{skew}}$ projections](#def:bar-involution),
  which acts as $q \mapsto q^{-1}$ AND $\sigma_i \mapsto \sigma_i^{-1}$
  simultaneously;*
- *charge conjugation [Charge conjugation $C$ as the color-sheet flavor-swap $u \leftrightarrow \bar u$, $d \leftrightarrow \bar d$](#conj:c-from-color-flavor-swap),
  which acts on color-sheet flavor labels with no Hecke-
  generator action;*
- *word reversal [Orientation reversal as Markov-trace word reversal (trace cyclicity dual)](#prop:t-from-trace-cyclicity),
  which reverses the order of the letters of a braid word.*

This block formerly read the mirror as parity $P$. Under the 2026-12-05 rulings, that reading is withdrawn; parity is not the mirror. Two maps on braid words were each called time reversal, the mirror here and the word reversal (now orientation reversal) of [Orientation reversal as Markov-trace word reversal (trace cyclicity dual)](#prop:t-from-trace-cyclicity). They are different maps. They commute, each is an involution, and their composite is braid inversion $\beta \mapsto \beta^{-1}$, the path in configuration space run backwards; the three form a Klein four-group with the identity. On every Markov trace word reversal is invisible, so there crossing reversal and inversion agree; on a palindromic word such as the electron $\sigma_0\sigma_1\sigma_0$ they agree as words (Lean `QOU.BraidsAndKnots.TwoTimeReversals`: `four_distinct`, `toFree_cpt`, `markov_cpt_eq_mirror`, `electron_cpt`). Owner card 2026-12-05 (option A): time reversal $T$ is braid inversion; the mirror keeps its name, and word reversal is orientation reversal.

## The action

For a braid word $\beta = \sigma_{i_1}^{\epsilon_1} \cdots
\sigma_{i_\ell}^{\epsilon_\ell}$ in $B_n$, write $\beta^*$ for its mirror word:

$$
  \beta^* \;=\;
  \sigma_{i_1}^{-\epsilon_1} \cdots \sigma_{i_\ell}^{-\epsilon_\ell}
  \qquad (q\text{ held fixed}).
$$

On the writhe, this gives $w(\beta^*) = -w(\beta)$ — a sign flip on
the bar-anti-symmetric writhe quantity classified in
[`bar-involution-table3-data`](../braids-and-knots/bar-involution.md#tbl:bar-involution-table3-data).

## The mirror and the bar-involution

The bar-involution acts as both:

$$
  (\text{bar}) \;:\;
  \sigma_i \mapsto \sigma_i^{-1},
  \qquad
  q \mapsto q^{-1}.
$$

The former reading split bar into three factors:

| Acts on | Symbol map | Former reading | Reading under the 2026-12-05 ruling |
|---------|------------|----------------|------------------------------------|
| Hecke generator chirality only | $\sigma_i \mapsto \sigma_i^{-1}$, $q$ fixed | $P$ | crossing reversal; equals $T$ on traces |
| Color sheets only | flavor $u \leftrightarrow \bar u$ | $C$ | $C$ (unchanged) |
| Markov trace cyclicity only | braid word reversal | $T$ | orientation reversal; composed with crossing reversal it gives $T$ = braid inversion |

The mirror (this conjecture) is the first row. It fixes $q$, fixes color-sheet flavors, and fixes trace cyclicity; it only mirrors the diagram. At the letter level the bar-involution has the profile of time reversal (see the next section), so the factorisation bar $= P \cdot C \cdot T$ is not supported.

## Structural invariants

- **GB filtration level**: ℓ-dependent per-atom (the mirror preserves Coxeter
  length but flips signs of generators).
- **Jet order**: $h^0$ (the mirror fixes $q$; no q-deformation parameter
  enters its action).
- **Bar-symmetry status**: bar-trivial (the mirror does not act on $q$;
  the bar-involution acts on $q$ AND $\sigma_i$, so the mirror alone is a strict
  sub-action).

Writhe $w(K)$ (the observable that the mirror negates) is classified in
[`bar-involution-table3-data`](../braids-and-knots/bar-involution.md#tbl:bar-involution-table3-data)
as bar-anti-symmetric, consistent: the bar-involution and the mirror both reverse every crossing.

## Scope at the Hecke-letter level

**The mirror is a map on braid words, not on $H_n(q)$.** The conjecture defines the mirror by $\sigma_i \mapsto \sigma_i^{-1}$ with $q$ held fixed. On the braid group $B_n$ this is an involution. It does not descend to the Hecke algebra: an algebra map of $H_n(q)$ that is linear over the scalars and sends a generator to its inverse forces $2(q - q^{-1}) = 0$, so it exists only when $q^2 = 1$ in characteristic other than $2$. The reason is that $\sigma_i^{-1}$ satisfies the Hecke relation at the parameter $q^{-1}$, not at $q$.

**What does descend.** Let $P_+$ and $P_-$ be the idempotents of $\sigma_i$ for its eigenvalues $q$ and $-q^{-1}$, and let $e^- = \sigma_0\sigma_1\sigma_0$ with mirror $e^-_T = \sigma_0^{-1}\sigma_1^{-1}\sigma_0^{-1}$, the time-reversed electron (the [positron](#def:positron-knot) keeps the word $e^-$ and dualises the weights). Three involutions send a letter to a letter, and they form a Klein four-group.

- **The mirror $\sigma_i \mapsto \sigma_i^{-1}$ together with $q \mapsto q^{-1}$** is the bar involution on a letter. It keeps $P_+$ and $P_-$ and sends $e^-$ to $e^-_T$. Crossing reversal agrees with time reversal on traces ([antiparticle](#def:antiparticle)), so its profile is that of $T$; it does not act on strand weights, so it is not $C$.
- **The map $\sigma_i \mapsto -\sigma_i^{-1}$** keeps $q$, exchanges $P_+$ and $P_-$, and sends $e^-$ to $-e^-_T$. Its profile is that of $PT$.
- **The map $\sigma_i \mapsto -\sigma_i$ together with $q \mapsto q^{-1}$** exchanges $P_+$ and $P_-$ and sends $e^-$ to $-e^-$. It is the only one of the three with the profile of $P$. It is not linear over the scalars unless $q^2 = 1$, and $q \mapsto q^{-1}$ has no counterpart at the real aether value $q_0$.

**The bar involution as composite $CPT$.** At the letter level the bar involution keeps both eigenlines. A map with the profile of $CPT$ would exchange them, as $P$ does. So the former factorisation bar $= P \cdot C \cdot T$ is not supported at the letter level, where bar has the profile of $T$.

**Item 1 below.** Multiplying $(\sigma_i - q)(\sigma_i + q^{-1}) = 0$ by $\sigma_i^{-2}$ gives $(\sigma_i^{-1})^2 = (q^{-1} - q)\,\sigma_i^{-1} + 1$, which is the Hecke relation at $q^{-1}$. The quadratic at $q$ is therefore not preserved by the mirror with $q$ fixed.

## The hypothesis in summary

The conjecture asserts an involution on braid-group elements, $\beta \mapsto \beta^*$ with $(\beta^*)^* = \beta$, sending each generator $\sigma_i$ to $\sigma_i^{-1}$, fixing $q$, and negating the writhe; it agrees with time reversal (braid inversion) on every trace and is not parity.

## Consumers / downstream

- The writhe-based chirality classification
  [Chirality factor $1 + w \cdot h$ from ribbon-twist framing (writhe $w$)](#prop:chirality-writhe-ribbon-derivation)
  gets a categorical home: chirality measures the mirror-anti-symmetric
  part of a knot, separately from C and from word reversal.

## What remains open

1. **Invariance of the Hecke quadratic under the mirror.** The earlier claim was
   that the quadratic $(\sigma_i - q)(\sigma_i + q^{-1}) = 0$ is invariant under the
   mirror because $\sigma_i^{-1}$ satisfies it too. The section above shows that
   $\sigma_i^{-1}$ satisfies the quadratic at $q^{-1}$, not at $q$.
2. Which map plays the role of parity. How the maps relate, and which carries the name time
   reversal (braid inversion), is settled above.

## Cross-references

- The sibling $\mathbb{Z}/2$ factors — charge conjugation and word reversal:
  [Charge conjugation $C$ as the color-sheet flavor-swap $u \leftrightarrow \bar u$, $d \leftrightarrow \bar d$](../brings-surface/c-from-color-flavor-swap.md),
  [Orientation reversal as Markov-trace word reversal (trace cyclicity dual)](../nuclear-interactions/t-from-trace-cyclicity.md)
- Bar-involution: [Bar-involution and its $P_{\mathrm{avg}}$ / $P_{\mathrm{skew}}$ projections](../braids-and-knots/bar-involution.md) Tables 1-4

## Refutation of trace preservation at fixed $q$

The mirror with $q$ held fixed does not preserve the Markov trace. The smallest counterexample is the one-letter braid $\sigma_0 \in B_2$: $\mathrm{tr}_M(\sigma_0) = z$ while $\mathrm{tr}_M(\sigma_0^{-1}) = z - (q - q^{-1})$, and the failure already occurs for a concrete trace on $H_2$.

What the mirror does instead is change parameters. The inverses $\sigma_i^{-1}$ satisfy the Hecke relation with $q - q^{-1}$ replaced by $q^{-1} - q$, and the Markov trace with parameter $z$ is a Markov trace for them with parameter $z - (q - q^{-1})$. So the mirror carries the Markov trace at $(q, z)$ to the Markov trace at $(q^{-1}, z - (q - q^{-1}))$.

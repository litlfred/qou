*Let $\beta$ be a positive word in $\sigma_1, \ldots, \sigma_{n-1}$. There is a terminating structural recursion on words that returns $\mathrm{tr}_M(\beta)$ as a polynomial in $z$ and $h$ with integer coefficients, using only:*
- *the Hecke quadratic $\sigma_i^2 = h \sigma_i + 1$ ($h = q - q^{-1}$ in $H_n(q)$);*
- *the Markov axiom $\mathrm{tr}_M(\alpha \sigma_n) = z \mathrm{tr}_M(\alpha)$ for $\alpha \in H_n \subset H_{n+1}$, for the Markov parameter $z$;*
- *cyclicity $\mathrm{tr}_M(\alpha\beta) = \mathrm{tr}_M(\beta\alpha)$;*
- *normalisation $\mathrm{tr}_M(1) = 1$, and stability: a word of $H_n$ has the same trace in $H_{n+1}$;*
- *and the braid and far-commutation relations.*

*The function it computes satisfies all of these rules, over any commutative ring and for every $z$ and $h$, and it is the only function of positive words that does. A braid word with inverse letters is first expanded into positive words by $\sigma_i^{-1} = \sigma_i - h$.*

*The trace it computes has the **disjoint-product property**. Number the generators from $1$. Let $\alpha$ be a word in $\sigma_1, \ldots, \sigma_{k+1}$ and $\beta$ a word in $\sigma_1, \ldots, \sigma_m$, and write $\beta^{\uparrow}$ for $\beta$ with every generator index raised by $k+1$, so that $\beta^{\uparrow}$ uses $\sigma_{k+2}, \ldots, \sigma_{k+m+1}$. Then*
$$
  \mathrm{tr}_M(\alpha \beta^{\uparrow}) \;=\; \mathrm{tr}_M(\alpha) \cdot \mathrm{tr}_M(\beta).
$$
*The two clusters share the strand $k+2$.*

*The split form also holds: $\mathrm{tr}_M(\alpha \otimes \beta) = \mathrm{tr}_M(\alpha) \cdot \mathrm{tr}_M(\beta)$ for $\alpha \in H_k(q)$ on strands $\{1, \ldots, k\}$ and $\beta \in H_{n-k}(q)$ on strands $\{k+1, \ldots, n\}$, separated by the unused generator $\sigma_k$.*

The algorithm is **parametric in $z$**: no step below
evaluates the Markov parameter, so the statement holds for whatever value the
Markov axiom is given. The [Jones–Markov trace](#meqou-foundations:thm:jones-markov-trace) is the case $z = q^{3}/(q^{2}+1)$.

**The algorithm**

**Input:** braid word $\beta = \sigma_{i_1}^{\varepsilon_1} \cdots \sigma_{i_m}^{\varepsilon_m}$ with $\varepsilon_j \in \{\pm 1\}$ and $1 \leq i_j \leq n - 1$.

**Step 0.** Replace each $\sigma_i^{-1}$ by $\sigma_i - h$ and expand, so that only positive words remain.

**Step 1 (Hecke expansion).** Expand $\beta$ into the standard Iwahori-Hecke basis $T_w$ for $w \in S_n$:
$$
  \beta \;=\; \sum_{w \in S_n} c_w(q) T_w.
$$

**Step 2 (recursive basis-element trace).** For each $w \in S_n$ appearing with non-zero coefficient, compute $\mathrm{tr}_M(T_w)$ recursively. The reduced word of $w$ is chosen so that the top generator occurs at most once: write $w = s_k s_{k+1} \cdots s_{n-1}\,u$ with $u \in S_{n-1}$ and $\ell(w) = \ell(u) + n - k$, and continue with $u$. The code numbers the generators from $0$, so the top generator of $H_n$ is $\sigma_{n-2}$ there:

```python
def tr_M(perm, n):
    if perm == identity:
        return 1
    word = canonical_reduced_word(perm)          # 0-indexed gens; the largest occurs once
    max_gen = max(word)                          # ∈ {0, …, n-2}
    if max_gen < n - 2:
        # w ∈ H_{max_gen+2} ⊂ H_n; truncate.
        return tr_M(perm[:max_gen+2], max_gen+2)
    # max_gen == n-2: peel σ_{n-2} via Markov axiom + cyclicity.
    k = position of max_gen in word              # it is the only one
    rotated = word[k+1:] + word[:k]              # length ℓ(w) - 1
    # `rotated` avoids σ_{n-2}, so it lies in H_{n-1} and the Markov
    # axiom applies. Expand it in the basis of H_{n-1}; the Hecke
    # quadratic is used when the rotated word is not reduced.
    E = expand_in_hecke_basis(rotated, n-1)
    return z * Σ_{w' ∈ E} c_{w'} · tr_M(T_{w'}, n-1)
```

**Step 3 (combine).** Output $\mathrm{tr}_M(\beta) = \sum_w c_w \cdot \mathrm{tr}_M(T_w)$.

**Remark on the axioms**

Besides stripping and cyclicity, the list above has two properties that do not follow from them: **normalisation** $\mathrm{tr}_M(1) = 1$, and **stability under the trivial embedding** $H_n \subset H_{n+1}$, so that the value of a word does not depend on the ambient algebra.

Stripping and cyclicity alone admit a counter-model. Put $\mathrm{tr}_M$ on
$H_n$ equal to $2^n$ for every word, with $z = 2$. Stripping holds, since
$2^{n+1} = 2 \cdot 2^n$; cyclicity holds because both sides ignore the word.
The product law fails at $k = 0$, $n = 2$, $\alpha = \beta = 1$, where the left
side is $4$ and the right is $2^0 \cdot 2^1 = 2$.

Normalisation and stability are not enough either: if stripping, stability and
cyclicity are quantified over every word, they force
$\mathrm{tr}_M(\beta) = z^{\ell(\beta)}$, which contradicts
$\mathrm{tr}_M(\sigma_1^2) = hz + 1$. The axiom set therefore restricts
stripping, stability and cyclicity to words of $H_n$ and adds the Hecke
quadratic, braid and far-commutation relations. For the same reason, peeling
the top letter yields $z^{\ell(\beta)}$ only when every generator of $\beta$
occurs once; for repeated generators the recursion alternates peeling with the
quadratic relation $\sigma_i^2 = h\sigma_i + 1$.

**Empirical verification**

| word | braid word | $H_n$ | $\mathrm{tr}_M(q_0)$ |
|---|---|---|---|
| $p$ | $\sigma_1^7 \sigma_2^4$ | $H_3$ | $1.884319\ldots$ |
| $n$ | $\sigma_1^6 \sigma_2^4 \sigma_1^{-1}$ | $H_3$ | $1.464034\ldots$ |
| $p \oplus n$ (disjoint) | $\sigma_1^7\sigma_2^4 \oplus \sigma_4^6\sigma_5^4\sigma_4^{-1}$ | $H_6$ | $\mathrm{tr}_M(p)\cdot\mathrm{tr}_M(n)$ |

The two numeric entries are evaluated at
$z = q^{3}/(q^{2}+1)$. They are *not* mass inputs: these braid words are
not the canonical three-strand block words, so the values must not be used for mass
predictions.

Direct evaluation also confirms the closed forms forced by the Markov axioms —
$\mathrm{tr}_M(\sigma_i) = z$, $\mathrm{tr}_M(\sigma_1\sigma_2) = z^2$,
$\mathrm{tr}_M(\sigma_1^2) = hz + 1$, and $z^3$, $z^4$ on the $H_4$ and $H_5$
chains — together with the disjoint-product identity above, evaluated as
$\mathrm{tr}_M(H_6;\sigma_1\sigma_2\sigma_4\sigma_5)$ against
$\mathrm{tr}_M(H_3;\sigma_1\sigma_2)^2$. All nine agree to the working
precision. These are the substantive checks: each is a prediction of the axioms
that the reducer reaches by an independent route (Hecke-basis expansion, then
recursive descent), whereas the two table entries above have no independent
reference to be checked against.

**References**

- [Jones 1987] *Hecke algebra representations of braid groups and link polynomials*, Annals of Math. **126**, 335-388.
- [Kassel 1995] *Quantum Groups*, Springer GTM 155, Ch. III §3.
- [Wenzl 1988] *Hecke algebras of type $A_n$ and subfactors*, Inventiones Math. **92**, 349-383.

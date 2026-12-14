For the doubly-even nuclei $(p, n) = (2, 2)$ and $(3, 3)$, the word-length histogram of the computed normal form $\mathcal{N}(p, n)$ of [the sequential build](#prop:shell-closure-normal-form) (see [Table 1](#tbl:shell-closure-normal-form-table1-data)) is a palindrome,

$$
  h(\ell) = h(L - \ell)
  \qquad \text{for all } 0 \leq \ell \leq L,
$$

where $L$ is the maximum word length in the support. The two histograms, $1, 3, 4, 3, 1$ and $1, 5, 13, 23, 31, 34, 31, 23, 13, 5, 1$, come from the computation (`pruned-normal-forms.py`), not from a proof; given the lists, the palindrome is checked term by term (Lean: `he4_palindrome`, `li6_palindrome`).

The histograms share the mirror symmetry of the Poincaré polynomial of the symmetric group, which counts permutations by length and is symmetric because multiplying by the longest permutation sends length $\ell$ to $L - \ell$. They are not equal to it. The Poincaré polynomial of $S_4$ has coefficients $1, 3, 5, 6, 5, 3, 1$ with sum $24$, while the $A = 4$ histogram sums to $12$: the support is a proper subset of $S_4$.

Whether the palindrome holds for every $p = n$, and fails for every $p \neq n$, is open. A proof would need an involution on the support of $\mathcal{N}(p, p)$ that reverses length, presumably coming from the exchange of protons and neutrons.

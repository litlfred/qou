**The mass is a sum over the centre.** By
[the limit-page proposition](#prop:spectral-sequence-collapse), the GB
spectral sequence of a semisimple, separable $A = H_n(R, q)$ ends on the
centre: its limit page is the associated graded module of
$\mathrm{HH}^0(A, A) = Z(A)$, in total degree $0$. The centre has the
central primitive idempotents $e_\lambda$, $\lambda \vdash n$, as a basis,
and the mass is read off this basis one idempotent at a time.

The single-level mass of
[categorical mass as Markov trace](#prop:categorical-mass-markov) is the
absolute value of the Jones–Markov trace of $\rho(\beta_\mathcal{K})$. On
the irreducible summand $S_\lambda$ that trace is the multiple
$y_\lambda \chi_\lambda$ of the character
([the Jones–Markov trace](#thm:jones-markov-trace)), so

$$
  \mathrm{tr}_M\bigl(\rho(\beta_\mathcal{K})\bigr)
  \;=\; \sum_{\lambda \,\vdash\, n} y_\lambda\, \chi_\lambda\bigl(\rho(\beta_\mathcal{K})\bigr),
$$

with one term for each idempotent: the $\lambda$-term is the trace of
$\rho(\beta_\mathcal{K})\, e_\lambda$. At the Markov parameter $z$ the weight
$y_\lambda$ is zero exactly when $\ell(\lambda) \geq 3$, so only the
idempotents of two-row partitions contribute.

**Binning by depth.** If each $e_\lambda$ carries a GB-filtration depth
$\mathrm{depth}(\lambda)$, grouping the terms by that depth is the
curvature-rank decomposition of the mass. This is the content of the
[unified curvature-rank mass formula](#conj:unified-curvature-rank-mass-formula),
a conjecture: that the idempotents carry such a depth is not
established, and the word-level curvature rank cannot supply it, since
[every standard basis word has rank $\infty$](#prop:curvature-rank-no-gb-stratification).

**In practice.** Computing the mass needs no page of the spectral sequence,
because the limit page is known in advance to come from the centre. One lists the
partitions $\lambda \vdash n$ with at most two rows, evaluates
$\chi_\lambda(\rho(\beta_\mathcal{K}))$ from the Hoefsmit seminormal
matrices, and sums with the weights $y_\lambda$;
[the partition-sum form](#prop:q-hecke-seminormal-character-closure) shows
that this sum equals the Markov trace computed from the Markov axioms. The
differentials $d_r$, $r \geq 1$, are never computed. They need not vanish,
and nothing in the computation depends on them.

The corollary is the band separation read as two non-equalities: a number strictly between two others is equal to neither.

Under the hypotheses of [the band separation](#prop:interface-band-between-isospin-weights), every admissible interface scalar $\mu = z + d$ with $-h \le d \le 0$ satisfies the strict inequalities $\mu_- < \mu < \mu_+$. From $\mu_- < \mu$ we get $\mu \ne \mu_-$, and from $\mu < \mu_+$ we get $\mu \ne \mu_+$. $\square$

The proof uses nothing beyond the proposition it rests on; in particular it fixes no value of $q$, and it holds wherever the two reduced inequalities of the band separation hold. In Lean, `interface_never_equals_isospin_weight` takes those two inequalities and the bounds on $d$ as hypotheses, obtains the strict inequalities from `band_strictly_between`, and closes with `ne_of_gt` and `ne_of_lt`.

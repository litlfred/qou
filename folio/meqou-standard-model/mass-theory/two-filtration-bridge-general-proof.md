*Reading, not a proof.* The [depth by bar class](#def:two-filtration-bridge-general) is a definition. What would connect it to periods is a realisation $\Phi$ under which the transposing involution $\#$ matches orientation reversal, and for which the defined depth is the iterated-integral depth of the matching periods, non-degenerate on both cell classes. No such $\Phi$ is specified, so the argument below is a reading.

**Heuristic bar-eigenspace argument**

**Step 1 (which involution transposes $\lambda$).** The bar involution does
**not** transpose cells. It fixes every central primitive idempotent:

$$
  \mathrm{bar}(e_\lambda) \;=\; e_\lambda .
$$

Bar is a ring automorphism of $H_n(q)$, so it permutes the $e_\lambda$. At
$q = 1$ it is $T_w \mapsto T_{w^{-1}}^{-1} = T_w$, the identity, and the
permutation is locally constant in $q$, so it is the identity. Explicitly in
$H_2$ (with $\sigma^{-1} = \sigma - h$, $h = q - q^{-1}$),
$e_{(2)} = (\sigma + q^{-1})/(q + q^{-1})$ maps to
$(\sigma - h + q)/(q^{-1} + q) = e_{(2)}$.

The involution that transposes is the Goldman involution
$\sigma_i \mapsto -\sigma_i^{-1}$, which is $q$-linear and at $q = 1$ is
tensoring with the sign character:

$$
  \#(e_\lambda) \;=\; e_{\lambda'} .
$$

In $H_2$, $\#(e_{(2)}) = (-\sigma + h + q^{-1})/(q + q^{-1}) = (q - \sigma)/(q + q^{-1}) = e_{(1,1)}$.
In particular, $\mathrm{bar}(e_\lambda) \neq e_{\lambda'}$ whenever $\lambda \neq \lambda'$. Steps 2 and 3 below require the cell-transposing involution, so on the Hecke side orientation reversal pairs with $\#$ rather than $\mathrm{bar}$.

**Step 2 (period-class bar-action).** Under the archimedean
realization functor $\tau_{\mathrm{arch}}$
([Archimedean realization functor $\mathcal{R}_{\mathrm{top}}$](#def:archimedean-realization-functor)),
the bar involution acts on the period side by:

- **Hyperbolic volume**: $\mathrm{Vol}(K) = \mathrm{Vol}(\overline{K})$,
 bar-invariant (orientation-reversal preserves the metric).
 Lives in $\mathcal{P}_2^+$ (real, bar-fixed).
- **Chern–Simons**: $\mathrm{CS}(K) = -\mathrm{CS}(\overline{K})$ mod
 $\pi^2 \mathbb{Z}$, bar-anti-invariant ([CS picks up the
 orientation sign](#meqou-geometry-and-mass:prop:hyperbolic-cs-orientation-sign)). Lives in $\mathcal{P}_2^-$: the number $i(\mathrm{Vol}(K) + i\,\mathrm{CS}(K))$ is [a single value of the Rogers dilogarithm on the extended Bloch group](#meqou-geometry-and-mass:thm:finite-volume-rogers-complex-volume).

Both bar-types occur at depth 2, so the depth of a period does not fix its
sign. For odd depth the argument below assumes (H-parity), that every
depth-3 period is bar-anti-fixed; no knot invariant is offered as an example.

**Step 3 (pairing analysis).**

*Self-conjugate case $\lambda = \lambda'$.* $\#(e_\lambda) =
e_\lambda$, so the cell is $\#$-fixed. Pairing with a depth-$n$ grouplike
$g \in G^{(n)}(\mathcal{H}_q)$ under Markov trace yields a value in
the bar-fixed component of $\mathcal{P}_n / \mathcal{P}_{n - 1}$:

- At $n = 2$: pairs with $\mathrm{Vol}$ (bar-fixed), which can be non-zero.
- At $n = 3$: under (H-parity) all periods are bar-anti-fixed, so the
 pairing gives zero on bar-fixed cells.

So bar-fixed cell $\Rightarrow$ $d_{\mathrm{II}}(\lambda) = 2$.

*Chiral pair case $\lambda \neq \lambda'$.* $\#(e_\lambda) =
e_{\lambda'}$, so $\#$ swaps the two cells and $e_\lambda$ itself is not an
eigenvector: it is the sum of its symmetric and antisymmetric parts below,
both nonzero. The bar-eigenspaces of the
direct sum $e_\lambda + e_{\lambda'}$ decompose as:

- Bar-symmetric: $(e_\lambda + e_{\lambda'})/2$, pairing with bar-fixed
 periods, such as the volume.
- Bar-antisymmetric: $(e_\lambda - e_{\lambda'})/2$, pairing with
 bar-anti-fixed periods, if the matching holds.

Under the assumed pairing matching, the bar-symmetric part pairs with depth-$2$ bar-fixed periods of a chiral knot
(volume can be non-zero, but in the chiral pair the antisymmetric
content carries the orientation-dependent signature). The
bar-antisymmetric part is the natural pairing partner of
$\mathrm{CS}$, which is bar-anti-invariant and has depth 2. The value
$d_{\mathrm{II}}(\lambda) = 3$ for a chiral pair therefore does not follow from
the sign alone. It needs a non-zero depth-3 period on the antisymmetric part,
and none is known.

**Scope of the argument.** Steps 2 and 3 assume that $\#$ on the
Hecke side matches orientation reversal on the period side, and that "pairing
with a depth-$n$ grouplike" lands in the matching eigenspace. Neither is proved
here, and the values of $d_{\mathrm{II}}$ are a definition by cases. The argument is
therefore a heuristic, conditional on this matching. The
part that is a theorem is item 4 of
[Cell-depth filtration of $Z(H_n(q))$](#prop:cellular-depth-filtration): under
(H-match) and (H-parity) it gives the vanishing and antisymmetry of odd-depth
components, but not the non-vanishing that the values $2$ and $3$ require.
Assigning a single depth to a chiral cell is not forced, because $e_\lambda$
carries both a symmetric and an antisymmetric part.

**Scope of the heuristic**

The argument is *structural*, not case-by-case:

1. **No upper bound on $n$.** Works for partitions of any size.
2. **Bar-class of $\lambda$ is computable.** Self-conjugate partitions
 of $n$ are exactly those with bar-fixed Young diagram (a
 well-defined combinatorial property).
3. **Depth assignment is binary by definition.** The values 2 and 3 come
 from the definition of $d_{\mathrm{II}}$.

See [Table](#tbl:two-filtration-bridge-general-table-data).

(Self-conjugate partitions of $n$ are in bijection with partitions of
$n$ into distinct odd parts, a classical result.)

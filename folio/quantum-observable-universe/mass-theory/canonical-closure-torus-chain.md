*Resolve each averaged letter of the canonical word of the
[atomic braid](#def:atomic-braid) to a crossing sign (either branch) and
freely reduce. The result is a* **chain form**

$$
  W_A \;=\; \prod_{k=0}^{A-1} \sigma_{3k}^{\,a_k}\,\sigma_{3k+1}^{\,b_k}\,\sigma_{3k+2}^{\,\varepsilon_k}
  \qquad(\text{no } \varepsilon \text{ on the last block}),
$$

*each generator appearing exactly once, in order, as a single power, with
$a_k$ odd, $b_k$ even and non-zero, and $\varepsilon_k = \pm 1$. Consequently
its closure is the linear connected sum of the torus links $T(2, e_i)$ along
shared strands: $A$ knots $T(2, a_k)$ and one unknot, consecutive components
linked with $\mathrm{lk} = b_k/2$; the $A-1$ interface generators are
connected-sum bands with the unknot and drop out, leaving the $(2A+1)$-strand
chain $W'_A = \prod_k \sigma_{2k}^{a_k}\sigma_{2k+1}^{b_k}$ with the same
closure. Hence*

$$
  \mu = A+1,\qquad \#\{\text{knotted components}\} = A,\qquad b(L) = 2A+1,
  \qquad \inf_{\text{isotopy class}} \int \kappa\, ds \;=\; 2\pi\,(2A+1).
$$

## The exponents

Read off the [canonical interface composition](#def:canonical-braid-interface-composition)
block by block (verified for every isotope through $A = 12$ on both branches):

| | $a_k$ (generator $3k$) | $b_k$ (generator $3k+1$) | $\varepsilon_k$ (interface $3k+2$) |
|---|---|---|---|
| averaged $\to \sigma$ | $7$ for every nucleon | $-2$ (proton), $-4$ (neutron) | $+1$ ($pp$), $-1$ ($nn$), $+1$ ($pn$) |
| averaged $\to \sigma^{-1}$ | $5$ (proton), $3$ (neutron) | $-4$ for every nucleon | $+1$ ($pp$), $-1$ ($nn$), $-1$ ($pn$) |

So on the $\sigma$ branch every knotted component is $T(2,7)$; on the
$\sigma^{-1}$ branch protons give $T(2,5)$ and neutrons $T(2,3)$. The linking
graph is the path with $\mathrm{lk}(k, k+1) = b_k/2 \in \{-1, -2\}$, the
sublinks of consecutive pairs are *not* $(2, 2\,\mathrm{lk})$-torus links, and
the components are not unknots -- which is a second, independent reason the
Borromean (Brunnian) picture does not describe this closure.

## Argument

The argument below is complete except for its inputs: the chain form, the component count and the bridge-number bound are argued but not formalised, and the two topological facts it uses are cited to sources whose exact locators have not been checked (bean qou-72du).

*Chain form.* Each nucleon block uses generator $3k$ seven times and generator
$3k+1$ four times, in that order, and the interface to the next block is the
single generator $3k+2$; resolving and freely reducing gives the table.

*Connected sum.* The blocks of the word act on strand sets overlapping in
exactly one strand, so by the
[shared-strand decomposition](#prop:closed-braid-connected-sum) the closure is
the connected sum of the closures of the blocks; iterating gives the linear
chain of $T(2, e_i)$. Since $T(2, \pm 1)$ is the unknot and a connected sum
with the unknot is the identity (by the same proposition), each $\sigma_{3k+2}^{\pm 1}$ can be deleted
and the indices closed up: $W'_A$ has the same closure.

*Bridge number.* A closed $n$-braid is an $n$-bridge presentation, so
$b(L) \le 2A+1$. Each $T(2, a_k)$ with $a_k \ge 3$ odd has bridge number $2$
and the unknot has $1$; bridge number is at least the sum over components, so
$b(L) \ge 2A + 1$.

*Curvature.* By [Milnor's theorem](#prop:milnor-total-curvature-bridge) the
infimum of total curvature over the isotopy class is $2\pi\, b(L) = 2\pi(2A+1)$. (Under Crofton, total
curvature is $\pi$ times the average number of critical points of the height
functions -- the oscillation count, integrated -- which is where the
serpenoid picture that prompted this result becomes exact.)

## What is proved, what is checked, what is cited

The algebra is proved in [the Seifert and Alexander algebra of $T(2,n)$](#prop:torus-knot-seifert-alexander): the Seifert form
of $T(2,n)$ is unimodular for every odd $n$, and the continuant $D_{2g}$
satisfies $(X+1) D_{2g} = X^{2g+1} + 1$ and divides $X^{2n}-1$. The floor
$2A+1 \le b$ is arithmetic once $\mu = A+1$ and the $A$ knotted components are granted.
The chain form and its exponents are verified exactly for $A \le 12$, and the
symbolic predictions -- components, knot types, linking, and that $W'_A$ closes
to the same link (Jones polynomial and per-component Jones) -- for $A \le 4$,
by symbolic computation; a computational instance at $A \le 6$ is obtained
via Reidemeister simplification and Vogel's algorithm. The two topological
facts above are the
[shared-strand decomposition](#prop:closed-braid-connected-sum) and
[Milnor's theorem](#prop:milnor-total-curvature-bridge); both are cited, and
the exact theorem numbers in the cited sources are still to be checked. The
identification of the components from their Jones polynomials is
computational. That is why the whole statement is recorded as a conjecture.

## Scope

Everything here is per classical branch: the canonical Hecke element is not a
link, its $2A+1$ averaged letters have no crossing sign, and a statement about
the un-resolved object does not exist. Nothing here connects curvature to
binding, and nothing supplies the twist: the osculating circle sees $\kappa$
and is blind to $\tau$, and the framing datum the binding gap needs lives in
the torsion.

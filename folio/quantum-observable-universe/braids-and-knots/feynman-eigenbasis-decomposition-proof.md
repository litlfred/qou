The decomposition is Jimbo's $q$-analogue of Schur--Weyl duality for
$N = 2$ \cite{jimbo1986}, cited here and not re-proved. Its mechanism is
that $\mathrm{SU}_q(2)$ and $H_n(R, q)$ act on $V^{\otimes n}$ as each
other's full commutants, and two semisimple actions in that position
split the space into tensor products of their irreducibles. So, as in
part (1) of [knot eigenbasis completeness](#prop:knot-eigenbasis-complete),
the tensor power decomposes as

$$
  V^{\otimes n}
  \cong
  \bigoplus_{\substack{\lambda \vdash n \\ \ell(\lambda) \leq 2}}
  V_\lambda \otimes S_\lambda,
$$

where $V_\lambda$ is the irreducible $\mathrm{SU}_q(2)$-module of spin
$j = (\lambda_1 - \lambda_2)/2$ and $S_\lambda$ is the irreducible
$H_n(R, q)$-module.  The braid $\beta \in B_n$ acts on $V^{\otimes n}$
via the :refterm[braid group]{#braid-group} representation
$\rho_n \colon B_n \to \mathrm{Aut}(V^{\otimes n})$, and on each
$S_\lambda$ via the quotient map $B_n \to H_n(R, q)$.

Only partitions with at most two rows occur because $V$ is
two-dimensional. A two-row partition of $n$ is fixed by its second row
$\lambda_2 \in \{0, 1, \ldots, \lfloor n/2 \rfloor\}$, so there are
$\lfloor n/2 \rfloor + 1$ summands, with spins
$j = n/2, n/2 - 1, \ldots, \epsilon/2$ where
$\epsilon = n \bmod 2$.  This is finite for every $n$.  $\square$

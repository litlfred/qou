*Part (1).*  When $q$ is not a root of unity, the Iwahori--Hecke algebra
$H_n(R, q)$ is semisimple, its Poincaré polynomial
$\prod_{k=1}^{n}[k]_q$ (up to a unit) being non-zero, and by Tits's deformation
theorem it is then isomorphic to $\mathbb{C}[S_n]$ as an abstract algebra
(see \cite{geckpfeiffer2000}).  By $q$-Schur--Weyl duality \cite{jimbo1986}
the image of $H_n(R, q)$ in $\mathrm{End}(V^{\otimes n})$ is the
commutant of $\mathrm{SU}_q(2)$, which is the Temperley--Lieb
quotient $\mathrm{TL}_n(q)$; the decomposition of $V^{\otimes n}$ is
the standard result for $\mathrm{SU}_q(2)$ \cite[Chapter~10]{chari1994guide}.  The
restriction to partitions with at most two parts reflects
$\mathrm{rank}(\mathrm{SU}(2)) = 1$: the Young diagrams are at most
two-rowed.

*Part (2).*  Alexander's theorem \cite{alexander1923} guarantees surjectivity of the
braid closure map $\beta \mapsto \hat{\beta}$.  The Markov trace on
$H_n(R, q)$ is the unique trace satisfying the Markov property
$\mathrm{tr}_M(x \sigma_n) = z\,\mathrm{tr}_M(x)$ for
$x \in H_n(R, q)$ and a parameter $z$ determined by $q$ (the
$\sigma_n^{-1}$ stabilisation then carries the derived loop value
$z_{-} = z - (q - q^{-1})$).  On each
irreducible summand $S_\lambda$, the trace restricts to a non-zero
scalar multiple $y_\lambda\,\chi_\lambda$ of the character.  On the
Temperley--Lieb quotient the Markov trace is the normalised quantum
trace of $\mathrm{End}(V^{\otimes n})$, so for $\ell(\lambda) \le 2$ the
weight $y_\lambda$ is a non-zero multiple of the quantum dimension
$\dim_q V_\lambda = [\lambda_1 - \lambda_2 + 1]_q$, which is non-zero
because $q$ is not a root of unity.  Every such summand is therefore
detected by some braid closure; the trivial braid already suffices, since
$y_\lambda\,\chi_\lambda(1) = y_\lambda \dim S_\lambda \neq 0$.

*Part (3).*  $V_{\mathrm{phys}} := \varinjlim V^{\otimes n}$ is
the algebraic direct limit along $\iota_n(x) = x \otimes v_0$ — the
union of its finite-dimensional subspaces $V^{\otimes n}$, each of which is completely decomposed
by (1) — and so the irreducible summands, indexed by the partitions
$\lambda$ with $\ell(\lambda) \le 2$, span $V_{\mathrm{phys}}$. The construction
remains within rigid algebraic categories without any metric
completion.

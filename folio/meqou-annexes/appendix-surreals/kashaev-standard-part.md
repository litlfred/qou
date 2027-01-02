Let $J_N = |J_K(\zeta_N, N)|$ be the absolute value of the $N$-th coloured Jones polynomial of a knot $K$ at $\zeta_N = e^{2\pi i/N}$. The [volume conjecture](#meqou-standard-model:conj:kashaev-volume-conjecture) \cite{kashaev1997, murakami-murakami2001} says that $\frac{2\pi}{N}\log J_N$ tends to $\mathrm{Vol}(S^3 \setminus K)$. An *infinite index* $H$ is the class in ${}^*\mathbb{N}$ of a map $\mathbb{N} \to \mathbb{N}$ that tends to infinity along a fixed free ultrafilter, and $J_H \in {}^*\mathbb{R}$ is the value of the sequence there. The index $\omega$ is the class of the identity map, and $\mathrm{st}$ is the standard part.

1. **Limit and standard part.** For every sequence $J$ of real numbers and every real $V$,
$$
  \frac{2\pi}{N}\log J_N \to V
  \quad\Longleftrightarrow\quad
  \mathrm{st}\Bigl(\frac{2\pi}{H}\log J_H\Bigr) = V \ \text{ for every infinite index } H .
$$
2. **One index is not enough.** There is a sequence $J_N \ge 1$ for which the standard part at $H = \omega$ is $0$ and $\frac{2\pi}{N}\log J_N$ does not converge.
3. **The values grow faster than every polynomial.** If $\frac{2\pi}{N}\log J_N \to V$ with $V > 0$, then for all $C$ and $d$ the inequality $J_N > C N^d$ holds for all large $N$.
4. **The figure-eight knot.** For $K = 4_1$ the identity holds at every infinite index with $V = 2\,\mathrm{Cl}_2(\pi/3) = \mathrm{Vol}(S^3 \setminus 4_1)$. The difference is infinitesimal, but its product with $H$ is infinite. More precisely,
$$
  \frac{2\pi}{N}\log J_N = V + \frac{3\pi\log N}{N} - \frac{\pi\log 3}{2N} + r_N,
  \qquad N^2 r_N \to \frac{11\sqrt3\,\pi^2}{54} .
$$
5. **The Borromean rings.** With $J_N$ the Kashaev invariant of the Borromean rings, the identity holds at every infinite index with $V = 8\,\mathrm{Cl}_2(\pi/2)$, the volume of their complement.

Part 1 lets one replace the limit in the volume conjecture by an evaluation. It does not make the conjecture easier: the two forms are equivalent for each knot. Part 2 says why the evaluation must be made at all infinite indices. This matters for the surreal numbers, where an [evaluation at $\omega$](#prop:surreal-limit-transfer) gives one value for each sequence: it computes a limit that is known to exist, but it cannot show that a limit exists. Part 3 shows that for a knot of positive volume the values $J_N$ are not given by a polynomial in $N$.

In part 4 the leading term $3\pi\log N/N$ of the difference decides how fast the limit can be reached numerically. Extrapolating as if the error were a multiple of $1/N$ leaves an error close to $3\pi\log 2/N$.

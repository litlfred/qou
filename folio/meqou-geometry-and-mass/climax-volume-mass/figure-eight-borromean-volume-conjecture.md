*Let $\zeta_N = e^{2\pi i/N}$. For the figure-eight knot,*

$$
\lim_{N \to \infty} \frac{2\pi}{N} \log \langle 4_1 \rangle_N
  = 2\,\mathrm{Cl}_2(\pi/3) = \mathrm{Vol}(4_1),
\qquad
\langle 4_1 \rangle_N = \sum_{k=0}^{N-1} \prod_{j=1}^{k} \bigl|1 - \zeta_N^{\,j}\bigr|^2 ,
$$

*and for the Borromean rings $B_3$, with $\langle B_3 \rangle_N$ the root-of-unity evaluation of Habiro's cyclotomic formula,*

$$
\lim_{N \to \infty} \frac{2\pi}{N} \log \langle B_3 \rangle_N
  = 8\,\mathrm{Cl}_2(\pi/2) = \mathrm{Vol}(S^3 \setminus B_3).
$$

*Both limits come with explicit bounds at every level:*

$$
  -3 \;\le\; \log \langle 4_1 \rangle_N - \frac{N\,\mathrm{Vol}(4_1)}{2\pi} - \tfrac32 \log N \;\le\; 4
  \qquad (N \ge 36),
$$

$$
  \Bigl|\, \log \langle B_3 \rangle_N - \frac{N\,\mathrm{Vol}(S^3 \setminus B_3)}{2\pi} - \tfrac32 \log N \Bigr| \;\le\; 5
  \qquad (N \ge 400).
$$

**Scope.** These are the cases $K = 4_1$ and $K = B_3$ of the Kashaev--Murakami--Murakami volume conjecture \cite{kashaev1997,murakami-murakami2001}. Both limits are known: for $4_1$ by Ekholm, with the finer asymptotics by Andersen and Hansen \cite{andersen-hansen2006}, and for $B_3$ by Garoufalidis and Lê \cite{garoufalidis-le-2011} and by van der Veen \cite{vanderveen2008}. The constants $-3, 4, 5$ are not sharp; for $4_1$ the middle expression tends to $-\tfrac14 \log 3$. The algebraic part of the proof takes place in the [Habiro ring](#def:habiro-ring) (for $4_1$); only the limits and the bounds use the real numbers. Two points of scope: the theorem is about the Habiro element and the explicit positive sums, which are the values at $\zeta_N$ of the normalised $N$-dimensional Jones polynomials for $4_1$ by [the formula for twist knots](#thm:coloured-jones-twist-knots) and for $B_3$ by [the formula for the Borromean rings](#thm:borromean-n-dim-jones). The limit value for $4_1$ is [the hyperbolic volume of its complement](#thm:figure-eight-complement), and for $B_3$ it is the hyperbolic volume $8G$ of the Borromean octahedral quotient ([two ideal octahedra over $\mathbb{Z}[i]$ and volume $8G$](#prop:borromean-ideal-octahedra-volume)). No statement about the transcendence of the volumes is made.

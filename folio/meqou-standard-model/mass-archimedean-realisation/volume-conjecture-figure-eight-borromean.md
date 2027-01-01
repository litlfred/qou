> *General Volume 1 foundation:* The volume conjecture with explicit finite-$N$ bands for $4_1$ and $B_3$ is proved in Volume 1 ([figure-eight and Borromean volume conjecture](#meqou-geometry-and-mass:thm:figure-eight-borromean-volume-conjecture)).

*Let $\zeta_N = e^{2\pi i/N}$. For the figure-eight knot,*

$$
\lim_{N \to \infty} \frac{2\pi}{N} \log \langle 4_1 \rangle_N
  = 2\,\mathrm{Cl}_2(\pi/3) = \mathrm{Vol}(4_1),
\qquad
\langle 4_1 \rangle_N = \sum_{k=0}^{N-1} \prod_{j=1}^{k} \bigl|1 - \zeta_N^{\,j}\bigr|^2 ,
$$

*and for the Borromean rings $B_3$, with $\langle B_3 \rangle_N$ the root-of-unity
evaluation of Habiro's cyclotomic formula,*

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

These are the cases $K = 4_1$ and $K = B_3$ of the
[Kashaev–Murakami–Murakami volume conjecture](#conj:kashaev-volume-conjecture).
Both limits are known: for $4_1$ by Ekholm, with the finer asymptotics by Andersen and Hansen \cite{andersen-hansen2006},
for $B_3$ by Garoufalidis and Lê \cite{garoufalidis-le-2011} and by van der Veen
\cite{vanderveen2008}. What is new here is the form of the proof.

**Proof.** The argument has an algebraic part and an analytic part, and the
analytic part is confined to the last step.

*Algebraic part.* The invariant $\langle 4_1 \rangle_N$ is the value at $\zeta_N$
of the figure-eight element of the [Habiro ring](#meqou-geometry-and-mass:def:habiro-ring),
$\sum_{k \ge 0} (q;q)_k (q^{-1};q^{-1})_k$. At a root of unity the series
terminates, and the factor identity
$(1 - \zeta_N^{-j})(1 - \zeta_N^{\,j}) = 2 - 2\cos(2\pi j/N)$ turns the value
exactly into the positive sum displayed above. For $B_3$ the terms of Habiro's
formula with $2l + 1 < N$ vanish at $\zeta_N$, and each surviving term is the cube
of a figure-eight product divided by a product of squared sines, so
$\langle B_3 \rangle_N$ is again a finite sum of positive terms.

*Analytic part, the limits.* The logarithm of the largest term is a fixed multiple of $N$ times a Riemann
sum of $\log(2\sin)$, whose integral is a value of the Clausen function $\mathrm{Cl}_2$. The number of terms contributes
at most $\log N$. A uniform bound on the deviation of the Riemann sums from the
integral, together with the location of the minimum of $\mathrm{Cl}_2$
(at $5\pi/3$ for $4_1$ and at the saddle $l/N \to 3/4$ for $B_3$), squeezes
$(2\pi/N)\log\langle K \rangle_N$ between two envelopes with the same limit.

*Analytic part, the bounds.* The factor $N^{3/2}$ has two sources. The largest term itself is
$e^{N\mathrm{Vol}/2\pi}$ times $N$ and a bounded factor, by the corrected trapezoid rule at the saddle. Away from the
saddle the terms fall off like a Gaussian of width proportional to $\sqrt N$, because the
logarithm of the ratio of consecutive terms changes at a rate proportional to $1/N$. So the sum is the largest term times
a number between two fixed multiples of $\sqrt N$. For $4_1$ and $N \ge 36$ these multiples are
$\tfrac1{4e}$ and $16$; for $B_3$ and $N \ge 400$, summing the window of $\lfloor N/8 \rfloor$ terms on each side of the
saddle, they are $\tfrac18$ and $2$. Taking logarithms and bounding the factor at the peak gives the stated numbers.
$\square$

The constants are not sharp. For $4_1$ the middle expression tends to $-\tfrac14 \log 3$.

The algebraic part of the proof takes place in the Habiro ring (for $4_1$); only the limits and the bounds use the real numbers. Two points of scope. The theorem is about the Habiro element and the explicit positive sums. These are the values at $\zeta_N$ of the normalised coloured Jones polynomials, for $4_1$ by [the formula for twist knots](#meqou-geometry-and-mass:thm:coloured-jones-twist-knots) and for $B_3$ by [the formula for the Borromean rings](#meqou-geometry-and-mass:thm:borromean-n-dim-jones). The limit value for $4_1$ is [the hyperbolic volume of its complement](#meqou-geometry-and-mass:thm:figure-eight-complement). For $B_3$ it is [the hyperbolic volume of the complement of the rings](#thm:borromean-complement). No statement about the transcendence of the volumes is made.

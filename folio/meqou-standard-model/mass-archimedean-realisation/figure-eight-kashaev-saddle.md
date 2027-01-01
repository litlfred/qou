> *General Volume 1 foundation:* The saddle analysis of $\langle 4_1 \rangle_N$ and global minimum of $\mathrm{Cl}_2$ are proved in Volume 1 ([figure-eight Kashaev saddle analysis](#meqou-geometry-and-mass:lem:figure-eight-kashaev-saddle-analysis)).

*Let $P_N(k) = \prod_{j=1}^{k} (2 - 2\cos(2\pi j/N))$ be the $k$-th term of
[$\langle 4_1 \rangle_N$](#meqou-geometry-and-mass:prop:figure-eight-kashaev-habiro-reading). Then:*

1. *$P_N(k) = 4^k \bigl(\prod_{j=1}^{k} \sin(\pi j/N)\bigr)^2$, and for $k < N$,
   $\;\log P_N(k) = 2 \sum_{j=1}^{k} \log\bigl(2\sin(j\pi/N)\bigr)$.*
2. *For $N \ge 1$,
   $\;\log \max_{k<N} P_N(k) \;\le\; \log \langle 4_1 \rangle_N \;\le\; \log N + \log \max_{k<N} P_N(k)$,
   and $\max_{k<N} P_N(k) \ge 1$.*
3. *On $(0, 2\pi)$, $\;2\sin(\theta/2) = 1$ holds exactly at $\theta = \pi/3$ and
   $\theta = 5\pi/3$.*
4. *For $\theta \in [0, 2\pi]$, $\;\mathrm{Cl}_2(\theta) \ge -\mathrm{Cl}_2(\pi/3)$, with equality
   at $\theta = 5\pi/3$. Hence $-2\,\mathrm{Cl}_2(2\pi x) \le 2\,\mathrm{Cl}_2(\pi/3)$ for
   $x \in [0,1]$, with equality at $x = 5/6$.*

*Proof.* Item 1 is $2 - 2\cos 2x = 4\sin^2 x$ applied factor by factor; every factor with
$1 \le j \le k < N$ is positive, so the logarithm splits. Item 2: one non-negative term is at
most the sum, and a sum of $N$ terms is at most $N$ times the largest; the $k = 0$ term is $1$.
Item 3 uses $\sin(\pi/6) = 1/2$, injectivity of $\sin$ on $[-\pi/2, \pi/2]$, and the reflection
$\sin(\pi - x) = \sin x$. Item 4: $\mathrm{Cl}_2$ is continuous on the compact interval, so it
has a minimiser. Both endpoint values are $0$, while the interior value
$\mathrm{Cl}_2(5\pi/3) = -\mathrm{Cl}_2(\pi/3)$ is negative, so the minimiser is interior and therefore critical. Since
$\mathrm{Cl}_2'(\theta) = -\log\lvert 2\sin(\theta/2)\rvert$, item 3 leaves $\pi/3$ and
$5\pi/3$, and positivity of $\mathrm{Cl}_2(\pi/3)$ excludes $\pi/3$. $\square$

Item 3 is also the critical-point equation of the potential
$\theta \mapsto \mathrm{Im}\,\mathrm{Li}_2(e^{i\theta})$. Items 1, 2 and 4 are the inputs of the
volume-conjecture limit for $4_1$; the rewriting in item 1 is the first step of the published
proofs \cite{andersen-hansen2006}.

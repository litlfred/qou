*Let*

$$
\langle 4_1 \rangle_N \;=\; \sum_{k=0}^{N-1} \;\prod_{j=1}^{k} \bigl(2 - 2\cos(2\pi j/N)\bigr)
$$

*be the figure-eight Kashaev invariant of [the Habiro reading](#prop:figure-eight-kashaev-habiro-reading), and let $\mathrm{Vol}(4_1) = 2\,\mathrm{Cl}_2(\pi/3)$, where $\mathrm{Cl}_2(\theta) = \sum_{k \ge 1} \sin(k\theta)/k^2$. Then*

$$
\lim_{N \to \infty} \frac{\langle 4_1 \rangle_N}{N \sqrt{N}\; e^{N \mathrm{Vol}(4_1)/2\pi}} \;=\; 3^{-1/4} .
$$

*Equivalently, since the ratios are positive, the fourth power of the ratio tends to $1/3$:*

$$
\lim_{N \to \infty} \frac{\langle 4_1 \rangle_N^{\,4}\; e^{-2N \mathrm{Vol}(4_1)/\pi}}{N^6} \;=\; \frac{1}{3} .
$$

*On the logarithmic scale,*

$$
\lim_{N \to \infty} \Bigl( \log \langle 4_1 \rangle_N - \frac{N\,\mathrm{Vol}(4_1)}{2\pi} - \tfrac32 \log N \Bigr) \;=\; -\tfrac14 \log 3 .
$$

This is the theorem of Andersen and Hansen \cite{andersen-hansen2006} for the Kashaev invariant of the figure-eight knot. It sharpens [the volume conjecture for $4_1$](#thm:volume-conjecture-figure-eight-borromean). That theorem gives the exponential rate $\mathrm{Vol}(4_1)/2\pi$ and bounds the remaining term $\log \langle 4_1 \rangle_N - N\mathrm{Vol}(4_1)/2\pi - \tfrac32\log N$ between $-3$ and $4$. The present theorem identifies the limit of that remaining term. The factor $N\sqrt{N}$ has two sources: one factor $N$ comes from the largest term of the sum, and $\sqrt{N}$ is the width of the Gaussian peak around it. The constant $3^{-1/4}$ comes from the curvature of that peak, through $\cot(5\pi/6) = -\sqrt3$.

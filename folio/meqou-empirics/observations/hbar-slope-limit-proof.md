**1.** The differences $L_{N+1} - L_N$ tend to $V/2\pi$, because the convergent part of $L_N$ cancels in the difference. The step in $\hbar$ is $\frac{2\pi}{N+1} - \frac{2\pi}{N} = -\frac{2\pi}{N(N+1)}$. So $-\hbar^2$ times the slope is
$$\frac{4\pi^2}{N^2}\cdot\frac{N(N+1)}{2\pi}\,(L_{N+1} - L_N) = 2\pi\Bigl(1 + \frac1N\Bigr)(L_{N+1} - L_N) \longrightarrow V .$$

**2.** The proved asymptotic $\log\langle 4_1\rangle_N = \frac{N\,\mathrm{Vol}(4_1)}{2\pi} + \frac32\log N - \frac14\log 3 + o(1)$ is the hypothesis of part 1, once $\tfrac32\log N$ is subtracted.

**3.** The invariant is $\sum_{k<N}\prod_{j=1}^{k}\bigl(2 - 2\cos(2\pi j/N)\bigr)$. This gives $1$, then $1 + 4 = 5$, then $1 + 3 + 9 = 13$. If the derivative is $-V/\hbar^2$ on the interval, then $L - V/\hbar$ has derivative zero there and is constant. At $\hbar = 2\pi/N$ the term $V/\hbar$ is $NV/2\pi$, so $L_1, L_2, L_3$ would be in arithmetic progression, whatever $V$ is. That is $2L_2 = L_1 + L_3$, or $2\log 5 - 3\log 2 = \log 13 - \tfrac32\log 3$. Doubling and exponentiating gives $5^4\cdot 3^3 = 13^2\cdot 2^6$, which is $16875 = 10816$ and false. $\square$

*The closed form.* Multiply the sum by $2\sin(\pi/4L)$ and use $2\sin a \sin b = \cos(a-b) - \cos(a+b)$ with $a = k\pi/2L$ and $b = \pi/4L$. The terms telescope:
$$
  2\sin\frac{\pi}{4L} \sum_{k=1}^{L-1} \sin\frac{k\pi}{2L} = \cos\frac{\pi}{4L} - \cos\frac{(2L-1)\pi}{4L} = \cos\frac{\pi}{4L} - \sin\frac{\pi}{4L},
$$
because $\tfrac{(2L-1)\pi}{4L} = \tfrac{\pi}{2} - \tfrac{\pi}{4L}$. Dividing by $2\sin(\pi/4L)$ gives $\sum_k \sin(k\pi/2L) = \tfrac12(\cot\tfrac{\pi}{4L} - 1)$, which is $E(L)$ since $\omega_k = 2\sin(k\pi/2L)$ and $E$ is half the sum of the $\omega_k$.

*The expansion and the bounds.* The cotangent has the Laurent expansion $\cot x = \tfrac1x - \tfrac{x}{3} - \tfrac{x^3}{45} - \cdots$, in which every coefficient after the first is negative. At $x = \pi/4L$ the first two terms give $\tfrac{2L}{\pi} - \tfrac{\pi}{24L}$ after halving, and the rest is $-\delta(L)$ with $\delta(L) > 0$. Keeping the $x^3$ term alone gives the lower bound $\pi^3/(5760 L^3)$. The remaining terms are dominated by a geometric series in $x^2 = \pi^2/16L^2$, and summing it gives the factor $16L^2/(16L^2 - 1)$ in the upper bound. The bounds hold for every $L \ge 1$, so in particular for every integer $L \ge 2$.

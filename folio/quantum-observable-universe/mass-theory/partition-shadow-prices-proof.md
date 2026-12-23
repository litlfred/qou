The dual value depends only on $u_0$, so everything reduces to how large $u_0$ can be. The constraint of a single block already limits it, and the block of least weight gives the sharpest limit.

**The bound.** In both forms $u_0+g_\lambda u_\lambda\le g_\lambda$ with $g_\lambda u_\lambda\ge0$, so $u_0\le g_\lambda$ for every $\lambda$, that is $u_0\le m$.

**Item 1.** The point $u_0=m$ with all prices zero is feasible, because $m\le g_\lambda$. It reaches the bound, so it is optimal, and since $N>0$ every optimal point has $u_0=m$. Putting $u_0=m$ in the constraints leaves exactly $u_\lambda\ge0$ and $g_\lambda u_\lambda\le g_\lambda-m$, and every such point has the same optimal value. For the program itself, $x_\lambda\ge0$ and $\sum_\lambda x_\lambda=N$ give $\sum_\lambda g_\lambda x_\lambda\ge m\sum_\lambda x_\lambda=Nm$. This step does not use $g_\lambda x_\lambda\ge0$, and equality holds when all of $N$ is placed on a block of least weight, where those constraints hold too. So the positivity constraints are redundant, which is why a zero price is always available.

**Item 2.** The bound $u_0\le m$ is reached again, now with $u_\lambda=(g_\lambda-m)/g_\lambda$ where $g_\lambda\ne0$ and any value where $g_\lambda=0$ (then $m=0$ and the constraint reads $0=0$). So the optimal points are those with $u_0=m$ and $g_\lambda u_\lambda=g_\lambda-m$. If $g_\lambda\ne0$ this equation has one solution, and it is $0$ when $g_\lambda=m$.

**Item 3.** The target $N$ does not occur in the descriptions of items 1 and 2. In both, $g_\lambda u_\lambda\le g_\lambda-m\le g_\lambda$ because $m\ge0$, and dividing by $g_\lambda>0$ gives $u_\lambda\le1$.

**Item 4.** Since $(q-q^{-1})^2\ge0$, we have $(q+q^{-1})^2\ge4$, so $[2]_q\ge2$, and likewise $q^2+q^{-2}\ge2$ gives $[3]_q\ge3$. Next, $[4]_q=[2]_q+q^3+q^{-3}\ge2$, and $[7]_q\ge1$ because its middle term is $1$ and the others are positive. The four numbers are therefore at least $4$, $8$, $6$ and $3$. By item 3 no price on a block with $g_\lambda\ne0$ can equal any of them. $\blacksquare$

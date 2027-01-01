Put $\kappa_B(x) = 2B(x) - B(x-1) - B(x+1)$, so that $\Delta^{(3)}(x) = \tfrac12(-1)^x\kappa_B(x)$. This is additive in $B$. We compute $\kappa$ at $2m$ and at $2m + 1$ for each part.

- For $L$ the values are $s$ and $0$, by hypothesis.
- For $c_0 + c_1x - ax^2$ the value is $-2ax^2 + a(x-1)^2 + a(x+1)^2 = 2a$ at every $x$.
- For $p$ the value is $2\delta$ at $2m$, where both neighbours are odd, and $-2\delta$ at $2m + 1$, where both neighbours are even.

So $\kappa_B(2m) = s + 2a + 2\delta$ and $\kappa_B(2m+1) = 2a - 2\delta$. Hence $\Delta^{(3)}(2m) = \tfrac s2 + a + \delta$ and $\Delta^{(3)}(2m+1) = \delta - a$, and the claim is their difference. $\square$

A transform in finite rank is controlled by finitely many coefficients. A product of transforms can vanish to any order at $s = 0$, and so it must vanish altogether.

**Finitely many coefficients decide.** Let $X$ satisfy a monic polynomial of degree $N$. Then the moments $\mathrm{tr}(X^n f)$ satisfy a linear recurrence of length $N$. If the first $N$ of them are zero, all are. So a transform $\mathcal{L}[f]$ whose first $N$ coefficients vanish is zero.

**A product that vanishes to order $N$.** Let $\star$ be a map as in the statement, and $c = \mathrm{tr}(f)$, the constant term of $\mathcal{L}[f]$. The transforms are closed under addition and under multiplication by $R$, since $\mathcal{L}$ is linear, and under products, by the assumption on $\star$. So $\mathcal{L}[f]\,(\mathcal{L}[f] - c)^N$ is again the transform of an element of $E$. It is divisible by $s^N$, because $\mathcal{L}[f] - c$ has no constant term. By the first step it is zero.

**The transforms are constant.** Power series over $R$ have no zero divisors. So $\mathcal{L}[f] = 0$ or $\mathcal{L}[f] = c$, and in both cases the coefficient of $s$ is zero: $\mathrm{tr}(Xf) = 0$. This holds for every $f$, and by the condition on the trace $X = 0$.

**Endomorphisms.** Let $E = \mathrm{End}(A)$ with $A$ free of finite rank. By Cayley–Hamilton $X$ satisfies its characteristic polynomial, which is monic. For $v \in A$ and a linear form $\varphi$ on $A$ let $f(w) = \varphi(w)\,v$. Then $\mathrm{tr}(a f) = \varphi(a v)$. If this is zero for all $\varphi$ and $v$, then $a = 0$, because $A$ is free. So both assumptions hold.

Nothing about $\star$ was used beyond the identity, not even that it is linear or associative. In rank one it fails at once: for $E = R$ and $X = x$, the square of $\mathcal{L}[1]$ has the coefficients $1$ and $-2x$, and the only $h$ with the right constant term is $1$, with the second coefficient $-x$. $\square$
